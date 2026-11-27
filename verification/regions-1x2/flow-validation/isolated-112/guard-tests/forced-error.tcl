read_db /work/physical/runs/regions_112/42-openroad-repairdesignpostgrt/tt_um_dvirdc_gf180_diff8.odb
source /work/build/pregrt-antenna-guard-tests-112/wrapper.tcl
set block [ord::get_db_block]
set before [dict create]
foreach inst [$block getInsts] {dict set before [$inst getName] [functional_pre_grt_instance_snapshot $inst]}
set layout [functional_pre_grt_layout_snapshot $block]
rename repair_antennas saved_native_repair_antennas
proc repair_antennas {args} {
    global block before
    dict for {name old} $before {
        set expected [lindex $old 5]
        if {$expected == "PLACED"} {set expected FIRM}
        if {[[$block findInst $name] getPlacementStatus] ne $expected} {error "Freeze guard failed $name"}
    }
    foreach group [$block getGroups] {if {[$group getRegion] ne "NULL"} {error "Link not detached"}}
    error "FORCED_NATIVE_FAILURE"
}
set code [catch {functional_pre_grt_repair_antennas gf180mcu_fd_sc_mcu7t5v0__antenna -iterations 3 -ratio_margin 10} result]
if {$code != 1 || $result ne "FORCED_NATIVE_FAILURE"} {error "Did not preserve native failure: $code / $result"}
foreach inst [$block getInsts] {if {[functional_pre_grt_instance_snapshot $inst] ne [dict get $before [$inst getName]]} {error "Original not restored"}}
if {[functional_pre_grt_layout_snapshot $block] ne $layout} {error "Layout not restored"}
puts "GUARD_PASS forced native error propagated after exact restoration of [dict size $before] originals, seven links and all rows."
