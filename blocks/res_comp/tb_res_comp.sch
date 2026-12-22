v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -180 -0 -140 {lab=#net1}
N -90 -240 -0 -240 {lab=0}
N -90 -240 -90 10 {lab=0}
N -90 10 -90 200 {lab=0}
N -90 200 0 200 {lab=0}
N -0 160 -0 200 {lab=0}
N -0 200 0 240 {lab=0}
N 160 -140 160 -100 {lab=0}
N 160 -240 160 -200 {lab=AVSS}
C {res_comp.sym} 0 10 1 0 {name=x1}
C {isource.sym} 0 -210 0 0 {name=I0 value=1u}
C {gnd.sym} 0 240 0 0 {name=l1 lab=0}
C {gnd.sym} 160 -100 0 0 {name=l2 lab=0}
C {code_shown.sym} 230 -230 0 0 {name=s1 only_toplevel=false value=".lib "$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice" tt
.control
dc temp -20 120 5
let r_tot = abs(v(net1)) / 1e-6
let r_ref = r_tot[10]
let drift_pct = (r_tot - r_ref) / r_ref * 100
print r_ref
plot r_tot vs temp xlabel \\"Temp (C)\\" ylabel \\"R_tot (Ohm)\\"
plot drift_pct vs temp xlabel \\"Temp (C)\\" ylabel \\"Drift vs 30C (%)\\"
.endc"}
C {vsource.sym} 160 -170 0 0 {name=V1 value=0 savecurrent=false}
C {lab_pin.sym} 160 -240 0 0 {name=p1 sig_type=power lab=AVSS}
