v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Divider test with a fast 200 MHz clock, so it finishes quickly. Expect ratio = 256} -420 -240 0 0 0.4 0.4 {}
C {div256/div256.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} -80 -20 0 0 {name=l1 sig_type=std_logic lab=CLK}
C {lab_pin.sym} -80 20 0 0 {name=l2 sig_type=std_logic lab=RESET_B}
C {lab_pin.sym} 80 0 0 1 {name=l3 sig_type=std_logic lab=OUT}
C {lab_pin.sym} 0 -60 0 0 {name=l4 sig_type=std_logic lab=DVDD}
C {gnd.sym} 0 60 0 0 {name=g1 lab=0}
C {vsource.sym} -400 -100 0 0 {name=VDDD value=1.8 savecurrent=false}
C {lab_pin.sym} -400 -130 0 0 {name=l5 sig_type=std_logic lab=DVDD}
C {gnd.sym} -400 -70 0 0 {name=g2 lab=0}
C {vsource.sym} -400 60 0 0 {name=VCLK value="pulse(0 1.8 10n 0.1n 0.1n 2.4n 5n)" savecurrent=false}
C {lab_pin.sym} -400 30 0 0 {name=l6 sig_type=std_logic lab=CLK}
C {gnd.sym} -400 90 0 0 {name=g3 lab=0}
C {vsource.sym} -400 220 0 0 {name=VRST value="pwl(0 0 6n 0 6.1n 1.8)" savecurrent=false}
C {lab_pin.sym} -400 190 0 0 {name=l7 sig_type=std_logic lab=RESET_B}
C {gnd.sym} -400 250 0 0 {name=g4 lab=0}
C {sky130_fd_pr/corner.sym} 180 -120 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code_shown.sym} -200 140 0 0 {name=SIM only_toplevel=true value="
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
.control
save v(clk) v(out)
tran 0.1n 2u
meas tran tout trig v(out) val=0.9 rise=1 targ v(out) val=0.9 rise=2
let ratio = tout/5n
print ratio
plot v(out)
.endc
"}
