#!/usr/bin/env python3
"""Pinned balanced synthesis plus explicit physical regions and empty channels.

Regions are OpenDB EXCLUSIVE (DEF FENCE) regions with PHYSICAL_CLUSTER groups.
No supply domains are created. New CTS/repair cells are assigned before every
LibreLane detailed-placement invocation; original ownership remains immutable.
"""
from pathlib import Path
from typing import Optional, List
from decimal import Decimal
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
from design_contract import (load_contract, repair_catalogue, validate_repair_receipt,
    REPAIR_MODE, REPAIR_UPSTREAM_SHA256, REPAIR_COMMAND_CHAIN, sha,
    LOCAL_CAPACITY_KEY, ROUTING_METAL3_KEY, LOCAL_CAPACITY_STEP_HASHES, LOCAL_CAPACITY_COMMON_HASHES,
    LOCAL_CAPACITY_SEMANTICS, local_capacity_settings, local_capacity_hook_tcl,
    inject_local_capacity_script, validate_local_capacity_stage,
    COUNTER_M2_KEY, counter_m2_enabled, validate_counter_m2_env)
from gf180_balanced_clockgate_flow import GF180BalancedClockgateClassic, DESIGN_CONTRACT_VARIABLE
from post_grt_hold_policy import (KEY as HOLD_POLICY_KEY, prepare_hold_policy,
    write_hold_policy_receipt, preserve_native_reserve_env,
    TARGETED_HOLD_KEY, TARGETED_PHY_TX_KEY, TARGETED_ERROR_COUNTER_KEY, targeted_hold_enabled, preserve_targeted_hold_env)

HOLD_POLICY_VARIABLE = Variable(
    HOLD_POLICY_KEY, bool,
    "Restrict only stage45 native hold insertion to source-bound buf_1; retain native placement, routing and signoff.",
    default=False,
)

TARGETED_HOLD_VARIABLE = Variable(
    TARGETED_HOLD_KEY, bool,
    "Opt in to exactly27 semantic native capture-pin hold calls at650ps after the unchanged120ps global hold repair; preserve all native and final gates.",
    default=False,
)

class StrictTargetedPhyTxVariable(Variable):
    """Reject non-boolean raw input before LibreLane coerces it."""
    def compile(self, mutable_config, warning_list_ref, values_so_far=None,
                permissive_typing=False):
        key, value = mutable_config.check(self.name)
        if key is not None and type(value) is not bool:
            raise ValueError("PHY TX hold selector must be boolean")
        return super().compile(mutable_config, warning_list_ref, values_so_far,
                               permissive_typing)

TARGETED_PHY_TX_VARIABLE = StrictTargetedPhyTxVariable(
    TARGETED_PHY_TX_KEY, bool,
    "Append exactly one source-bound core.phy_tx dffsnq_1 capture hold call after the existing27; retain global120ps and all final gates.",
    default=False,
)

class StrictTargetedErrorCounterVariable(Variable):
    """Reject non-boolean raw endpoint selectors before native coercion."""
    def compile(self, mutable_config, warning_list_ref, values_so_far=None,
                permissive_typing=False):
        key, value = mutable_config.check(self.name)
        if key is not None and type(value) is not bool:
            raise ValueError("error counter hold selector must be boolean")
        return super().compile(mutable_config, warning_list_ref, values_so_far,
                               permissive_typing)

TARGETED_ERROR_COUNTER_VARIABLE = StrictTargetedErrorCounterVariable(
    TARGETED_ERROR_COUNTER_KEY, bool,
    "Append exactly one source-bound core.error_bits[0] capture hold call at650ps after the existing28; preserve global120ps, physical regions and final gates.",
    default=False,
)

DRT_OR_K1_KEY = "REGIONS_DRT_OR_K1"
DRT_OR_K1_VARIABLE = Variable(
    DRT_OR_K1_KEY, bool,
    "Enable native detailed-route ordering k=1 with seed42; preserve native antenna loops,64iterations and every signoff gate.",
    default=False,
)
DRT_UPSTREAM_SHA256 = "e7e4e4984dff976e96fdf42561b185000bc2a9a3a21553b9bc781cfaef94447f"

def drt_or_k1_script(original, enabled):
    if type(enabled) is not bool:
        raise ValueError("REGIONS_DRT_OR_K1 must be a boolean")
    if not enabled:
        return original
    anchor = "lappend drt_args -or_seed 42"
    if hashlib.sha256(original.encode()).hexdigest() != DRT_UPSTREAM_SHA256 or original.count(anchor) != 1 or "-or_k" in original:
        raise ValueError("Pinned native DRT source/order anchor differs")
    return original.replace(anchor, anchor + "\nlappend drt_args -or_k 1")



DRT_SEED43_KEY = "REGIONS_DRT_SEED43"
class StrictDRTSeed43Variable(Variable):
    """Reject nonboolean raw selectors before LibreLane coercion."""
    def compile(self, mutable_config, warning_list_ref, values_so_far=None,
                permissive_typing=False):
        key, value = mutable_config.check(self.name)
        if key is not None and type(value) is not bool:
            raise ValueError("REGIONS_DRT_SEED43 must be a boolean")
        return super().compile(mutable_config, warning_list_ref, values_so_far,
                               permissive_typing)

DRT_SEED43_VARIABLE = StrictDRTSeed43Variable(
    DRT_SEED43_KEY, bool,
    "Opt in to native route-order seed43 with k1; retain the selected bounded retries, native64 ceiling, antenna flow and every final gate.",
    default=False,
)

def drt_seed43_script(original, enabled, or_k1):
    """Change only the pinned seed token after unchanged k1/mixed injection."""
    if type(enabled) is not bool or type(or_k1) is not bool:
        raise ValueError("DRT seed43 and k1 selectors must be booleans")
    if not enabled:
        return original
    if not or_k1:
        raise ValueError("DRT seed43 requires native k1 ordering")
    anchor = "lappend drt_args -or_seed 42"
    if (original.splitlines().count(anchor) != 1 or original.count("-or_seed") != 1
            or original.splitlines().count("lappend drt_args -or_k 1") != 1):
        raise ValueError("DRT seed43 requires the unique pinned seed42/k1 anchors")
    return original.replace(anchor, "lappend drt_args -or_seed 43")


DRT_MIXED_KEY = "REGIONS_DRT_INITIAL24_RETRY64"
DRT_MIXED_VARIABLE = Variable(
    DRT_MIXED_KEY, bool,
    "Explicit mixed routing: initial end_iter24; one DRC-triggered end_iter64 retry; unchanged three native antenna repair attempts at64. Maximum calls5, schedule entries285.",
    default=False,
)
DRT_SHORT_KEY = "REGIONS_DRT_SHORT_RETRIES"
DRT_SHORT_VARIABLE = Variable(
    DRT_SHORT_KEY, bool,
    "With mixed routing+k1, use bounded positive-DRC ordinary retries: short-count at24 then final64, with public pin-access reset before each. Default count2 preserves seven-call policy; native antenna3x64 unchanged.",
    default=False,
)
DRT_SHORT_COUNT_KEY = "REGIONS_DRT_SHORT_RETRY_COUNT"
class StrictDRTShortRetryCountVariable(Variable):
    """Check raw input before LibreLane's integer conversion can truncate it."""
    def compile(self, mutable_config, warning_list_ref, values_so_far=None,
                permissive_typing=False):
        key, value = mutable_config.check(self.name)
        if key is not None and (type(value) is not int or not 2 <= value <= 6):
            raise ValueError("Short retry count must be an integer from2 through6")
        return super().compile(mutable_config, warning_list_ref, values_so_far,
                               permissive_typing)

DRT_SHORT_COUNT_VARIABLE = StrictDRTShortRetryCountVariable(
    DRT_SHORT_COUNT_KEY, int,
    "Number of positive-DRC ordinary retries at24 before final64 in short mode; strict2..6, default2. Maximum callsN+5, inclusive schedule entries25N+285.",
    default=2,
)
DRT_MIXED_INITIAL_CALL = "drt_run $i {*}$drt_args"
DRT_MIXED_INITIAL_REPLACEMENT = r'''# Reviewed one-shot policy: initial24, optional DRC retry64, native antenna64.
# Preserve the original implementation and its per-call DRC/ODB writes.
if {$::env(DRT_OPT_ITERS) != 64 || $::env(DRT_ANTENNA_REPAIR_ITERS) != 3} {
    error "Mixed routing requires configured64 and antenna budget3"
}
if {[llength [info commands functional_mixed_native_drt_run]]} {
    error "Mixed routing wrapper already installed"
}
set ::mixed_drt_full_args $drt_args
set ::mixed_drt_counts [dict create]
rename drt_run functional_mixed_native_drt_run
proc drt_run {i args} {
    if {$i ni {0 drc-retry 1 2 3} || [dict exists $::mixed_drt_counts $i]} {
        error "Unexpected or repeated mixed routing attempt"
    }
    set expected $::mixed_drt_full_args
    set limit 64
    if {$i eq "0"} {
        set expected [lreplace $expected 1 1 24]
        set limit 24
    }
    if {$args ne $expected} {error "Mixed routing arguments changed"}
    set directory "$::env(STEP_DIR)/drt-run-$i"
    if {[file exists $directory]} {error "Refusing to overwrite routing attempt"}
    puts "DRT_MIXED_BEGIN id=$i limit=$limit"
    functional_mixed_native_drt_run $i {*}$args
    set count [detailed_route_num_drvs]
    if {![string is integer -strict $count] || $count < 0} {
        error "Invalid completed native DRC count"
    }
    dict set ::mixed_drt_counts $i $count
    puts "DRT_MIXED_END id=$i limit=$limit drc=$count"
}
set mixed_initial_args [lreplace $drt_args 1 1 24]
drt_run $i {*}$mixed_initial_args
if {[dict get $::mixed_drt_counts 0] > 0} {
    # Pinned native regression 8935b2d42653f43e2ae8b8d6b4675a24a3c16f9faadfaa501c6f4f24db649259:
    # public PA rebuilds internal DRC state while retaining routed ODB geometry.
    puts "DRT_MIXED_RESET_BEGIN id=drc-retry"
    log_cmd pin_access -verbose 1
    puts "DRT_MIXED_RESET_END id=drc-retry"
    drt_run drc-retry {*}$drt_args
}'''
DRT_SHORT_INITIAL_REPLACEMENT = r'''# Bounded short-search policy: initial24, positive-only ordinary24/24/64, native antenna64.
# Preserve the original implementation and its per-call DRC/ODB writes.
if {$::env(DRT_OPT_ITERS) != 64 || $::env(DRT_ANTENNA_REPAIR_ITERS) != 3} {
    error "Mixed routing requires configured64 and antenna budget3"
}
if {[llength [info commands functional_mixed_native_drt_run]]} {
    error "Mixed routing wrapper already installed"
}
set ::mixed_drt_full_args $drt_args
set ::mixed_drt_counts [dict create]
rename drt_run functional_mixed_native_drt_run
proc drt_run {i args} {
    if {$i ni {0 drc-retry-1 drc-retry-2 drc-retry-3 1 2 3} || [dict exists $::mixed_drt_counts $i]} {
        error "Unexpected or repeated mixed routing attempt"
    }
    set expected $::mixed_drt_full_args
    set limit 64
    if {$i in {0 drc-retry-1 drc-retry-2}} {
        set expected [lreplace $expected 1 1 24]
        set limit 24
    }
    if {$args ne $expected} {error "Mixed routing arguments changed"}
    set directory "$::env(STEP_DIR)/drt-run-$i"
    if {[file exists $directory]} {error "Refusing to overwrite routing attempt"}
    puts "DRT_MIXED_BEGIN id=$i limit=$limit"
    functional_mixed_native_drt_run $i {*}$args
    set count [detailed_route_num_drvs]
    if {![string is integer -strict $count] || $count < 0} {
        error "Invalid completed native DRC count"
    }
    dict set ::mixed_drt_counts $i $count
    puts "DRT_MIXED_END id=$i limit=$limit drc=$count"
}
set mixed_initial_args [lreplace $drt_args 1 1 24]
drt_run $i {*}$mixed_initial_args
set mixed_previous_id 0
foreach {mixed_retry_id mixed_retry_limit} {drc-retry-1 24 drc-retry-2 24 drc-retry-3 64} {
    if {[dict get $::mixed_drt_counts $mixed_previous_id] == 0} {break}
    # Public PA rebuilds internal DRC state, retaining routed ODB geometry.
    # Pinned native state regression: 8935b2d42653f43e2ae8b8d6b4675a24a3c16f9faadfaa501c6f4f24db649259.
    puts "DRT_MIXED_RESET_BEGIN id=$mixed_retry_id"
    log_cmd pin_access -verbose 1
    puts "DRT_MIXED_RESET_END id=$mixed_retry_id"
    set mixed_retry_args [lreplace $drt_args 1 1 $mixed_retry_limit]
    drt_run $mixed_retry_id {*}$mixed_retry_args
    set mixed_previous_id $mixed_retry_id
}'''
DRT_K1_SHA256 = '07780d49c0c6156c0c8a974ed6d3634c694503b61bcf77f6e3bd9edb9ffa9a3f'
def drt_mixed_script(original, enabled, short_retries=False, short_retry_count=2):
    if type(enabled) is not bool:
        raise ValueError("Mixed routing selector must be a boolean")
    if type(short_retries) is not bool or (short_retries and not enabled):
        raise ValueError("Short retries must be boolean and require mixed routing")
    if type(short_retry_count) is not int or not 2 <= short_retry_count <= 6:
        raise ValueError("Short retry count must be an integer from2 through6")
    if not short_retries and short_retry_count != 2:
        raise ValueError("Nondefault short retry count requires short mode")
    if not enabled:
        return original
    if hashlib.sha256(original.encode()).hexdigest() != DRT_K1_SHA256:
        raise ValueError("Mixed routing requires exact pinned native k1 source")
    if original.count(DRT_MIXED_INITIAL_CALL) != 2:
        raise ValueError("Pinned initial and antenna routing call anchors differ")
    anchor = DRT_MIXED_INITIAL_CALL + "\n\nincr i"
    # Replace only the initial call; native antenna loop/call stays byte-identical.
    if original.count(anchor) != 1:
        raise ValueError("Pinned initial routing block differs")
    replacement = DRT_SHORT_INITIAL_REPLACEMENT if short_retries else DRT_MIXED_INITIAL_REPLACEMENT
    if short_retries and short_retry_count != 2:
        short_ids = [f"drc-retry-{i}" for i in range(1, short_retry_count + 1)]
        final_id = f"drc-retry-{short_retry_count + 1}"
        ordinary = [(ident, 24) for ident in short_ids] + [(final_id, 64)]
        changes = [
            ("# Bounded short-search policy: initial24, positive-only ordinary24/24/64, native antenna64.",
             f"# Bounded short-search policy: initial24, positive-only ordinary24 x{short_retry_count} then64, native antenna64."),
            ("if {$i ni {0 drc-retry-1 drc-retry-2 drc-retry-3 1 2 3}",
             "if {$i ni {0 " + " ".join(short_ids + [final_id]) + " 1 2 3}"),
            ("if {$i in {0 drc-retry-1 drc-retry-2}}",
             "if {$i in {0 " + " ".join(short_ids) + "}}"),
            ("foreach {mixed_retry_id mixed_retry_limit} {drc-retry-1 24 drc-retry-2 24 drc-retry-3 64}",
             "foreach {mixed_retry_id mixed_retry_limit} {" + " ".join(f"{ident} {limit}" for ident, limit in ordinary) + "}"),
        ]
        for old, new in changes:
            if replacement.count(old) != 1:
                raise ValueError("Pinned short retry template anchor differs")
            replacement = replacement.replace(old, new)
    return original.replace(anchor, replacement + "\n\nincr i")

HERE = Path(__file__).resolve().parent
GPL_STEP_IDS = frozenset({"OpenROAD.GlobalPlacement", "OpenROAD.GlobalPlacementSkipIO"})
PIN_DENSITY_VARIABLE = Variable(
    "REGIONS_DISABLE_PIN_DENSITY_ADJUST", bool,
    "Disable only the pinned global placer's initial pin-density area adjustment; all routing, legalization and signoff checks remain enabled.",
    default=False,
)

class StrictCounterM2Variable(Variable):
    def compile(self, mutable_config, warning_list_ref, values_so_far=None,
                permissive_typing=False):
        key, value = mutable_config.check(self.name)
        if key is not None and type(value) is not bool:
            raise ValueError("Counter Metal2 selector must be boolean")
        return super().compile(mutable_config, warning_list_ref, values_so_far,
                               permissive_typing)

COUNTER_M2_VARIABLE = StrictCounterM2Variable(
    COUNTER_M2_KEY, bool,
    "Reserve exactly10% of Metal2 capacity in the counter2x2 GCell neighborhood, retaining zero global reductions and all final checks.",
    default=False,
)

LOCAL_CAPACITY_VARIABLE = Variable(
    LOCAL_CAPACITY_KEY, Optional[List[Decimal]],
    "Reviewed post-CTS Metal2 rectangle and additional local reduction; registered once per native routing process.",
    default=None,
)

ROUTING_METAL3_VARIABLE = Variable(
    ROUTING_METAL3_KEY, Optional[Decimal],
    "Reviewed routing-only Metal3 reserve; only zero is supported with local Metal2 0.10. GPL remains unchanged.",
    default=None,
)

REPAIR_RC_VARIABLE = Variable(
    "REGIONS_POST_GRT_REPAIR_PLACEMENT_PARASITICS", bool,
    "Use placement RC only during post-GRT native design repair; prove original topology/regions and restore full global routing RC before continuing.",
    default=False,
)
REPAIR_CATALOGUE_VARIABLE = Variable(
    "REGIONS_REPAIR_LIBRARY_CATALOGUE", Optional[ConfigPath],
    "Reviewed source-bound positive-buffer and exact Liberty drive-family catalogue.",
    default=None,
)
REPAIR_PROOF_TCL = r"""

# Read-only original-state/topology proofs around native design repair.
# Positive-buffer and resize-family tables are generated from the pinned Liberty.
proc functional_repair_group {inst} {
    set group [$inst getGroup]
    if {$group == "NULL"} {return "<none>"}
    return [list [$group cget -this] [$group getName]]
}
proc functional_repair_origin {net {seen {}}} {
    if {$net == "NULL"} {return [list unconnected]}
    set name [$net getName]
    if {[lsearch -exact $seen $name] >= 0} {error "Combinational buffer loop at $name"}
    lappend seen $name
    if {[$net getSigType] in {POWER GROUND}} {return [list supply $name [$net getSigType]]}
    set sources {}
    foreach term [$net getITerms] {
        set mterm [$term getMTerm]
        set direction [$mterm getIoType]
        set inst [$term getInst]
        set master [[$inst getMaster] getName]
        if {$direction == "OUTPUT"} {
            if {[info exists ::functional_repair_constant($master)]} {
                lappend sources [list constant $::functional_repair_constant($master)]
            } elseif {[info exists ::functional_repair_buffer_input($master)]} {
                set input [$inst findITerm $::functional_repair_buffer_input($master)]
                if {$input == "NULL"} {error "Verified buffer has no expected input: [$inst getName]"}
                lappend sources [functional_repair_origin [$input getNet] $seen]
            } else {
                lappend sources [list cell [$inst getName] [$mterm getName]]
            }
        } elseif {$direction == "INOUT"} {
            lappend sources [list bidirectional [$inst getName] [$mterm getName]]
        }
    }
    foreach term [$net getBTerms] {
        if {[$term getIoType] in {INPUT INOUT}} {
            lappend sources [list port [$term getName] [$term getIoType]]
        }
    }
    if {![llength $sources]} {return [list undriven $name]}
    set sources [lsort $sources]
    if {[llength $sources] == 1} {return [lindex $sources 0]}
    return [list multidriver $sources]
}
# Actual driver multiplicity is independent of collapsed logical origin.
# Existing analogue INOUT nets are allowed only with their exact source set.
proc functional_repair_multidrivers {block} {
    set result [dict create]
    foreach net [$block getNets] {
        if {[$net getSigType] in {POWER GROUND}} {continue}
        set sources {}
        foreach term [$net getITerms] {
            set mt [$term getMTerm]
            if {[$mt getIoType] in {OUTPUT INOUT}} {
                lappend sources [list cell [[$term getInst] getName] [$mt getName] [$mt getIoType]]
            }
        }
        foreach term [$net getBTerms] {
            if {[$term getIoType] in {INPUT INOUT}} {
                lappend sources [list port [$term getName] [$term getIoType]]
            }
        }
        if {[llength $sources] > 1} {dict set result [$net getName] [lsort $sources]}
    }
    return $result
}
proc functional_repair_physical_only {inst} {
    set master [$inst getMaster]
    if {[$master getType] ni {CORE_WELLTAP CORE_SPACER ENDCAP_PRE ENDCAP_POST CORE_ANTENNACELL}} {return 0}
    foreach term [$inst getITerms] {
        set mt [$term getMTerm]
        if {[$mt getSigType] ni {POWER GROUND} && [$mt getIoType] in {OUTPUT INOUT}} {return 0}
    }
    return 1
}
proc functional_repair_logic {block names} {
    set records {}
    foreach name [lsort $names] {
        set inst [$block findInst $name]
        if {$inst == "NULL"} {error "Original instance removed: $name"}
        set pins {}
        foreach term [$inst getITerms] {
            set mt [$term getMTerm]
            set direction [$mt getIoType]
            if {$direction in {INPUT INOUT}} {
                lappend pins [list [$mt getName] $direction [functional_repair_origin [$term getNet]]]
            } else {
                lappend pins [list [$mt getName] $direction]
            }
        }
        lappend records [list $name [lsort $pins]]
    }
    set ports {}
    foreach term [$block getBTerms] {
        set item [list [$term getName] [$term getIoType]]
        if {[$term getIoType] in {OUTPUT INOUT}} {
            lappend item [functional_repair_origin [$term getNet]]
        }
        lappend ports $item
    }
    return [list $records [lsort $ports]]
}
proc functional_repair_layout {block} {
    set groups {}
    foreach g [$block getGroups] {
        set region [$g getRegion]
        if {$region == "NULL"} {error "Missing functional fence"}
        set rects {}
        foreach r [$region getBoundaries] {
            lappend rects [list [$r xMin] [$r yMin] [$r xMax] [$r yMax]]
        }
        lappend groups [list [$g cget -this] [$g getName] [$g getType] [$region cget -this] [$region getName] [$region getRegionType] [lsort $rects]]
    }
    if {[llength $groups] != 7} {error "Expected exactly seven unchanged fences"}
    set rows {}
    foreach row [$block getRows] {
        set r [$row getBBox]
        lappend rows [list [$row cget -this] [$row getName] [$row getOrigin] [$row getOrient] [$row getDirection] [$row getSpacing] [$row getSiteCount] [[$row getSite] cget -this] [$r xMin] [$r yMin] [$r xMax] [$r yMax]]
    }
    return [list [lsort $groups] [lsort $rows]]
}
proc functional_repair_write {name content} {
    file mkdir $::env(FUNCTIONAL_REPAIR_PROOF_DIR)
    set f [open [file join $::env(FUNCTIONAL_REPAIR_PROOF_DIR) $name] w]
    puts $f $content
    close $f
}
proc functional_repair_begin {} {
    set block [ord::get_db_block]
    set ::functional_repair_restored 0
    set ::functional_repair_originals [dict create]
    set ::functional_repair_multidrivers_before [functional_repair_multidrivers $block]
    dict for {net sources} $::functional_repair_multidrivers_before {
        foreach source $sources {
            if {[lindex $source end] ne "INOUT"} {error "Pre-existing digital signal multiple-driver net: $net"}
        }
    }
    set ::functional_repair_ff_before 0
    set ::functional_repair_icg_before 0
    foreach inst [$block getInsts] {
        set master [[$inst getMaster] getName]
        if {[string match "*__dff*" $master]} {incr ::functional_repair_ff_before}
        if {[string match "*__icgtp_*" $master]} {incr ::functional_repair_icg_before}
        set fixed {}
        if {[$inst isFixed]} {
            set r [$inst getBBox]
            set fixed [list [$inst getLocation] [$inst getOrient] [$inst getPlacementStatus] [$r xMin] [$r yMin] [$r xMax] [$r yMax]]
        }
        dict set ::functional_repair_originals [$inst getName] [list [$inst cget -this] $master [functional_repair_group $inst] $fixed]
    }
    set ::functional_repair_layout_before [functional_repair_layout $block]
    set ::functional_repair_logic_before [functional_repair_logic $block [dict keys $::functional_repair_originals]]
    functional_repair_write topology-before.tcllist $::functional_repair_logic_before
    functional_repair_write layout-before.tcllist $::functional_repair_layout_before
    functional_repair_write originals-before.tcllist $::functional_repair_originals
    puts "FUNCTIONAL_DESIGN_REPAIR_BEGIN originals=[dict size $::functional_repair_originals] ff=$::functional_repair_ff_before icg=$::functional_repair_icg_before; all seven fences remain attached."
}
proc functional_repair_finish {} {
    if {![info exists ::functional_repair_restored] || !$::functional_repair_restored} {error "Full global routing/parasitics restoration was not completed"}
    set block [ord::get_db_block]
    if {[functional_repair_layout $block] ne $::functional_repair_layout_before} {error "Design repair changed rows or fence objects/rectangles"}
    dict for {name before} $::functional_repair_originals {
        lassign $before identity master group fixed
        set inst [$block findInst $name]
        if {$inst == "NULL" || [$inst cget -this] ne $identity || [functional_repair_group $inst] ne $group} {error "Original instance identity/group changed: $name"}
        set current [[$inst getMaster] getName]
        if {$current ne $master} {
            if {![info exists ::functional_repair_family($master)] || ![info exists ::functional_repair_family($current)] || $::functional_repair_family($master) ne $::functional_repair_family($current)} {error "Unverified logical master substitution: $name $master -> $current"}
        }
        if {[llength $fixed]} {
            set r [$inst getBBox]
            set now [list [$inst getLocation] [$inst getOrient] [$inst getPlacementStatus] [$r xMin] [$r yMin] [$r xMax] [$r yMax]]
            if {$now ne $fixed || $current ne $master || ![$inst isFixed]} {error "Fixed original moved or changed: $name"}
        }
    }
    set after [functional_repair_logic $block [dict keys $::functional_repair_originals]]
    functional_repair_write topology-after.tcllist $after
    functional_repair_write layout-after.tcllist [functional_repair_layout $block]
    if {$after ne $::functional_repair_logic_before} {error "Buffer-collapsed original sink/top-port topology changed"}
    set multi_after [functional_repair_multidrivers $block]
    if {$multi_after ne $::functional_repair_multidrivers_before} {error "Signal driver multiplicity or original analogue INOUT contributors changed"}
    functional_repair_write multidrivers-before.tcllist $::functional_repair_multidrivers_before
    functional_repair_write multidrivers-after.tcllist $multi_after
    set added 0; set ff 0; set icg 0; set physical_exceptions {}
    foreach inst [$block getInsts] {
        set master [[$inst getMaster] getName]
        if {[string match "*__dff*" $master]} {incr ff}
        if {[string match "*__icgtp_*" $master]} {incr icg}
        if {![dict exists $::functional_repair_originals [$inst getName]]} {
            if {![info exists ::functional_repair_buffer_input($master)]} {error "Unexpected newly inserted nonpositive-buffer instance: [$inst getName] ($master)"}
            incr added
        }
        if {[[$inst getMaster] isBlock]} {continue}
        set r [$inst getBBox]; set group [$inst getGroup]; set owners {}
        foreach g [$block getGroups] {
            foreach b [[$g getRegion] getBoundaries] {
                if {[$r xMin] >= [$b xMin] && [$r yMin] >= [$b yMin] && [$r xMax] <= [$b xMax] && [$r yMax] <= [$b yMax]} {lappend owners [$g cget -this]}
            }
        }
        if {[llength $owners] != 1} {error "Instance outside unique island: [$inst getName]"}
        if {$group == "NULL"} {
            if {![dict exists $::functional_repair_originals [$inst getName]] || ![functional_repair_physical_only $inst]} {error "Functional instance lacks required containment-owner group: [$inst getName]"}
            lappend physical_exceptions [$inst getName]
        } elseif {[lindex $owners 0] ne [$group cget -this]} {error "Instance outside its original/assigned fence: [$inst getName]"}
    }
    if {$ff != $::functional_repair_ff_before || $icg != $::functional_repair_icg_before} {error "State or ICG count changed in repair"}
    check_placement -verbose
    functional_repair_write physical-only-exceptions.tcllist [lsort $physical_exceptions]
    set summary [format {{"schema_version":1,"passed":true,"original_instances":%d,"positive_buffers_added":%d,"flip_flops":%d,"clock_gates":%d,"physical_only_ungrouped_original_count":%d,"physical_only_exception_names_file":"physical-only-exceptions.tcllist","signal_driver_multiplicity_preserved":true,"inserted_buffers_have_exact_containment_owner_group":true,"all_original_identity_and_groups_preserved":true,"fixed_original_geometry_preserved":true,"all_original_sink_and_top_port_origins_preserved":true,"pinned_library_equivalent_drive_changes_only":true,"all_seven_fences_and_rows_unchanged":true,"all_final_cells_inside_own_island":true,"native_placement_check_passed":true,"global_routing_parasitics_restored":true}} [dict size $::functional_repair_originals] $added $ff $icg [llength $physical_exceptions]]
    functional_repair_write checks.json $summary
    puts "FUNCTIONAL_DESIGN_REPAIR_PROOF originals=[dict size $::functional_repair_originals] positive_buffers_added=$added ff=$ff icg=$icg all_original_origins/groups/fixed_geometry/rows/fences_preserved native_placement_passed global_parasitics_restored"
}
"""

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
    config_vars = [Variable("REGIONS_FILE", ConfigPath, "Explicit physical functional-region rectangles."), DESIGN_CONTRACT_VARIABLE, Variable("REGIONS_ROW_PHASE_82", bool, "Reviewed GF26e 1x2 82-row origin3.36 experiment before region cutting.", default=False)]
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
        if self.config["DESIGN_CONTRACT"]:
            command += ["--design-contract", str(self.config["DESIGN_CONTRACT"])]
        subprocess.run(command, check=True)
        result = super().run(state_in, **kwargs)
        if self.config["REGIONS_ROW_PHASE_82"]:
            self._read_row_phase_output(result, **kwargs)
        return result
    def _read_row_phase_output(self, result, **kwargs):
        views, unused_metrics = result
        output = Path(str(views[DesignFormat.ODB]))
        before = sha(output)
        script = HERE / "read_row_phase.py"
        helper = HERE / "phase_regions_rows.py"
        contract = load_contract(self.config["DESIGN_CONTRACT"])
        # design_contract.ROOT is the actual repository, including isolated smoke copies.
        from design_contract import ROOT as repository
        for source in (script, helper):
            relative = str(source.resolve().relative_to(repository))
            if contract["other_inputs_sha256"].get(relative) != sha(source):
                raise RuntimeError("Unbound row-phase readback source: " + relative)
        command = [self.get_openroad_path(), "-exit", "-no_splash", "-python",
                   str(script), str(output), "--report",
                   str(Path(self.step_dir) / "row-phase-output-readback.json")]
        record = {"schema_version": 1, "argv": command,
                  "input_odb": {"path": str(output.resolve().relative_to(repository)), "sha256": before},
                  "reader": {"path": str(script.resolve().relative_to(repository)), "sha256": sha(script)}}
        (Path(self.step_dir) / "row-phase-output-readback-command.json").write_text(json.dumps(record, indent=2) + "\n")
        unused, env = self.extract_env(kwargs)
        env["PYTHONPATH"] = ":".join((env.get("PYTHONPATH", ""), str(HERE), str(Path(get_script_dir()) / "odbpy")))
        self.run_subprocess(command, env=env, log_to=str(Path(self.step_dir) / "row-phase-output-readback.log"), check=True)
        if sha(output) != before:
            raise RuntimeError("Row-phase readback modified the output database")
    def get_subcommand(self):
        return ["--regions", str(self.config["REGIONS_FILE"]), "--ownership", str(self.ownership_path), "--report", str(Path(self.step_dir) / "region_floorplan.json"), *(["--row-phase-82"] if self.config["REGIONS_ROW_PHASE_82"] else [])]

class _RegionLegalizationMixin:
    def run(self, state_in, **kwargs):
        if self.id == "OpenROAD.ResizerTimingPostGRT":
            targeted_hold_enabled(self.config)
        enabled = (self.id == "OpenROAD.RepairDesignPostGRT"
                   and self.config["REGIONS_POST_GRT_REPAIR_PLACEMENT_PARASITICS"])
        local_enabled = (self.id in LOCAL_CAPACITY_STEP_HASHES
                         and local_capacity_settings(self.config) is not None)
        hold_enabled = (self.id == "OpenROAD.ResizerTimingPostGRT"
                        and self.config[HOLD_POLICY_KEY])
        if not enabled and not local_enabled and not hold_enabled:
            return super().run(state_in, **kwargs)
        if hold_enabled:
            self._hold_input_def = Path(str(state_in[DesignFormat.DEF]))
            self._hold_input_def_sha = sha(self._hold_input_def)
        self._repair_input_odb = Path(str(state_in[DesignFormat.ODB]))
        self._repair_input_sha = sha(self._repair_input_odb)
        result = super().run(state_in, **kwargs)
        views, unused_metrics = result
        output = Path(str(views[DesignFormat.ODB]))
        if sha(self._repair_input_odb) != self._repair_input_sha:
            raise RuntimeError("Native routing/repair changed its frozen input database")
        defer_local = local_enabled and hold_enabled and counter_m2_enabled(self.config)
        if local_enabled:
            if counter_m2_enabled(self.config):
                self._preserve_local_capacity_env()
            if not defer_local:
                self._write_local_capacity_receipt(output)
        if hold_enabled:
            self._write_hold_policy_receipt(views, kwargs, finalize_local=defer_local)
        if not enabled:
            return result
        root = HERE.parent
        step = Path(self.step_dir)
        proof = step / "functional_" / "repair-proof"
        checks = json.loads((proof/"checks.json").read_text())
        sources = [*self._repair_sources, step/"config.json", step/"state_in.json"]
        receipt = {
            "schema_version":1, "step_id":self.id, "mode":REPAIR_MODE,
            "design_contract":self._repair_contract["_binding"],
            "input_odb":{"path":str(self._repair_input_odb.relative_to(root)), "sha256":self._repair_input_sha},
            "output_odb":{"path":str(output.relative_to(root)), "sha256":sha(output)},
            "native_margins":{"cap_percent":50, "slew_percent":30, "max_wire_length":0},
            "command_chain":REPAIR_COMMAND_CHAIN,
            "checks":checks,
            "source_files_sha256":{str(p.relative_to(root)):sha(p) for p in sources},
            "proof_files_sha256":{str(p.relative_to(root)):sha(p) for p in sorted(proof.iterdir()) if p.is_file()},
            "library_files_sha256":self._repair_libraries,
        }
        (step/"functional_repair_receipt.json").write_text(json.dumps(receipt,indent=2)+"\n")
        validate_repair_receipt(step, self.config, self._repair_contract)
        return result

    def _write_hold_policy_receipt(self, views, kwargs, *, finalize_local=False):
        step = Path(self.step_dir)
        output_odb = Path(str(views[DesignFormat.ODB]))
        output_def = Path(str(views[DesignFormat.DEF]))
        if sha(self._hold_input_def) != self._hold_input_def_sha:
            raise RuntimeError("Native hold repair changed its input DEF")
        proof = step / "functional_" / "hold-policy"
        reader = HERE / "read_post_grt_hold_policy.py"
        command = ["openroad", "-exit", "-no_splash", "-python", str(reader),
            "--input-odb", str(self._repair_input_odb), "--input-def", str(self._hold_input_def),
            "--assigned-odb", str(proof/"assigned.odb"), "--assigned-def", str(proof/"assigned.def"),
            "--output-odb", str(output_odb), "--output-def", str(output_def),
            "--report-dir", str(proof/"readback"),
            "--contract", str(self._hold_meta["contract"]["_binding"]["path"])]
        native_files = [self._repair_input_odb, self._hold_input_def,
                        proof/"assigned.odb", proof/"assigned.def", output_odb, output_def]
        before = {str(p): sha(p) for p in native_files}
        (step/"hold-policy-readback-command.json").write_text(json.dumps({
            "schema_version":1, "argv":command, "reader_sha256":sha(reader),
            "input_files_sha256":before}, indent=2)+"\n")
        preserve_native_reserve_env(step, self.config, self._hold_meta)
        preserve_targeted_hold_env(step, self.config, self._hold_meta)
        unused, env = self.extract_env(kwargs)
        env["PYTHONPATH"] = ":".join((env.get("PYTHONPATH",""),str(HERE)))
        self.run_subprocess(command, env=env, log_to=str(step/"hold-policy-readback.log"), check=True)
        if any(sha(p)!=h for p,h in before.items()):
            raise RuntimeError("Hold-policy readback changed native views")
        if finalize_local:
            self._write_local_capacity_receipt(output_odb)
        # Native state_out.json is written by the outer framework after run().
        # Here replay returned views; the public host validator additionally
        # requires completed state_out and its exact ODB/DEF chain.
        write_hold_policy_receipt(step, self.config, self._hold_meta,
            self._repair_input_odb, self._hold_input_def, output_odb, output_def)

    def _local_capacity_script(self, upstream, core):
        settings = local_capacity_settings(self.config)
        name, expected = LOCAL_CAPACITY_STEP_HASHES[self.id]
        if upstream.name != name or sha(upstream) != expected:
            raise RuntimeError("Pinned local routing upstream changed: "+self.id)
        if not self.config["DESIGN_CONTRACT"]:
            raise RuntimeError("Local routing hook requires a reviewed design contract")
        self._local_contract = load_contract(str(self.config["DESIGN_CONTRACT"]))
        folder = Path(self.step_dir)/"functional_"/"local-capacity"
        folder.mkdir(parents=True, exist_ok=True)
        copies = [(upstream, folder/("upstream-"+name), expected)]
        for common, expected_sha in LOCAL_CAPACITY_COMMON_HASHES.items():
            source = Path(get_script_dir())/"openroad"/"common"/(common+".tcl")
            copies.append((source, folder/("upstream-common-"+common+".tcl"), expected_sha))
        for source, target, expected_sha in copies:
            if sha(source) != expected_sha:
                raise RuntimeError("Pinned native routing setup changed: "+str(source))
            target.write_bytes(source.read_bytes())
        (folder/"core.tcl").write_text(core)
        (folder/"hook.tcl").write_text(local_capacity_hook_tcl(self.id, settings["adjustment"], settings.get("routing_metal3_adjustment"), profile=settings.get("profile")))
        self._local_settings = settings
        self._local_generated = folder.parent/name
        self._local_sources = [HERE/"design_contract.py", HERE/"gf180_regions_flow.py",
            Path(self._local_contract["_binding"]["path"]), *[x[1] for x in copies],
            folder/"core.tcl", folder/"hook.tcl", folder/"execution.json",
            self._local_generated]
        return inject_local_capacity_script(core, folder/"hook.tcl")

    def _preserve_local_capacity_env(self):
        step = Path(self.step_dir)
        text = (step/"_env.tcl").read_text()
        validate_counter_m2_env(text, self.config)
        target = step/"functional_"/"local-capacity"/"native-env.tcl"
        with target.open("x") as stream:
            stream.write(text)
        self._local_sources.append(target)

    def _write_local_capacity_receipt(self, output):
        step = Path(self.step_dir)
        root = HERE.parent
        sources = [*self._local_sources, step/"config.json", step/"state_in.json",
                   step/"_env.tcl", step/"COMMANDS", step/(self.id.lower().replace(".","-")+".log")]
        receipt = {"schema_version":1, "step_id":self.id,
            "settings":self._local_settings, "semantics":LOCAL_CAPACITY_SEMANTICS,
            "design_contract":self._local_contract["_binding"],
            "input_odb":{"path":str(self._repair_input_odb.relative_to(root)), "sha256":self._repair_input_sha},
            "output_odb":{"path":str(output.relative_to(root)), "sha256":sha(output)},
            "files_sha256":{str(p.relative_to(root)):sha(p) for p in sources}}
        (step/"functional_local_capacity_receipt.json").write_text(json.dumps(receipt,indent=2)+"\n")
        validate_local_capacity_stage(step, self.config, self._local_contract)

    def _guarded_repair_script(self, upstream, original, injected):
        if sha(upstream) != REPAIR_UPSTREAM_SHA256:
            raise RuntimeError("Pinned post-GRT design-repair Tcl changed")
        if not self.config["DESIGN_CONTRACT"] or not self.config["REGIONS_REPAIR_LIBRARY_CATALOGUE"]:
            raise RuntimeError("Guarded repair requires a reviewed design and library catalogue")
        if not self.config["GRT_DESIGN_REPAIR_RUN_GRT"] or self.config["GRT_ALLOW_CONGESTION"]:
            raise RuntimeError("Full zero-overflow GRT restoration is mandatory")
        for key, value in (("GRT_DESIGN_REPAIR_MAX_CAP_PCT",50),
                           ("GRT_DESIGN_REPAIR_MAX_SLEW_PCT",30),
                           ("GRT_DESIGN_REPAIR_MAX_WIRE_LENGTH",0)):
            if float(self.config[key]) != value:
                raise RuntimeError("Reviewed native repair margin changed: " + key)
        contract = load_contract(str(self.config["DESIGN_CONTRACT"]))
        catalogue_path = Path(str(self.config["REGIONS_REPAIR_LIBRARY_CATALOGUE"]))
        catalogue, catalogue_files, libraries = repair_catalogue(catalogue_path, contract)
        actual_libs = {str(Path(str(p)).resolve()) for entries in self.config["CELL_LIBS"].values() for p in entries}
        if actual_libs != set(libraries):
            raise RuntimeError("Native CELL_LIBS differ from reviewed repair catalogue")
        target = Path(self.step_dir)/"functional_"
        target.mkdir(exist_ok=True)
        proof = target/"repair-proof"
        proof.mkdir()
        guard = target/"design-repair-guard.tcl"
        guard.write_text(REPAIR_PROOF_TCL)
        upstream_copy = target/"upstream-repair_design_postgrt.tcl"
        upstream_copy.write_bytes(upstream.read_bytes())
        native_files = [upstream_copy]
        for name in ("io", "resizer", "dpl", "grt", "set_rc", "set_routing_layers", "set_layer_adjustments"):
            source = Path(get_script_dir())/"openroad"/"common"/(name+".tcl")
            copied = target/("upstream-common-"+name+".tcl")
            copied.write_bytes(source.read_bytes())
            native_files.append(copied)
        repair = "log_cmd repair_design {*}$arg_list"
        if injected.count(repair) != 1 or injected.count("write_views") != 1:
            raise RuntimeError("Pinned repair/restoration call structure changed")
        injected = injected.replace(repair, "functional_repair_begin\nlog_cmd estimate_parasitics -placement\n"+repair)
        injected = injected.replace("write_views",
            "if {!$::env(GRT_DESIGN_REPAIR_RUN_GRT)} {error {Explicit post-repair full GRT required}}\n"
            "log_cmd estimate_parasitics -global_routing\n"
            "set ::functional_repair_restored 1\n"
            "functional_repair_finish\nwrite_views")
        prefix = ("set ::env(FUNCTIONAL_REPAIR_PROOF_DIR) {"+str(proof)+"}\n"
                  "source {"+str(catalogue_path.with_suffix(".tcl"))+"}\n"
                  "source {"+str(guard)+"}\n")
        self._repair_contract = contract
        self._repair_libraries = libraries
        self._repair_sources = [
            HERE/"design_contract.py", HERE/"gf180_regions_flow.py",
            Path(contract["_binding"]["path"]), guard, *native_files,
            *[HERE.parent/p for p in catalogue_files],
            target/upstream.name,
        ]
        return prefix+injected
    def get_script_path(self):
        upstream = Path(super().get_script_path())
        original = upstream.read_text()
        marker = "source $::env(SCRIPTS_DIR)/openroad/common/dpl.tcl"
        injected = original
        if marker in original:
            injected = RECONCILE_TCL + "\n" + injected.replace(marker, "functional_assign_new_cells\n" + marker)
        if self.id == "OpenROAD.RepairDesignPostGRT" and self.config["REGIONS_POST_GRT_REPAIR_PLACEMENT_PARASITICS"]:
            injected = self._guarded_repair_script(upstream, original, injected)
        if self.id == "OpenROAD.ResizerTimingPostGRT" and self.config[HOLD_POLICY_KEY]:
            injected, self._hold_meta = prepare_hold_policy(
                self.step_dir, self.config, upstream, injected,
                Path(get_script_dir())/"openroad")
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
            if self.config[DRT_OR_K1_KEY] and (self.config["DRT_OPT_ITERS"] != 64 or self.config["DRT_ANTENNA_REPAIR_ITERS"] != 3):
                raise ValueError("DRT ordering experiment requires unchanged native iteration budgets")
            injected = drt_or_k1_script(injected, self.config[DRT_OR_K1_KEY])
            if self.config[DRT_MIXED_KEY] and not self.config[DRT_OR_K1_KEY]:
                raise ValueError("Mixed routing requires native k1 ordering")
            injected = drt_mixed_script(injected, self.config[DRT_MIXED_KEY], self.config[DRT_SHORT_KEY], self.config[DRT_SHORT_COUNT_KEY])
            injected = drt_seed43_script(injected, self.config[DRT_SEED43_KEY], self.config[DRT_OR_K1_KEY])
            antenna_call = "[log_cmd repair_antennas {*}$arg_list]"
            if injected.count(antenna_call) != 1:
                raise RuntimeError("Pinned DRT antenna-call structure changed")
            injected = NATIVE_ANTENNA_TCL + "\n" + injected.replace(antenna_call, "[log_cmd functional_repair_antennas {*}$arg_list]")
        if self.id in LOCAL_CAPACITY_STEP_HASHES and local_capacity_settings(self.config) is not None:
            injected = self._local_capacity_script(upstream, injected)
        if injected == original:
            return str(upstream)
        target = Path(self.step_dir) / "functional_" / upstream.name
        target.parent.mkdir(exist_ok=True)
        target.write_text(injected)
        if self.id == "OpenROAD.DetailedRouting" and self.config[DRT_OR_K1_KEY]:
            (target.parent / "upstream-drt.tcl").write_bytes(upstream.read_bytes())
        if self.id == "OpenROAD.ResizerTimingPostGRT" and self.config[HOLD_POLICY_KEY]:
            self._hold_meta["source_hashes"][str(target)] = sha(target)
        (target.parent / "UPSTREAM.sha256").write_text(hashlib.sha256(upstream.read_bytes()).hexdigest() + "  " + str(upstream) + "\n")
        return str(target)


BOUNDARY_TAP_VARIABLE = Variable(
    "REGIONS_BOUNDARY_FILLTIES", bool,
    "Insert source-bound native fillties at touching functional-row seams after native taps; all qualification gates remain required.",
    default=False,
)

class _BoundaryTapInsertionMixin:
    def _boundary_proposal_manifest(self):
        # Only an isolated smoke subclass may override this. Production proof
        # acceptance requires source_binding.kind == "contract".
        return None

    def run(self, state_in, **kwargs):
        result = super().run(state_in, **kwargs)
        if not self.config["REGIONS_BOUNDARY_FILLTIES"]:
            return result
        views, metrics = result
        step = Path(self.step_dir)
        native = step / "native-tapendcap"
        native.mkdir()
        odb_path = Path(str(views[DesignFormat.ODB]))
        def_path = Path(str(views[DesignFormat.DEF]))
        saved_odb = native / odb_path.name
        saved_def = native / def_path.name
        odb_path.rename(saved_odb)
        def_path.rename(saved_def)
        inputs = {str(p): sha(p) for p in (saved_odb, saved_def, step/"config.json", step/"state_in.json")}
        (step/"boundary-tap-native-output.json").write_text(json.dumps({
            "schema_version":1, "native_output_sha256":inputs,
            "native_odb":str(saved_odb), "native_def":str(saved_def),
            "final_odb":str(odb_path), "final_def":str(def_path),
        },indent=2)+"\n")
        proof = step / "boundary-tap-proof.json"
        command = ["openroad", "-exit", "-no_splash", "-python", str(HERE/"boundary_taps.py"),
            "--input-odb", str(saved_odb), "--output-odb", str(odb_path), "--output-def", str(def_path),
            "--proof", str(proof), "--config", str(step/"config.json"),
            "--regions", str(self.config["REGIONS_FILE"]), "--contract", str(self.config["DESIGN_CONTRACT"])]
        proposal = self._boundary_proposal_manifest()
        if proposal is not None:
            command += ["--proposal-manifest", str(proposal)]
        (step/"boundary-tap-producer-command.json").write_text(json.dumps({
            "schema_version":1,"argv":command,
            "helper":{"path":str(HERE/"boundary_taps.py"),"sha256":sha(HERE/"boundary_taps.py")},
            "input_odb":{"path":str(saved_odb),"sha256":sha(saved_odb)}
        },indent=2)+"\n")
        unused, env = self.extract_env(kwargs)
        env["PYTHONPATH"] = ":".join((env.get("PYTHONPATH",""),str(HERE),str(HERE.parent/"tools")))
        self.run_subprocess(command, env=env, log_to=str(step/"boundary-tap-producer.log"), check=True)
        if any(sha(p)!=h for p,h in inputs.items()):
            raise RuntimeError("Boundary producer changed its native source/config/state")
        before = sha(odb_path)
        report = step/"boundary-tap-output-readback.json"
        reader = HERE/"read_boundary_taps.py"
        read_command = ["openroad","-exit","-no_splash","-python",str(reader),str(odb_path),"--report",str(report)]
        (step/"boundary-tap-output-readback-command.json").write_text(json.dumps({
            "schema_version":1,"argv":read_command,
            "input_odb":{"path":str(odb_path),"sha256":before},
            "reader":{"path":str(reader),"sha256":sha(reader)}
        },indent=2)+"\n")
        self.run_subprocess(read_command, env=env, log_to=str(step/"boundary-tap-output-readback.log"), check=True)
        if sha(odb_path)!=before:
            raise RuntimeError("Boundary readback modified completed ODB")
        refreshed = json.loads(proof.read_text())["post_insertion_metrics"]
        (step/"boundary-tap-post-metrics.json").write_text(json.dumps({
            "schema_version":1,"input_odb":{"path":str(odb_path),"sha256":before},
            "metrics":refreshed
        },indent=2)+"\n")
        metrics = dict(metrics)
        metrics.update(refreshed)
        return views, metrics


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
        diode = type("Regional" + diode.__name__, (_RegionLegalizationMixin, diode),
                     {"config_vars":[*diode.config_vars, LOCAL_CAPACITY_VARIABLE, ROUTING_METAL3_VARIABLE, COUNTER_M2_VARIABLE, DESIGN_CONTRACT_VARIABLE]})
        base = type("Regional" + base.__name__, (base,), {"Steps": [diode, checker]})
    if issubclass(base, OpenROAD.OpenROADStep):
        overrides = {}
        if base.id == "OpenROAD.RepairDesignPostGRT":
            overrides["config_vars"] = [*base.config_vars, REPAIR_RC_VARIABLE, REPAIR_CATALOGUE_VARIABLE, DESIGN_CONTRACT_VARIABLE]
        if base.id == "OpenROAD.ResizerTimingPostGRT":
            overrides["config_vars"] = [*base.config_vars, HOLD_POLICY_VARIABLE, TARGETED_HOLD_VARIABLE, TARGETED_PHY_TX_VARIABLE, TARGETED_ERROR_COUNTER_VARIABLE,
                                       REPAIR_CATALOGUE_VARIABLE, DESIGN_CONTRACT_VARIABLE]
        if base.id == "OpenROAD.DetailedRouting":
            overrides["config_vars"] = [*base.config_vars, DRT_OR_K1_VARIABLE, DRT_MIXED_VARIABLE, DRT_SHORT_VARIABLE, DRT_SHORT_COUNT_VARIABLE, DRT_SEED43_VARIABLE]
        if base.id in GPL_STEP_IDS:
            overrides["config_vars"] = [*base.config_vars, PIN_DENSITY_VARIABLE]
        if base.id in LOCAL_CAPACITY_STEP_HASHES:
            variables = [*overrides.get("config_vars", base.config_vars), LOCAL_CAPACITY_VARIABLE, ROUTING_METAL3_VARIABLE, COUNTER_M2_VARIABLE]
            if not any(v.name == "DESIGN_CONTRACT" for v in variables):
                variables.append(DESIGN_CONTRACT_VARIABLE)
            overrides["config_vars"] = variables
        base = type("Regional" + base.__name__, (_RegionLegalizationMixin, base), overrides)
    if base.id == "OpenROAD.TapEndcapInsertion":
        variables = [*base.config_vars, BOUNDARY_TAP_VARIABLE, RegionFloorplan.config_vars[0], DESIGN_CONTRACT_VARIABLE]
        base = type("Boundary" + base.__name__, (_BoundaryTapInsertionMixin, base), {"config_vars":variables})
    steps.append(base)
    if base.id == "OpenROAD.IRDropReport":
        steps.append(AuditRegions)

@Flow.factory.register()
class GF180RegionsClassic(GF180BalancedClockgateClassic):
    Steps = steps

if __name__ == "__main__":
    from librelane.__main__ import cli
    cli()
