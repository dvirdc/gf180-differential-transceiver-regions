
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

# Copyright 2020-2022 Efabless Corporation
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
source $::env(SCRIPTS_DIR)/openroad/common/io.tcl
read_current_odb

set diode_cell [lindex [split $::env(DIODE_CELL) "/"] 0]

set arg_list [list]
lappend arg_list $diode_cell
lappend arg_list -iterations $::env(GRT_ANTENNA_REPAIR_ITERS)
lappend arg_list -ratio_margin $::env(GRT_ANTENNA_REPAIR_MARGIN)
append_if_flag arg_list GRT_ALLOW_CONGESTION -allow_congestion
append_if_flag arg_list GRT_ANTENNA_REPAIR_JUMPER_ONLY -jumper_only
append_if_flag arg_list GRT_ANTENNA_REPAIR_DIODE_ONLY -diode_only

log_cmd functional_pre_grt_repair_antennas {*}$arg_list

source $::env(SCRIPTS_DIR)/openroad/common/set_rc.tcl
estimate_parasitics -global_routing

write_views
