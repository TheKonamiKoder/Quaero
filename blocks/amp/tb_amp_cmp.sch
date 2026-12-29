v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
C {amp/amp.sym} 0 0 0 0 {name=x1}
C {devices/lab_pin.sym} -20 -80 0 0 {name=l1 sig_type=std_logic lab=avdd}
C {devices/gnd.sym} -20 80 0 0 {name=g90 lab=0}
C {devices/lab_pin.sym} 20 80 0 1 {name=l2 sig_type=std_logic lab=ibias}
C {devices/lab_pin.sym} -80 -20 0 0 {name=l3 sig_type=std_logic lab=vref}
C {devices/lab_pin.sym} -80 20 0 0 {name=l4 sig_type=std_logic lab=ramp}
C {devices/noconn.sym} 20 -80 3 0 {name=nc1}
N 80 0 160 0 {}
C {devices/lab_wire.sym} 130 0 0 0 {name=l5 sig_type=std_logic lab=out}
C {sky130_stdcells/nand3_1.sym} 220 40 0 0 {name=x2 VGND=0 VNB=0 VPB=avdd VPWR=avdd prefix=sky130_fd_sc_hvl__ }
C {devices/lab_pin.sym} 160 40 0 0 {name=l6 sig_type=std_logic lab=avdd}
C {devices/lab_pin.sym} 160 80 0 0 {name=l7 sig_type=std_logic lab=avdd}
C {devices/lab_pin.sym} 280 40 0 1 {name=l8 sig_type=std_logic lab=trip}
C {devices/vsource.sym} -460 40 0 0 {name=VDD value="3.3" savecurrent=false}
C {devices/lab_pin.sym} -460 10 0 0 {name=l9 sig_type=std_logic lab=avdd}
C {devices/gnd.sym} -460 70 0 0 {name=g10 lab=0}
C {devices/vsource.sym} -380 40 0 0 {name=VREF value="1.2" savecurrent=false}
C {devices/lab_pin.sym} -380 10 0 0 {name=l11 sig_type=std_logic lab=vref}
C {devices/gnd.sym} -380 70 0 0 {name=g12 lab=0}
C {devices/isource.sym} -300 40 0 0 {name=IB value="1u"}
C {devices/lab_pin.sym} -300 10 0 0 {name=l13 sig_type=std_logic lab=ibias}
C {devices/gnd.sym} -300 70 0 0 {name=g14 lab=0}
C {devices/vsource.sym} -460 -80 0 0 {name=VRAMP value="pwl(0 0 100n 0 250n 1.44 252n 0 400n 0)" savecurrent=false}
C {devices/lab_pin.sym} -460 -110 0 0 {name=l15 sig_type=std_logic lab=ramp}
C {devices/gnd.sym} -460 -50 0 0 {name=g16 lab=0}
C {sky130_fd_pr/corner.sym} -460 160 0 0 {name=CORNER only_toplevel=true corner=tt}
C {devices/code_shown.sym} -300 160 0 0 {name=SIM only_toplevel=true value="
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice
.control
save all
tran 0.05n 400n
meas tran delay trig v(ramp) val=1.2 rise=1 targ v(out) val=1.65 fall=1
meas tran i_avg avg i(VDD) from=100n to=225n
plot v(ramp) v(out) v(vref)
.endc
"}
T {Test 2: comparator mode (no Cc). The ramp has the real 4 MHz slope.} -480 -260 0 0 0.4 0.4 {}
T {Expect: delay about 8.7 ns (from ramp crossing 1.2 V to out falling)} -480 -225 0 0 0.3 0.3 {}
