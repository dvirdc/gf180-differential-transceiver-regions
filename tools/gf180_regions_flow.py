#!/usr/bin/env python3
"""Pinned balanced synthesis plus explicit physical regions and empty channels.

Regions are OpenDB EXCLUSIVE (DEF FENCE) regions with PHYSICAL_CLUSTER groups.
No supply domains are created. New CTS/repair cells are assigned before every
LibreLane detailed-placement invocation; original ownership remains immutable.
"""
from pathlib import Path
import hashlib
import json
import subprocess
import sys
from librelane.common import Path as ConfigPath, get_script_dir
from librelane.config import Variable
from librelane.flows import Flow
from librelane.state import DesignFormat
from librelane.steps.odb import OdbpyStep
from librelane.steps import OpenROAD
from gf180_balanced_clockgate_flow import GF180BalancedClockgateClassic

HERE = Path(__file__).resolve().parent
GPL_STEP_IDS = frozenset({"OpenROAD.GlobalPlacement", "OpenROAD.GlobalPlacementSkipIO"})
PIN_DENSITY_VARIABLE = Variable(
    "REGIONS_DISABLE_PIN_DENSITY_ADJUST", bool,
    "Disable only the pinned global placer's initial pin-density area adjustment; all routing, legalization and signoff checks remain enabled.",
    default=False,
)

# Apply before detailed placement inside CTS and each resizer stage. Keeping
# this within the same OpenROAD process preserves its loaded timing state.
RECONCILE_TCL = r'''
proc functional_assign_new_cells {} {
    set block [ord::get_db_block]
    set candidates {}
    foreach group [$block getGroups] {
        if {![string match "functional_*" [$group getName]]} { continue }
        set region [$group getRegion]
        if {$region == "NULL"} { error "Functional group has no region" }
        set bounds [$region getBoundaries]
        if {[llength $bounds] != 1} { error "Expected one rectangle per functional region" }
        lappend candidates [list $group [lindex $bounds 0]]
    }
    if {![llength $candidates]} { error "No functional groups before legalization" }
    set site [[lindex [$block getRows] 0] getSite]
    set site_w [$site getWidth]
    set site_h [$site getHeight]
    set added 0
    set clamped 0
    foreach inst [$block getInsts] {
        if {[$inst getGroup] != "NULL" || [$inst isFixed]} { continue }
        set master [$inst getMaster]
        if {[$master isBlock]} { continue }
        set bbox [$inst getBBox]
        set cx [expr {([$bbox xMin]+[$bbox xMax])/2.0}]
        set cy [expr {([$bbox yMin]+[$bbox yMax])/2.0}]
        set best ""
        set distance 1e99
        foreach item $candidates {
            lassign $item group boundary
            set x0 [$boundary xMin]; set x1 [$boundary xMax]
            set y0 [$boundary yMin]; set y1 [$boundary yMax]
            set dx [expr {max($x0-$cx,0.0,$cx-$x1)}]
            set dy [expr {max($y0-$cy,0.0,$cy-$y1)}]
            set d [expr {$dx*$dx+$dy*$dy}]
            if {$d < $distance} { set distance $d; set best $group; set best_boundary $boundary }
        }
        if {$best == ""} { error "Cannot assign new instance [$inst getName]" }
        $best addInst $inst
        # The pinned group legalizer cannot recover when a new CTS cell starts
        # outside its assigned fence. Move only new cells into its interior.
        set width [expr {[$bbox xMax]-[$bbox xMin]}]
        set height [expr {[$bbox yMax]-[$bbox yMin]}]
        set low_x [expr {[$best_boundary xMin]+$site_w}]
        set high_x [expr {[$best_boundary xMax]-$width-$site_w}]
        set low_y [expr {[$best_boundary yMin]+$site_h}]
        set high_y [expr {[$best_boundary yMax]-$height-$site_h}]
        if {$high_x < $low_x || $high_y < $low_y} { error "New cell too large for functional region" }
        set nx [expr {round(max($low_x,min([$bbox xMin],$high_x)))}]
        set ny [expr {round(max($low_y,min([$bbox yMin],$high_y)))}]
        if {$nx != [$bbox xMin] || $ny != [$bbox yMin]} {
            puts "\[INFO\] Functional startpoint clamp [$inst getName] in [$best getName]: ([$bbox xMin],[$bbox yMin]) -> ($nx,$ny) DBU."
            $inst setLocation $nx $ny
            incr clamped
        }
        incr added
    }
    puts "\[INFO\] Functional regions assigned $added newly inserted cells and clamped $clamped startpoints before legalization."
}
'''

# Native post-DRT antenna repair inserts diodes before an internal C++
# legalization. Preserve membership and all row islands; detach only fence
# links while native repair fixes all existing cells. Restore in finally,
# require bit-for-bit original cell identity/topology/placement, then assign
# new diodes by their actual legal region and run the unchanged checker.
NATIVE_ANTENNA_TCL = r'''
proc functional_instance_snapshot {inst} {
    set pins {}
    foreach term [$inst getITerms] {
        set net [$term getNet]
        set netname "<unconnected>"
        if {$net != "NULL"} {set netname [$net getName]}
        lappend pins [list [[$term getMTerm] getName] $netname]
    }
    set group [$inst getGroup]
    set group_name "<none>"
    if {$group != "NULL"} {set group_name [$group getName]}
    return [list $group_name [[$inst getMaster] getName] [$inst getLocation] [$inst getOrient] [$inst getPlacementStatus] [lsort $pins]]
}
proc functional_repair_antennas {args} {
    if {![grt::have_detailed_routes]} {error "Functional antenna wrapper is restricted to post-detailed-route repair"}
    set block [ord::get_db_block]
    set snapshots [dict create]
    foreach inst [$block getInsts] {
        set status [$inst getPlacementStatus]
        if {$status ni {PLACED FIRM LOCKED COVER}} {error "Unsafe original status $status for [$inst getName]"}
        dict set snapshots [$inst getName] [functional_instance_snapshot $inst]
    }
    set links {}
    foreach group [$block getGroups] {
        if {![string match "functional_*" [$group getName]]} {error "Unexpected nonfunctional group"}
        set region [$group getRegion]
        if {$region == "NULL"} {error "Group missing region before antenna repair"}
        lappend links [list $region $group]
    }
    if {![llength $links]} {error "No functional fence links found"}
    set detached {}
    try {
        foreach link $links {
            lassign $link region group
            $region removeGroup $group
            lappend detached $link
        }
        set result [repair_antennas {*}$args]
    } finally {
        foreach link $detached {lassign $link region group; $region addGroup $group}
    }
    dict for {name before} $snapshots {
        set inst [$block findInst $name]
        if {$inst == "NULL" || [functional_instance_snapshot $inst] ne $before} {error "Native antenna repair changed original instance $name"}
    }
    set added 0
    foreach inst [$block getInsts] {
        if {[dict exists $snapshots [$inst getName]]} {continue}
        if {[[$inst getMaster] getName] ne "gf180mcu_fd_sc_mcu7t5v0__antenna"} {error "Unexpected inserted cell [$inst getName]"}
        set box [$inst getBBox]
        set owners {}
        foreach link $links {
            lassign $link region group
            foreach rect [$region getBoundaries] {
                if {[$box xMin] >= [$rect xMin] && [$box yMin] >= [$rect yMin] && [$box xMax] <= [$rect xMax] && [$box yMax] <= [$rect yMax]} {lappend owners $group}
            }
        }
        if {[llength $owners] != 1} {error "Inserted diode [$inst getName] not in exactly one island"}
        [lindex $owners 0] addInst $inst
        incr added
    }
    check_placement -verbose
    puts "FUNCTIONAL_ANTENNA_REPAIR preserved [dict size $snapshots] originals; assigned $added new diodes; restored [llength $links] fence links."
    return $result
}
'''

# Pinned source: antenna_repair.tcl in LibreLane 3.1.0.dev3.
PRE_GRT_ANTENNA_UPSTREAM_SHA256 = 'ac89a9dafd46e5f8803d2ca9937a85f2ec8d19e6aa3617261413ae52f46663b1'
PRE_GRT_ANTENNA_TCL = r'''
# The pinned native GlobalRouting path does not freeze all original cells.
# Explicitly freeze them for this isolated repair, then restore and verify.
# Native source: OpenROAD dcf36133/src/grt/src/RepairAntennas.cpp:134-226.
proc functional_pre_grt_instance_snapshot {inst} {
    set pins {}
    foreach term [$inst getITerms] {
        set net [$term getNet]
        set net_id "<none>"
        set net_name "<unconnected>"
        if {$net != "NULL"} {set net_id [$net cget -this]; set net_name [$net getName]}
        lappend pins [list [$term cget -this] [[$term getMTerm] getName] $net_id $net_name]
    }
    set group [$inst getGroup]
    set group_info "<none>"
    if {$group != "NULL"} {set group_info [list [$group cget -this] [$group getName]]}
    set master [$inst getMaster]
    return [list [$inst cget -this] [$master cget -this] [$master getName] [$inst getLocation] [$inst getOrient] [$inst getPlacementStatus] $group_info [lsort $pins]]
}
proc functional_pre_grt_layout_snapshot {block} {
    set groups {}
    foreach group [$block getGroups] {
        set region [$group getRegion]
        if {$region == "NULL"} {error "Functional group has no fence link"}
        set bounds {}
        foreach rect [$region getBoundaries] {
            lappend bounds [list [$rect xMin] [$rect yMin] [$rect xMax] [$rect yMax]]
        }
        lappend groups [list [$group cget -this] [$group getName] [$group getType] [$region cget -this] [$region getName] [$region getRegionType] [lsort $bounds]]
    }
    set rows {}
    foreach row [$block getRows] {
        set rect [$row getBBox]
        set site [$row getSite]
        lappend rows [list [$row cget -this] [$row getName] [$row getOrigin] [$row getOrient] [$row getDirection] [$row getSpacing] [$row getSiteCount] [$site cget -this] [$site getWidth] [$site getHeight] [$rect xMin] [$rect yMin] [$rect xMax] [$rect yMax]]
    }
    return [list [lsort $groups] [lsort $rows]]
}
proc functional_pre_grt_repair_antennas {args} {
    if {[grt::have_detailed_routes]} {error "Pre-GRT antenna wrapper requires global routes only"}
    set block [ord::get_db_block]
    set snapshots [dict create]
    set statuses [dict create]
    foreach inst [$block getInsts] {
        set name [$inst getName]
        set status [$inst getPlacementStatus]
        if {$status ni {PLACED FIRM LOCKED COVER}} {error "Unsafe original status $status for $name"}
        dict set snapshots $name [functional_pre_grt_instance_snapshot $inst]
        dict set statuses $name $status
    }
    set layout_before [functional_pre_grt_layout_snapshot $block]
    set links {}
    foreach group [$block getGroups] {
        if {![string match "functional_*" [$group getName]]} {error "Unexpected nonfunctional group"}
        set region [$group getRegion]
        if {$region == "NULL" || [llength [$region getBoundaries]] != 1} {error "Expected one linked rectangle per functional group"}
        lappend links [list $region $group]
    }
    if {[llength $links] != 7} {error "Expected all seven functional fence links"}
    set detached {}
    set native_code [catch {
        try {
            dict for {name status} $statuses {
                if {$status == "PLACED"} {[$block findInst $name] setPlacementStatus FIRM}
            }
            foreach link $links {
                lassign $link region group
                $region removeGroup $group
                lappend detached $link
            }
            # Preserve the native command, arguments, jumper/diode iterations,
            # placement legality checks and incremental global rerouting.
            repair_antennas {*}$args
        } finally {
            set restore_errors {}
            foreach link $detached {
                lassign $link region group
                if {[catch {$region addGroup $group} message]} {lappend restore_errors $message}
            }
            dict for {name status} $statuses {
                set inst [$block findInst $name]
                if {$inst == "NULL"} {
                    lappend restore_errors "Native pre-GRT repair removed original instance $name"
                } elseif {[catch {$inst setPlacementStatus $status} message]} {
                    lappend restore_errors $message
                }
            }
            if {[llength $restore_errors]} {error "Pre-GRT restoration failure: $restore_errors"}
        }
    } native_result native_options]
    if {[functional_pre_grt_layout_snapshot $block] ne $layout_before} {error "Native pre-GRT repair changed rows or functional fences"}
    dict for {name before} $snapshots {
        set inst [$block findInst $name]
        if {$inst == "NULL" || [functional_pre_grt_instance_snapshot $inst] ne $before} {error "Native pre-GRT repair changed original instance $name"}
    }
    if {$native_code != 0} {
        puts "FUNCTIONAL_PRE_GRT_ANTENNA_FAILURE restored and verified [dict size $snapshots] originals and [llength $links] fence links before propagating native failure."
        return -options $native_options $native_result
    }
    set added 0
    foreach inst [$block getInsts] {
        if {[dict exists $snapshots [$inst getName]]} {continue}
        if {[[$inst getMaster] getName] ne "gf180mcu_fd_sc_mcu7t5v0__antenna" || [$inst getGroup] != "NULL"} {error "Unexpected inserted pre-GRT cell [$inst getName]"}
        set bbox [$inst getBBox]
        set owners {}
        foreach link $links {
            lassign $link region group
            foreach rect [$region getBoundaries] {
                if {[$bbox xMin] >= [$rect xMin] && [$bbox yMin] >= [$rect yMin] && [$bbox xMax] <= [$rect xMax] && [$bbox yMax] <= [$rect yMax]} {lappend owners $group}
            }
        }
        if {[llength $owners] != 1} {error "Inserted pre-GRT diode [$inst getName] not inside exactly one functional region"}
        [lindex $owners 0] addInst $inst
        incr added
    }
    check_placement -verbose
    puts "FUNCTIONAL_PRE_GRT_ANTENNA_REPAIR preserved [dict size $snapshots] originals; assigned $added new diodes; restored [llength $links] fence links; all row rectangles unchanged."
    return $native_result
}
'''

class RegionFloorplan(OdbpyStep):
    id = "Odb.FunctionalRegions"
    name = "Functional Regions and Row Islands"
    long_name = name
    config_vars = [Variable("REGIONS_FILE", ConfigPath, "Explicit physical functional-region rectangles.")]
    def get_script_path(self):
        return str(HERE / "place_regions.py")
    def run(self, state_in, **kwargs):
        run_dir = Path(str(state_in[DesignFormat.ODB])).parent.parent
        synthesis_states = list(run_dir.glob("*-yosys-synthesis/state_out.json"))
        if len(synthesis_states) != 1:
            raise RuntimeError(f"Expected one original synthesis state in {run_dir}, found {synthesis_states}")
        netlist = Path(json.loads(synthesis_states[0].read_text())["nl"])
        mapped_json = netlist.with_suffix(netlist.suffix + ".json")
        if not mapped_json.is_file():
            raise RuntimeError(f"Missing mapped synthesis JSON: {mapped_json}")
        self.ownership_path = Path(self.step_dir) / "ownership.json"
        command = [sys.executable, str(HERE / "classify_regions.py"), "--netlist", str(netlist), "--json", str(mapped_json), "--output", str(self.ownership_path)]
        liberties = self.toolbox.filter_views(self.config, self.config["CELL_LIBS"])
        if len(liberties) != 1:
            raise RuntimeError(f"Expected one selected nominal Liberty, got {liberties}")
        command += ["--liberty", str(liberties[0])]
        subprocess.run(command, check=True)
        return super().run(state_in, **kwargs)
    def get_subcommand(self):
        return ["--regions", str(self.config["REGIONS_FILE"]), "--ownership", str(self.ownership_path), "--report", str(Path(self.step_dir) / "region_floorplan.json")]

class _RegionLegalizationMixin:
    def get_script_path(self):
        upstream = Path(super().get_script_path())
        original = upstream.read_text()
        marker = "source $::env(SCRIPTS_DIR)/openroad/common/dpl.tcl"
        injected = original
        if marker in original:
            injected = RECONCILE_TCL + "\n" + injected.replace(marker, "functional_assign_new_cells\n" + marker)
        if self.id in GPL_STEP_IDS and self.config["REGIONS_DISABLE_PIN_DENSITY_ADJUST"]:
            # Supported by pinned OpenROAD replace.tcl. This only removes its
            # initial virtual area inflation; native routability-driven GPL,
            # detailed placement, routing and every signoff check stay intact.
            gpl_call = "log_cmd global_placement {*}$arg_list"
            if original.count(gpl_call) != 1 or "-disable_pin_density_adjust" in original:
                raise RuntimeError("Pinned GPL-call structure changed")
            injected = injected.replace(gpl_call, "lappend arg_list -disable_pin_density_adjust\n" + gpl_call)
        if self.id == "OpenROAD.DiodeInsertion":
            antenna_call = "log_cmd repair_antennas {*}$arg_list"
            if hashlib.sha256(upstream.read_bytes()).hexdigest() != PRE_GRT_ANTENNA_UPSTREAM_SHA256 or original.count(antenna_call) != 1:
                raise RuntimeError("Pinned pre-GRT antenna script changed")
            injected = PRE_GRT_ANTENNA_TCL + "\n" + injected.replace(antenna_call, "log_cmd functional_pre_grt_repair_antennas {*}$arg_list")
        if self.id == "OpenROAD.DetailedRouting":
            antenna_call = "[log_cmd repair_antennas {*}$arg_list]"
            if injected.count(antenna_call) != 1:
                raise RuntimeError("Pinned DRT antenna-call structure changed")
            injected = NATIVE_ANTENNA_TCL + "\n" + injected.replace(antenna_call, "[log_cmd functional_repair_antennas {*}$arg_list]")
        if injected == original:
            return str(upstream)
        target = Path(self.step_dir) / "functional_" / upstream.name
        target.parent.mkdir(exist_ok=True)
        target.write_text(injected)
        (target.parent / "UPSTREAM.sha256").write_text(hashlib.sha256(upstream.read_bytes()).hexdigest() + "  " + str(upstream) + "\n")
        return str(target)

class AuditRegions(OdbpyStep):
    id = "Odb.AuditFunctionalRegions"
    name = "Audit Final Functional Regions"
    long_name = name
    inputs = [DesignFormat.ODB]
    outputs = []
    def get_script_path(self):
        return str(HERE / "audit_regions.py")
    def get_subcommand(self):
        return ["--report", str(Path(self.step_dir) / "region_audit.json"), "--check"]

steps = []
for base in GF180BalancedClockgateClassic.Steps:
    if base.id == "OpenROAD.CutRows":
        steps.append(RegionFloorplan)
    if base.id == "OpenROAD.RepairAntennas":
        if [child.id for child in base.Steps] != ["OpenROAD.DiodeInsertion", "OpenROAD.CheckAntennas"]:
            raise RuntimeError("Pinned antenna composite structure changed")
        diode, checker = base.Steps
        diode = type("Regional" + diode.__name__, (_RegionLegalizationMixin, diode), {})
        base = type("Regional" + base.__name__, (base,), {"Steps": [diode, checker]})
    if issubclass(base, OpenROAD.OpenROADStep):
        overrides = {}
        if base.id in GPL_STEP_IDS:
            overrides["config_vars"] = [*base.config_vars, PIN_DENSITY_VARIABLE]
        base = type("Regional" + base.__name__, (_RegionLegalizationMixin, base), overrides)
    steps.append(base)
    if base.id == "OpenROAD.IRDropReport":
        steps.append(AuditRegions)

@Flow.factory.register()
class GF180RegionsClassic(GF180BalancedClockgateClassic):
    Steps = steps

if __name__ == "__main__":
    from librelane.__main__ import cli
    cli()
