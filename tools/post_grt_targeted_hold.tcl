# Opt-in native endpoint hold repair; global policy and final guards remain unchanged.
# API max_buffer_percent .5 is an internal fraction (public 50 percent).
# Native hold_buffer_count is per-call and is never presented as an aggregate.
proc targeted_phy_tx_enabled {} {
    if {![info exists ::env(REGIONS_POST_GRT_TARGETED_HOLD_PHY_TX)]} {return 0}
    hp_require [expr {$::env(REGIONS_POST_GRT_TARGETED_HOLD_PHY_TX) in {0 1}}] "PHY TX native selector differs"
    return $::env(REGIONS_POST_GRT_TARGETED_HOLD_PHY_TX)
}
proc targeted_error_counter_enabled {} {
    if {![info exists ::env(REGIONS_POST_GRT_TARGETED_HOLD_ERROR0)]} {return 0}
    hp_require [expr {$::env(REGIONS_POST_GRT_TARGETED_HOLD_ERROR0) in {0 1}}] "error counter native selector differs"
    hp_require [expr {!$::env(REGIONS_POST_GRT_TARGETED_HOLD_ERROR0) || [targeted_phy_tx_enabled]}] "error counter requires PHY TX"
    return $::env(REGIONS_POST_GRT_TARGETED_HOLD_ERROR0)
}
proc targeted_validate_targets {initial} {
    hp_require [expr {[info exists ::env(REGIONS_POST_GRT_TARGETED_HOLD_27)] && $::env(REGIONS_POST_GRT_TARGETED_HOLD_27) eq "1"}] "target native opt-in missing"
    set expected_count [expr {27 + [targeted_phy_tx_enabled] + [targeted_error_counter_enabled]}]
    hp_require [expr {[llength $::targeted_targets] == $expected_count}] "target table size differs"
    foreach command {rsz::repair_hold_pin rsz::hold_buffer_count est::check_parasitics} {
        hp_require [expr {[llength [info commands $command]] == 1}] "target API absent: $command"
    }
    set block [ord::get_db_block]
    set seen [dict create]
    if {$initial} {
        set f [open "$::targeted_dir/target-native-bindings.tsv" {WRONLY CREAT EXCL}]
        puts $f "index\tstate\tcell\tmaster\tgroup\tQ_net\tD_net\tD_pin"
    }
    set expected_index 0
    foreach target $::targeted_targets {
        dict with target {}
        incr expected_index
        hp_require [expr {$index == $expected_index}] "target index/order differs"
        if {$index == 29} {
            hp_require [expr {[targeted_error_counter_enabled] && $state eq {core.error_bits[0]} && $master eq "gf180mcu_fd_sc_mcu7t5v0__dffrnq_1" && $native_group eq "functional_counters"}] "error counter exact target differs"
        } elseif {$index == 28} {
            hp_require [expr {[targeted_phy_tx_enabled] && $state eq "core.phy_tx" && $master eq "gf180mcu_fd_sc_mcu7t5v0__dffsnq_1" && $native_group eq "functional_tx"}] "PHY TX exact target differs"
        } else {
            hp_require [expr {$state ne "core.phy_tx" && $master eq "gf180mcu_fd_sc_mcu7t5v0__dffrnq_1"}] "original target master/state differs"
        }
        hp_require [expr {![dict exists $seen $native_cell]}] "duplicate target cell"
        dict set seen $native_cell 1
        set inst [$block findInst $native_cell]
        hp_require [expr {$inst ne "NULL"}] "target instance missing"
        hp_require [expr {[[$inst getMaster] getName] eq $master}] "target master differs"
        if {$index == 28} {
            foreach pin {D CLK SETN} {
                set term [$inst findITerm $pin]
                hp_require [expr {$term ne "NULL" && [[$term getMTerm] getIoType] eq "INPUT" && [$term getNet] ne "NULL"}] "PHY TX native input pin differs"
            }
        }
        set group [$inst getGroup]
        hp_require [expr {$group ne "NULL" && [$group getName] eq $native_group}] "target ownership differs"
        set q [$inst findITerm Q]; set d [$inst findITerm D]
        hp_require [expr {$q ne "NULL" && $d ne "NULL"}] "target terms absent"
        hp_require [expr {[[$q getMTerm] getIoType] eq "OUTPUT" && [[$d getMTerm] getIoType] eq "INPUT"}] "target directions differ"
        set qnet [$q getNet];set dnet [$d getNet]
        hp_require [expr {$qnet ne "NULL" && $dnet ne "NULL" && [$qnet getName] eq $native_q_net}] "target state Q net differs"
        set drivers {}
        foreach term [$qnet getITerms] {
            if {[[$term getMTerm] getIoType] in {OUTPUT INOUT}} {lappend drivers "[[$term getInst] getName]/[[$term getMTerm] getName]"}
        }
        hp_require [expr {$drivers eq [list $q_pin]}] "target state driver differs"
        set pins [get_pins $d_pin]
        hp_require [expr {[llength $pins] == 1 && [get_property [lindex $pins 0] full_name] eq $d_pin}] "target STA D pin nonunique"
        if {$initial} {
            hp_require [expr {[$dnet getName] eq $native_input_d_net}] "target original D net differs"
            puts $f "$index\t$state\t$native_cell\t$master\t$native_group\t[$qnet getName]\t[$dnet getName]\t$d_pin"
        }
    }
    if {$initial} {close $f;set ::targeted_validated 1}
}
proc targeted_inventory_delta {before after {reject_resize 1}} {
    dict for {name record} $before {
        hp_require [dict exists $after $name] "target call removed preexisting cell $name"
        if {$reject_resize} {hp_require [expr {[lindex $record 2] eq [lindex [dict get $after $name] 2]}] "target call changed master $name"}
    }
    set added {}
    dict for {name record} $after {
        if {![dict exists $before $name]} {
            hp_require [expr {[lindex $record 2] eq "gf180mcu_fd_sc_mcu7t5v0__buf_1"}] "target call added non-buf1 $name"
            lappend added $name
        }
    }
    return [lsort $added]
}
proc targeted_repair_capture_states {} {
    hp_require [expr {[info exists ::targeted_validated] && $::targeted_validated && ![info exists ::targeted_applied]}] "target order/repetition differs"
    hp_require [expr {[info exists ::hp_applied] && $::hp_applied}] "target missing selected buffer policy"
    hp_require [expr {$::env(GRT_RESIZER_HOLD_SLACK_MARGIN) == 0.12}] "ordinary global margin differs"
    set ::targeted_applied 1
    targeted_validate_targets 0
    hp_inventory target-begin
    set all_before [hp_instances]
    set global_added [targeted_inventory_delta $::hp_before_hold $all_before 0]
    est::check_parasitics
    set f [open "$::targeted_dir/target-calls.tsv" {WRONLY CREAT EXCL}]
    puts $f "index\tstate\tD_pin\tsta_pin_token\tunit_sta\tsetup_sta\thold_sta\tbefore_count\tafter_count\tadded_count\tnative_hold_buffer_count\tadded_names"
    foreach target $::targeted_targets {
        dict with target {}
        set hold_margin_ns [expr {$index == 28 ? "0.85" : "0.65"}]
        set before [hp_instances]
        set pins [get_pins $d_pin]
        hp_require [expr {[llength $pins] == 1}] "target call pin nonunique"
        set staD [lindex $pins 0]
        hp_require [expr {[get_property $staD full_name] eq $d_pin}] "target call pin identity differs"
        puts "TARGETED_HOLD_CALL index=$index state=$state pin=$d_pin setup_margin_ns=0.025 hold_margin_ns=$hold_margin_ns allow_setup_violations=false max_buffer_percent=0.5 max_passes=10000"
        set unit_sta [sta::time_ui_sta 1.0]
        set setup_sta [sta::time_ui_sta .025]
        set hold_sta [sta::time_ui_sta $hold_margin_ns]
        puts "TARGETED_HOLD_BIND index=$index pin=$d_pin sta_pin=$staD unit_sta=$unit_sta setup_sta=$setup_sta hold_sta=$hold_sta"
        log_cmd rsz::repair_hold_pin $staD $setup_sta $hold_sta false .5 10000
        set after [hp_instances]
        set added [targeted_inventory_delta $before $after]
        set native_count [rsz::hold_buffer_count]
        puts $f "$index\t$state\t$d_pin\t$staD\t$unit_sta\t$setup_sta\t$hold_sta\t[dict size $before]\t[dict size $after]\t[llength $added]\t$native_count\t[join $added ,]"
        flush $f
        puts "TARGETED_HOLD_RESULT index=$index added=[llength $added] native_counter=$native_count inventory_before=[dict size $before] inventory_after=[dict size $after]"
    }
    close $f
    set all_after [hp_instances]
    set aggregate [targeted_inventory_delta $all_before $all_after]
    puts "TARGETED_HOLD_COMPLETE calls=[llength $::targeted_targets] targeted_added=[llength $aggregate] global_added=[llength $global_added] total_added=[expr {[dict size $all_after]-[dict size $::hp_before_hold]}]"
}
