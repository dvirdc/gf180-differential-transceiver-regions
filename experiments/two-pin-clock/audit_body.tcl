# Exact post-route corner is already loaded by pinned LibreLane corner.tcl.
set sta_report_default_digits 6
puts "AUDIT_CORNER $corner_name"
if {[llength [all_clocks]] != 1 || [get_full_name [all_clocks]] ne "clk"} {
    error "Expected the sole contracted primary clock clk"
}
set clock [lindex [all_clocks] 0]
if {![get_property $clock is_propagated]} { error "Primary clock is not propagated" }
puts "AUDIT_CLOCK clk PROPAGATED 1"
set reg_pins [all_registers -clock clk -clock_pins]
if {[llength $reg_pins] != $audit_expected_ffs} { error "Clocked FF inventory differs from contract" }
puts "AUDIT_CLK_REGISTER_PINS [llength $reg_pins]"
set fout [open "$audit_dir/clocked-register-pins.rpt" w]
foreach pin $reg_pins { puts $fout [get_full_name $pin] }
close $fout
report_checks -path_delay min_max -group_path_count 1 > "$audit_dir/timing-initialization.rpt"
foreach item $audit_gates {
    lassign $item report_id instance
    set cp [get_pins "$instance/CLK"]
    set qp [get_pins "$instance/Q"]
    set ep [get_pins "$instance/E"]
    if {[llength $cp] != 1 || [llength $qp] != 1 || [llength $ep] != 1} { error "Incomplete ICG pins: $instance" }
    puts "AUDIT_GATE $report_id $instance"
    report_path -all -max -format full_clock_expanded $cp rise > "$audit_dir/$report_id-clk-rise.rpt"
    report_path -all -min -format full_clock_expanded $cp fall > "$audit_dir/$report_id-clk-fall.rpt"
    report_path -all -max -format full_clock_expanded $qp rise > "$audit_dir/$report_id-q-rise.rpt"
    report_path -all -min -format full_clock_expanded $qp fall > "$audit_dir/$report_id-q-fall.rpt"
    report_checks -to $ep -path_delay max -group_path_count 4 -endpoint_path_count 4 -format full_clock_expanded > "$audit_dir/$report_id-enable-setup.rpt"
    report_checks -to $ep -path_delay min -group_path_count 4 -endpoint_path_count 4 -format full_clock_expanded > "$audit_dir/$report_id-enable-hold.rpt"
    report_pulse_width_checks -verbose $cp > "$audit_dir/$report_id-pulse-width.rpt"
}
puts "AUDIT_ICG_COUNT [llength $audit_gates]"
foreach item $audit_reset_checks {
    lassign $item report_id instance pin
    set endpoint [get_pins "$instance/$pin"]
    if {[llength $endpoint] != 1} { error "Missing native reset pin: $instance/$pin" }
    report_checks -to $endpoint -path_delay max -group_path_count 4 -endpoint_path_count 4 -format full_clock_expanded > "$audit_dir/$report_id-recovery.rpt"
    report_checks -to $endpoint -path_delay min -group_path_count 4 -endpoint_path_count 4 -format full_clock_expanded > "$audit_dir/$report_id-removal.rpt"
}
puts "AUDIT_RESET_PIN_COUNT [llength $audit_reset_checks]"
report_pulse_width_checks -verbose > "$audit_dir/all-pulse-widths.rpt"
report_check_types -clock_gating_setup -clock_gating_hold -min_pulse_width -min_period -verbose > "$audit_dir/check-types.rpt"
report_check_types -clock_gating_setup -clock_gating_hold -min_pulse_width -min_period -violators > "$audit_dir/violations.rpt"
check_setup -verbose -unconstrained_endpoints -multiple_clock -no_clock -no_input_delay -loops -generated_clocks > "$audit_dir/coverage.rpt"
report_parasitic_annotation -report_unannotated > "$audit_dir/parasitics.rpt"
puts "AUDIT_DONE $corner_name"
