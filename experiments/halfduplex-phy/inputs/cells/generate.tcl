units internal
snap internal
load nfet_03v3_w4_l0p28 -silent
box 0 0 0 0
gf180mcu::nfet_03v3_draw [dict merge [gf180mcu::nfet_03v3_defaults] {w 4 l 0.28 gate_to_polycont 0.6 gate_to_diffcont 0.4 contact_size 0.38 metal_surround 0.075}]
save nfet_03v3_w4_l0p28.mag
load pfet_03v3_w10_l0p28 -silent
box 0 0 0 0
gf180mcu::pfet_03v3_draw [dict merge [gf180mcu::pfet_03v3_defaults] {w 10 l 0.28 gate_to_polycont 0.6 gate_to_diffcont 0.4 contact_size 0.38 metal_surround 0.075}]
save pfet_03v3_w10_l0p28.mag
load nfet_03v3_w12_l0p28 -silent
box 0 0 0 0
gf180mcu::nfet_03v3_draw [dict merge [gf180mcu::nfet_03v3_defaults] {w 12 l 0.28 gate_to_polycont 0.6 gate_to_diffcont 0.4 contact_size 0.38 metal_surround 0.075}]
save nfet_03v3_w12_l0p28.mag
load pfet_03v3_w24_l0p28 -silent
box 0 0 0 0
gf180mcu::pfet_03v3_draw [dict merge [gf180mcu::pfet_03v3_defaults] {w 24 l 0.28 gate_to_polycont 0.6 gate_to_diffcont 0.4 contact_size 0.38 metal_surround 0.075}]
save pfet_03v3_w24_l0p28.mag
load nfet_03v3_w24_l1 -silent
box 0 0 0 0
gf180mcu::nfet_03v3_draw [dict merge [gf180mcu::nfet_03v3_defaults] {w 24 l 1}]
save nfet_03v3_w24_l1.mag
load pfet_03v3_w12_l1 -silent
box 0 0 0 0
gf180mcu::pfet_03v3_draw [dict merge [gf180mcu::pfet_03v3_defaults] {w 12 l 1}]
save pfet_03v3_w12_l1.mag
load ppolyf_u_1k_w1_l32 -silent
box 0 0 0 0
gf180mcu::ppolyf_u_1k_draw [dict merge [gf180mcu::ppolyf_u_1k_defaults] {w 1 l 32}]
save ppolyf_u_1k_w1_l32.mag
load ppolyf_u_1k_w1_l20 -silent
box 0 0 0 0
gf180mcu::ppolyf_u_1k_draw [dict merge [gf180mcu::ppolyf_u_1k_defaults] {w 1 l 20}]
save ppolyf_u_1k_w1_l20.mag
load ppolyf_u_1k_w1_l1 -silent
box 0 0 0 0
gf180mcu::ppolyf_u_1k_draw [dict merge [gf180mcu::ppolyf_u_1k_defaults] {w 1 l 1}]
save ppolyf_u_1k_w1_l1.mag
load ppolyf_u_1k_w1_l33 -silent
box 0 0 0 0
gf180mcu::ppolyf_u_1k_draw [dict merge [gf180mcu::ppolyf_u_1k_defaults] {w 1 l 33}]
save ppolyf_u_1k_w1_l33.mag

quit -noprompt
