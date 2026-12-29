v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
C {osc_core/osc_core.sym} 0 0 0 0 {name=x1}
C {devices/lab_pin.sym} 0 -100 0 0 {name=l1 sig_type=std_logic lab=avdd}
C {devices/gnd.sym} 0 100 0 0 {name=g90 lab=0}
C {devices/lab_pin.sym} -100 -50 0 0 {name=l2 sig_type=std_logic lab=ichg}
C {devices/lab_pin.sym} -100 -30 0 0 {name=l3 sig_type=std_logic lab=vref}
C {devices/lab_pin.sym} -100 -10 0 0 {name=l4 sig_type=std_logic lab=ibias}
C {devices/lab_pin.sym} -100 10 0 0 {name=l5 sig_type=std_logic lab=en}
C {devices/lab_pin.sym} -100 30 0 0 {name=l6 sig_type=std_logic lab=r1}
C {devices/lab_pin.sym} -100 50 0 0 {name=l7 sig_type=std_logic lab=r0}
C {devices/lab_pin.sym} 100 -20 0 1 {name=l8 sig_type=std_logic lab=q}
C {devices/lab_pin.sym} 100 20 0 1 {name=l9 sig_type=std_logic lab=qb}
C {devices/vsource.sym} -820 40 0 0 {name=VDD value="3.3" savecurrent=false}
C {devices/lab_pin.sym} -820 10 0 0 {name=l10 sig_type=std_logic lab=avdd}
C {devices/gnd.sym} -820 70 0 0 {name=g11 lab=0}
C {devices/vsource.sym} -720 40 0 0 {name=VREF value="1.2" savecurrent=false}
C {devices/lab_pin.sym} -720 10 0 0 {name=l12 sig_type=std_logic lab=vref}
C {devices/gnd.sym} -720 70 0 0 {name=g13 lab=0}
C {devices/vsource.sym} -620 40 0 0 {name=VR1 value="3.3" savecurrent=false}
C {devices/lab_pin.sym} -620 10 0 0 {name=l14 sig_type=std_logic lab=r1}
C {devices/gnd.sym} -620 70 0 0 {name=g15 lab=0}
C {devices/vsource.sym} -520 40 0 0 {name=VR0 value="3.3" savecurrent=false}
C {devices/lab_pin.sym} -520 10 0 0 {name=l16 sig_type=std_logic lab=r0}
C {devices/gnd.sym} -520 70 0 0 {name=g17 lab=0}
C {devices/vsource.sym} -560 -120 0 0 {name=VEN value="pwl(0 0 50n 0 51n 3.3)" savecurrent=false}
C {devices/lab_pin.sym} -560 -150 0 0 {name=l18 sig_type=std_logic lab=en}
C {devices/gnd.sym} -560 -90 0 0 {name=g19 lab=0}
C {devices/isource.sym} -420 40 0 0 {name=IB value="2u"}
C {devices/lab_pin.sym} -420 10 0 0 {name=l20 sig_type=std_logic lab=ibias}
C {devices/gnd.sym} -420 70 0 0 {name=g21 lab=0}
C {devices/isource.sym} -820 -120 0 0 {name=ICHG value="pwl(0 0 50n 0 51n 10u)"}
C {devices/lab_pin.sym} -820 -150 0 0 {name=l22 sig_type=std_logic lab=avdd}
C {devices/lab_pin.sym} -820 -90 0 0 {name=l23 sig_type=std_logic lab=ichg}
C {sky130_fd_pr/corner.sym} -820 170 0 0 {name=CORNER only_toplevel=true corner=tt}
C {devices/code_shown.sym} -660 170 0 0 {name=SIM only_toplevel=true value="
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice
.control
save v(q) v(qb) v(ichg) v(x1.ramp1) v(x1.ramp2) i(VDD)
alter VR1 dc = 3.3
alter VR0 dc = 3.3
tran 0.2n 1.8u
meas tran t3 trig v(q) val=1.65 rise=2 targ v(q) val=1.65 rise=5
meas tran th trig v(q) val=1.65 rise=3 targ v(q) val=1.65 fall=3
meas tran i_avg avg i(VDD) from=500n to=1500n
let f_range11 = 3/t3
let duty = th*f_range11
print f_range11 duty
plot v(x1.ramp1) v(x1.ramp2) v(q)
alter VR0 dc = 0
tran 0.4n 3.6u
meas tran t3 trig v(q) val=1.65 rise=2 targ v(q) val=1.65 rise=5
let f_range10 = 3/t3
print f_range10
alter VR1 dc = 0
alter VR0 dc = 3.3
tran 0.8n 7.2u
meas tran t3 trig v(q) val=1.65 rise=2 targ v(q) val=1.65 rise=5
let f_range01 = 3/t3
print f_range01
alter VR0 dc = 0
tran 1.6n 14.4u
meas tran t3 trig v(q) val=1.65 rise=2 targ v(q) val=1.65 rise=5
let f_range00 = 3/t3
print f_range00
.endc
"}
T {Test 3: oscillator core with an ideal 10 uA charging current (stands in for trim code 42)} -840 -250 0 0 0.4 0.4 {}
T {Expect: 4.0, 2.0, 1.0 and 0.50 MHz, duty 0.50} -840 -215 0 0 0.3 0.3 {}
