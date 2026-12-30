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
* TRIM is code 42 in the first plot. In the second it counts from 0 to 127, one code per us.
* Without gear, ngspice rings at every code step and the readings are wrong.
.option method=gear
VT0 TRIM[0] 0 dc 0   pulse(0 3.3 1u 1n 1n 1u 2u)
VT1 TRIM[1] 0 dc 3.3 pulse(0 3.3 2u 1n 1n 2u 4u)
VT2 TRIM[2] 0 dc 0   pulse(0 3.3 4u 1n 1n 4u 8u)
VT3 TRIM[3] 0 dc 3.3 pulse(0 3.3 8u 1n 1n 8u 16u)
VT4 TRIM[4] 0 dc 0   pulse(0 3.3 16u 1n 1n 16u 32u)
VT5 TRIM[5] 0 dc 3.3 pulse(0 3.3 32u 1n 1n 32u 64u)
VT6 TRIM[6] 0 dc 0   pulse(0 3.3 64u 1n 1n 64u 128u)
.control
	dc V2 3.0 3.6 0.01
	
	set nolegend
	plot i(V3) title \\"IOUT against AVDD\\" xlabel \\"AVDD\\" ylabel \\"IOUT\\" 

	tran 0.1u 128u
	plot i(V3) title \\"IOUT against trim code\\" xlabel \\"code (1 us each)\\" ylabel \\"IOUT\\"
	meas tran i_code0 find i(V3) at=0.9u
	meas tran i_code42 find i(V3) at=42.9u
	meas tran i_code63 find i(V3) at=63.9u
	meas tran i_code64 find i(V3) at=64.9u
	meas tran i_code127 find i(V3) at=127.9u
.endc"}
C {vsource.sym} 230 70 0 0 {name=V3 value=0 savecurrent=false}
N 60 60 60 100 {lab=IBIAS}
C {isource.sym} 60 130 0 0 {name=I1 value=1u}
C {gnd.sym} 60 160 0 0 {name=l5 lab=0}
C {lab_pin.sym} 60 80 0 1 {name=p2 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} -150 -20 0 0 {name=p3 sig_type=std_logic lab=TRIM[6:0]}
