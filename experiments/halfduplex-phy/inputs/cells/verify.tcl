units internal
snap internal
load nfet_03v3_w4_l0p28 -silent
box -108.0 0.0 -108.0 0.0
label D center ndiffc
port make 1
box 108.0 0.0 108.0 0.0
label S center ndiffc
port make 2
box 0.0 520.0 0.0 520.0
label G center polycontact
port make 3
box -276.0 0.0 -276.0 0.0
label B center psubdiffcont
port make 4
save nfet_03v3_w4_l0p28.mag
select top cell
drc check
drc catchup
puts "CELL_DRC nfet_03v3_w4_l0p28 [drc list count total]"
puts "CELL_WHY nfet_03v3_w4_l0p28 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write nfet_03v3_w4_l0p28.gds
load pfet_03v3_w10_l0p28 -silent
box -108.0 0.0 -108.0 0.0
label D center pdiffc
port make 1
box 108.0 0.0 108.0 0.0
label S center pdiffc
port make 2
box 0.0 1120.0 0.0 1120.0
label G center polycontact
port make 3
box -276.0 0.0 -276.0 0.0
label B center nsubdiffcont
port make 4
save pfet_03v3_w10_l0p28.mag
select top cell
drc check
drc catchup
puts "CELL_DRC pfet_03v3_w10_l0p28 [drc list count total]"
puts "CELL_WHY pfet_03v3_w10_l0p28 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write pfet_03v3_w10_l0p28.gds
load nfet_03v3_w12_l0p28 -silent
box -108.0 0.0 -108.0 0.0
label D center ndiffc
port make 1
box 108.0 0.0 108.0 0.0
label S center ndiffc
port make 2
box 0.0 1320.0 0.0 1320.0
label G center polycontact
port make 3
box -276.0 0.0 -276.0 0.0
label B center psubdiffcont
port make 4
save nfet_03v3_w12_l0p28.mag
select top cell
drc check
drc catchup
puts "CELL_DRC nfet_03v3_w12_l0p28 [drc list count total]"
puts "CELL_WHY nfet_03v3_w12_l0p28 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write nfet_03v3_w12_l0p28.gds
load pfet_03v3_w24_l0p28 -silent
box -108.0 0.0 -108.0 0.0
label D center pdiffc
port make 1
box 108.0 0.0 108.0 0.0
label S center pdiffc
port make 2
box 0.0 2520.0 0.0 2520.0
label G center polycontact
port make 3
box -276.0 0.0 -276.0 0.0
label B center nsubdiffcont
port make 4
save pfet_03v3_w24_l0p28.mag
select top cell
drc check
drc catchup
puts "CELL_DRC pfet_03v3_w24_l0p28 [drc list count total]"
puts "CELL_WHY pfet_03v3_w24_l0p28 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write pfet_03v3_w24_l0p28.gds
load nfet_03v3_w24_l1 -silent
box -152.0 0.0 -152.0 0.0
label D center ndiffc
port make 1
box 152.0 0.0 152.0 0.0
label S center ndiffc
port make 2
box 0.0 2456.0 0.0 2456.0
label G center polycontact
port make 3
box -290.0 0.0 -290.0 0.0
label B center psubdiffcont
port make 4
save nfet_03v3_w24_l1.mag
select top cell
drc check
drc catchup
puts "CELL_DRC nfet_03v3_w24_l1 [drc list count total]"
puts "CELL_WHY nfet_03v3_w24_l1 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write nfet_03v3_w24_l1.gds
load pfet_03v3_w12_l1 -silent
box -152.0 0.0 -152.0 0.0
label D center pdiffc
port make 1
box 152.0 0.0 152.0 0.0
label S center pdiffc
port make 2
box 0.0 1256.0 0.0 1256.0
label G center polycontact
port make 3
box -290.0 0.0 -290.0 0.0
label B center nsubdiffcont
port make 4
save pfet_03v3_w12_l1.mag
select top cell
drc check
drc catchup
puts "CELL_DRC pfet_03v3_w12_l1 [drc list count total]"
puts "CELL_WHY pfet_03v3_w12_l1 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write pfet_03v3_w12_l1.gds
load ppolyf_u_1k_w1_l32 -silent
box 0.0 3286.0 0.0 3286.0
label P center polycontact
port make 1
box 0.0 -3286.0 0.0 -3286.0
label N center polycontact
port make 2
box -276.0 0.0 -276.0 0.0
label B center psubdiffcont
port make 4
save ppolyf_u_1k_w1_l32.mag
select top cell
drc check
drc catchup
puts "CELL_DRC ppolyf_u_1k_w1_l32 [drc list count total]"
puts "CELL_WHY ppolyf_u_1k_w1_l32 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write ppolyf_u_1k_w1_l32.gds
load ppolyf_u_1k_w1_l20 -silent
box 0.0 2086.0 0.0 2086.0
label P center polycontact
port make 1
box 0.0 -2086.0 0.0 -2086.0
label N center polycontact
port make 2
box -276.0 0.0 -276.0 0.0
label B center psubdiffcont
port make 4
save ppolyf_u_1k_w1_l20.mag
select top cell
drc check
drc catchup
puts "CELL_DRC ppolyf_u_1k_w1_l20 [drc list count total]"
puts "CELL_WHY ppolyf_u_1k_w1_l20 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write ppolyf_u_1k_w1_l20.gds
load ppolyf_u_1k_w1_l1 -silent
box 0.0 186.0 0.0 186.0
label P center polycontact
port make 1
box 0.0 -186.0 0.0 -186.0
label N center polycontact
port make 2
box -276.0 0.0 -276.0 0.0
label B center psubdiffcont
port make 4
property MASKHINTS_SBLK {-180 -120 180 120}
save ppolyf_u_1k_w1_l1.mag
select top cell
drc check
drc catchup
puts "CELL_DRC ppolyf_u_1k_w1_l1 [drc list count total]"
puts "CELL_WHY ppolyf_u_1k_w1_l1 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write ppolyf_u_1k_w1_l1.gds
load ppolyf_u_1k_w1_l33 -silent
box 0.0 3386.0 0.0 3386.0
label P center polycontact
port make 1
box 0.0 -3386.0 0.0 -3386.0
label N center polycontact
port make 2
box -276.0 0.0 -276.0 0.0
label B center psubdiffcont
port make 4
save ppolyf_u_1k_w1_l33.mag
select top cell
drc check
drc catchup
puts "CELL_DRC ppolyf_u_1k_w1_l33 [drc list count total]"
puts "CELL_WHY ppolyf_u_1k_w1_l33 [drc listall why]"
extract all
ext2spice lvs
ext2spice
gds write ppolyf_u_1k_w1_l33.gds

quit -noprompt
