v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 60 -0 100 {lab=0}
N -230 0 -150 0 {lab=#net1}
N -230 60 -230 100 {lab=0}
N -60 -140 -60 -100 {lab=0}
N 0 -140 -0 -70 {lab=#net2}
N 0 -70 0 -60 {lab=#net2}
N 150 -0 230 0 {lab=IOUT}
N 230 100 230 140 {lab=0}
N 230 -0 230 40 {lab=IOUT}
C {iref.sym} 0 0 0 0 {name=x1}
C {gnd.sym} 0 100 0 0 {name=l1 lab=0}
C {vsource.sym} -230 30 0 0 {name=V1 value=1.2 savecurrent=false}
C {gnd.sym} -230 100 0 0 {name=l2 lab=0}
C {vsource.sym} -30 -140 1 0 {name=V2 value=3.3 savecurrent=false}
C {gnd.sym} -60 -100 0 0 {name=l3 lab=0}
C {gnd.sym} 230 140 0 0 {name=l4 lab=0}
C {lab_pin.sym} 230 0 2 0 {name=p1 sig_type=std_logic lab=IOUT}
C {code_shown.sym} 350 -130 0 0 {name=s1 only_toplevel=false value=".lib "$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice" tt
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice
.control
	dc V2 3.0 3.6 0.05
	
	set nolegend
	plot i(V3) title \\"IOUT against AVDD\\" xlabel \\"AVDD\\" ylabel \\"IOUT\\" 
.endc"}
C {vsource.sym} 230 70 0 0 {name=V3 value=0 savecurrent=false}
N 60 60 60 100 {}
C {isource.sym} 60 130 0 0 {name=I1 value=1u}
C {gnd.sym} 60 160 0 0 {name=l5 lab=0}
C {lab_pin.sym} 0 -100 0 1 {name=p2 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} -150 -20 0 0 {name=p3 sig_type=std_logic lab=GND,AVDD,GND,AVDD,GND,AVDD,GND}
T {trim code 42} -290 -60 0 0 0.3 0.3 {}
