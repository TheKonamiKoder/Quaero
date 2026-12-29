v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {IOUT should be 10 uA at code 42, 6.5 uA at code 0 and 17.1 uA at code 127, rising at every step.} -260 -260 0 0 0.3 0.3 {}
N -0 60 -0 100 {lab=0}
N -230 0 -150 0 {lab=VREF}
N -230 60 -230 100 {lab=0}
N -60 -140 -60 -100 {lab=0}
N 0 -140 -0 -60 {lab=AVDD}
N 150 -0 230 0 {lab=IOUT}
N 230 100 230 140 {lab=0}
N 230 -0 230 40 {lab=IOUT}
N 60 60 60 100 {lab=IBIAS}
C {iref/iref.sym} 0 0 0 0 {name=x1}
C {gnd.sym} 0 100 0 0 {name=l1 lab=0}
C {vsource.sym} -230 30 0 0 {name=V1 value=1.2 savecurrent=false}
C {gnd.sym} -230 100 0 0 {name=l2 lab=0}
C {lab_pin.sym} -230 0 0 0 {name=p3 sig_type=std_logic lab=VREF}
C {vsource.sym} -30 -140 1 0 {name=V2 value=3.3 savecurrent=false}
C {gnd.sym} -60 -100 0 0 {name=l3 lab=0}
C {lab_pin.sym} 0 -120 0 1 {name=p4 sig_type=std_logic lab=AVDD}
C {gnd.sym} 230 140 0 0 {name=l4 lab=0}
C {lab_pin.sym} 230 0 2 0 {name=p1 sig_type=std_logic lab=IOUT}
C {vsource.sym} 230 70 0 0 {name=V3 value=1.5 savecurrent=false}
C {isource.sym} 60 130 0 0 {name=I1 value=1u}
C {gnd.sym} 60 160 0 0 {name=l5 lab=0}
C {lab_pin.sym} 60 80 0 1 {name=p2 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} -150 -20 0 0 {name=p5 sig_type=std_logic lab=TRIM[6:0]}
C {code_shown.sym} 350 -130 0 0 {name=s1 only_toplevel=false value=".lib "$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice" tt
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice
* The trim code is one voltage (42 V = code 42). These lines split it into 7 bits.
VCODE code 0 42
B0 TRIM[0] 0 V = 3.3*(floor((v(code)+0.5)/1)  - 2*floor((v(code)+0.5)/2))
B1 TRIM[1] 0 V = 3.3*(floor((v(code)+0.5)/2)  - 2*floor((v(code)+0.5)/4))
B2 TRIM[2] 0 V = 3.3*(floor((v(code)+0.5)/4)  - 2*floor((v(code)+0.5)/8))
B3 TRIM[3] 0 V = 3.3*(floor((v(code)+0.5)/8)  - 2*floor((v(code)+0.5)/16))
B4 TRIM[4] 0 V = 3.3*(floor((v(code)+0.5)/16) - 2*floor((v(code)+0.5)/32))
B5 TRIM[5] 0 V = 3.3*(floor((v(code)+0.5)/32) - 2*floor((v(code)+0.5)/64))
B6 TRIM[6] 0 V = 3.3*(floor((v(code)+0.5)/64) - 2*floor((v(code)+0.5)/128))
.control
	dc V2 3.0 3.6 0.01
	set nolegend
	plot i(V3) title \\"IOUT against AVDD\\" xlabel \\"AVDD\\" ylabel \\"IOUT\\"

	dc VCODE 0 127 1
	meas dc i_code0 find i(V3) at=0
	meas dc i_code42 find i(V3) at=42
	meas dc i_code63 find i(V3) at=63
	meas dc i_code64 find i(V3) at=64
	meas dc i_code127 find i(V3) at=127
	plot i(V3) title \\"IOUT against trim code\\" xlabel \\"code\\" ylabel \\"IOUT\\"
.endc"}
C {gnd.sym} -150 20 1 0 {name=l6 lab=0}
