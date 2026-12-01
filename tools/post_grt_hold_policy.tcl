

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

# Scoped buf_1 hold selection. Native placement/routing remain unchanged.
proc hp_require {ok message} {if {!$ok} {error "POST_GRT_HOLD_POLICY: $message"}}
proc hp_rect {r} {return [list [$r xMin] [$r yMin] [$r xMax] [$r yMax]]}
proc hp_same {a b label} {hp_require [expr {$a eq $b}] "$label changed"}
proc hp_instance {inst} {
    set group [$inst getGroup]; set group_value {}
    if {$group ne "NULL"} {set group_value [list [$group getName] [$group cget -this]]}
    set master [$inst getMaster]; set pg {}
    foreach t [$inst getITerms] {
        set m [$t getMTerm]
        if {[$m getSigType] ni {POWER GROUND}} {continue}
        set n [$t getNet]; set net {}
        if {$n ne "NULL"} {set net [list [$n getName] [$n cget -this]]}
        lappend pg [list [$m getName] $net]
    }
    return [list [$inst cget -this] [$master cget -this] [$master getName] [$inst getOrigin] [$inst getLocation] [$inst getOrient] [$inst getPlacementStatus] [$inst getSourceType] [$inst isFixed] $group_value [hp_rect [$inst getBBox]] [lsort $pg]]
}
proc hp_instances {} {
    set result [dict create]
    foreach inst [[ord::get_db_block] getInsts] {dict set result [$inst getName] [hp_instance $inst]}
    return $result
}
proc hp_layout {} {
    set block [ord::get_db_block]; set rows {}; set groups {}; set ports {}; set blockages {}
    foreach row [$block getRows] {
        set site [$row getSite]
        lappend rows [list [$row getName] [$row cget -this] [$row getOrigin] [$row getOrient] [$row getDirection] [$row getSpacing] [$row getSiteCount] [$site getName] [$site getWidth] [$site getHeight] [hp_rect [$row getBBox]]]
    }
    foreach group [$block getGroups] {
        set region [$group getRegion]
        hp_require [expr {$region ne "NULL"}] "group has no region"
        set bounds {}
        foreach b [$region getBoundaries] {lappend bounds [hp_rect $b]}
        lappend groups [list [$group getName] [$group cget -this] [$group getType] [$region cget -this] [$region getName] [$region getRegionType] [lsort $bounds]]
    }
    foreach p [$block getBTerms] {
        set pins {}
        foreach pin [$p getBPins] {
            set boxes {}
            foreach box [$pin getBoxes] {lappend boxes [list [[$box getTechLayer] getName] [hp_rect $box]]}
            lappend pins [list [$pin getPlacementStatus] [lsort $boxes]]
        }
        set n [$p getNet];set net {}
        if {$n ne "NULL"} {set net [list [$n getName] [$n cget -this]]}
        lappend ports [list [$p getName] [$p cget -this] [$p getIoType] [$p getSigType] $net [lsort $pins]]
    }
    foreach b [$block getBlockages] {lappend blockages [list [$b cget -this] [hp_rect [$b getBBox]]]}
    return [list [hp_rect [$block getDieArea]] [hp_rect [$block getCoreArea]] [lsort $rows] [lsort $groups] [lsort $ports] [lsort $blockages]]
}
proc hp_topology {} {
    set result {}
    foreach net [[ord::get_db_block] getNets] {
        set terms {}; set ports {}
        foreach t [$net getITerms] {lappend terms [list [$t cget -this] [[$t getInst] getName] [[$t getMTerm] getName]]}
        foreach p [$net getBTerms] {lappend ports [list [$p cget -this] [$p getName]]}
        lappend result [list [$net cget -this] [$net getName] [$net getSigType] [$net isSpecial] [lsort $terms] [lsort $ports]]
    }
    return [lsort $result]
}

proc hp_quote {value} {
    return "\"[string map [list "\\" "\\\\" "\"" "\\\"" "\n" "\\n" "\r" "\\r" "\t" "\\t"] $value]\""
}
proc hp_inventory {phase} {
    set items {}
    foreach name [lsort [dict keys [hp_instances]]] {
        set inst [[ord::get_db_block] findInst $name]
        lappend items "\[[hp_quote $name],[hp_quote [[$inst getMaster] getName]]\]"
    }
    set f [open "$::hp_dir/$phase.json" {WRONLY CREAT EXCL}]
    puts $f [format {{"schema_version":1,"phase":"%s","instances":[%s]}} $phase [join $items ,]]
    close $f
}
proc hp_check_originals {} {
    set current [hp_instances]
    dict for {name old} $::hp_originals {
        hp_require [dict exists $current $name] "original removed $name"
        set now [dict get $current $name]
        if {[lindex $old 8]} {hp_same $old $now "fixed original $name"} else {
            foreach k {0 6 7 8 9 11} {hp_same [lindex $old $k] [lindex $now $k] "original $name/$k"}
            set a [lindex $old 2];set b [lindex $now 2]
            if {$a ne $b} {
                hp_require [expr {[info exists ::functional_repair_family($a)] && [info exists ::functional_repair_family($b)] && $::functional_repair_family($a) eq $::functional_repair_family($b)}] "unverified resize $name $a -> $b"
            }
        }
    }
    hp_same $::hp_layout [hp_layout] "layout"
    hp_same $::hp_logic [functional_repair_logic [ord::get_db_block] [dict keys $::hp_originals]] "original sink/port logical origins"
    hp_same $::hp_multi [functional_repair_multidrivers [ord::get_db_block]] "driver multiplicity"
}
proc hp_begin {} {
    source $::hp_catalogue
    set ::hp_originals [hp_instances]
    set ::hp_layout [hp_layout]
    set ::hp_logic [functional_repair_logic [ord::get_db_block] [dict keys $::hp_originals]]
    set ::hp_multi [functional_repair_multidrivers [ord::get_db_block]]
    dict for {net sources} $::hp_multi {
        foreach source $sources {hp_require [expr {[lindex $source end] eq "INOUT"}] "preexisting digital multidriver $net"}
    }
}
proc hp_select {} {
    hp_require [expr {![info exists ::hp_applied] && !$::env(GRT_RESIZER_FIX_HOLD_FIRST)}] "invalid policy order/repetition"
    # Setup may perform only catalogue-equivalent native resizing.
    hp_check_originals
    hp_inventory before-hold
    set ::hp_before_hold [hp_instances]
    set positives [lsort [array names ::functional_repair_buffer_input]]
    set allowed gf180mcu_fd_sc_mcu7t5v0__buf_1
    hp_require [expr {[llength $positives]==28 && $allowed in $positives}] "positive catalogue differs"
    set excluded {}
    foreach master $positives {if {$master ne $allowed} {lappend excluded $master}}
    hp_require [expr {[llength $excluded]==27}] "exclusion count differs"
    puts "POST_GRT_HOLD_POLICY_BEFORE"
    report_dont_use
    report_buffers
    set_dont_use $excluded
    puts "POST_GRT_HOLD_POLICY_AFTER allowed=gf180mcu_fd_sc_mcu7t5v0__buf_1"
    report_dont_use
    report_buffers
    set ::hp_applied 1
}
proc hp_after_hold {} {
    hp_require [expr {[info exists ::hp_applied] && $::hp_applied}] "policy absent"
    hp_inventory after-hold
    set ::hp_hold_added {}
    foreach inst [[ord::get_db_block] getInsts] {
        set name [$inst getName]
        if {![dict exists $::hp_before_hold $name]} {
            hp_require [expr {[[$inst getMaster] getName] eq "gf180mcu_fd_sc_mcu7t5v0__buf_1"}] "non-buf1 native hold addition $name"
            lappend ::hp_hold_added $name
        }
    }
    source $::env(SCRIPTS_DIR)/openroad/common/set_power_nets.tcl
    set_global_connections
    hp_check_originals
    foreach inst [[ord::get_db_block] getInsts] {
        set name [$inst getName]
        if {[dict exists $::hp_originals $name]} {continue}
        set master [[$inst getMaster] getName]
        hp_require [info exists ::functional_repair_buffer_input($master)] "nonpositive native addition $name"
        set input [$inst findITerm $::functional_repair_buffer_input($master)]
        set origin [functional_repair_origin [$input getNet]]
        hp_require [expr {[lindex $origin 0] in {cell port constant supply}}] "undriven/disconnected/multidriver added buffer $name"
        foreach term [$inst getITerms] {
            set mt [$term getMTerm];set net [$term getNet];set pin [$mt getName]
            hp_require [expr {$net ne "NULL"}] "disconnected added pin $name/$pin"
            if {[$mt getSigType] in {POWER GROUND}} {
                set expected {}
                if {$pin in {VDD VNW}} {set expected VDPWR}
                if {$pin in {VSS VPW}} {set expected VGND}
                hp_require [expr {$expected ne "" && [$net getName] eq $expected && [$net getSigType] eq [$mt getSigType]}] "incorrect added PG $name/$pin"
            }
        }
    }
}
proc hp_checkpoint {} {
    hp_check_originals
    set ::hp_assigned_topology [hp_topology]
    set ::hp_assigned_instances [hp_instances]
    foreach ext {odb def} {hp_require [expr {![file exists "$::hp_dir/assigned.$ext"]}] "checkpoint exists"}
    write_db "$::hp_dir/assigned.odb"
    write_def "$::hp_dir/assigned.def"
}
proc hp_preservation {} {
    hp_check_originals
    hp_same $::hp_assigned_topology [hp_topology] "native repaired topology"
    set now [hp_instances]
    hp_same [lsort [dict keys $now]] [lsort [dict keys $::hp_assigned_instances]] "assigned inventory"
    dict for {name old} $::hp_assigned_instances {
        set current [dict get $now $name]
        if {[lindex $old 8]} {hp_same $old $current "assigned fixed $name"} else {
            foreach k {0 1 2 6 7 8 9 11} {hp_same [lindex $old $k] [lindex $current $k] "assigned invariant $name/$k"}
        }
    }
}
proc hp_after_dpl {} {
    hp_preservation
    set ::hp_placed [hp_instances]
    puts "POST_GRT_HOLD_POLICY_PRE_FINAL_GRT"
    report_dont_use
    report_buffers
    puts "POST_GRT_HOLD_POLICY_NATIVE_PLACEMENT_COMPLETED"
}
proc hp_finish {} {
    hp_preservation
    hp_same $::hp_placed [hp_instances] "GRT placed instances"
    puts "POST_GRT_HOLD_POLICY_NATIVE_GRT_COMPLETED"
}
