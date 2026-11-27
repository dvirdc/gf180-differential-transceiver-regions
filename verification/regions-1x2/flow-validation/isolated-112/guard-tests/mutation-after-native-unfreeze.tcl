read_db /work/physical/runs/regions_112/42-openroad-repairdesignpostgrt/tt_um_dvirdc_gf180_diff8.odb
source /work/build/pregrt-antenna-guard-tests-112/wrapper.tcl
set block [ord::get_db_block]
set before [dict create]
foreach inst [$block getInsts] {dict set before [$inst getName] [functional_pre_grt_instance_snapshot $inst]}
set layout [functional_pre_grt_layout_snapshot $block]
rename repair_antennas saved_native_repair_antennas
proc repair_antennas {args} {
    global block changed
    foreach inst [$block getInsts] {
        if {[[$inst getMaster] isBlock]} {continue}
        set changed [$inst getName]
        lassign [$inst getLocation] x y
        $inst setPlacementStatus PLACED
        $inst setLocation [expr {$x+560}] $y
        return "native-success-stub"
    }
}
set code [catch {functional_pre_grt_repair_antennas gf180mcu_fd_sc_mcu7t5v0__antenna -iterations 3 -ratio_margin 10} result]
if {$code != 1 || $result ne "Native pre-GRT repair changed original instance $changed"} {error "Mutation guard failed: $code / $result"}
if {[functional_pre_grt_layout_snapshot $block] ne $layout} {error "Layout not restored"}
dict for {name old} $before {if {[[$block findInst $name] getPlacementStatus] ne [lindex $old 5]} {error "Status not restored"}}
puts "GUARD_PASS native original-location mutation rejected; statuses and links restored."
