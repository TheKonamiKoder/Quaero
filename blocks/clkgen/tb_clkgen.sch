v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {TRIM = 0101010 is code 42. Expect 4, 2, 1 and 0.5 MHz, and below 1 uA when off.} -640 -290 0 0 0.4 0.4 {}
C {clkgen/clkgen.sym} 320 0 0 0 {name=x1}
C {lab_pin.sym} 280 -100 0 0 {name=l1 lab=AVDD}
C {lab_pin.sym} 360 -100 0 1 {name=l2 lab=DVDD}
C {gnd.sym} 280 100 0 0 {name=g1 lab=0}
C {gnd.sym} 360 100 0 0 {name=g2 lab=0}
C {lab_pin.sym} 180 -40 0 0 {name=l3 lab=EN}
C {lab_pin.sym} 180 -20 0 0 {name=l4 lab=RANGE[1:0]}
C {lab_pin.sym} 180 0 0 0 {name=l5 lab=GND,DVDD,GND,DVDD,GND,DVDD,GND}
C {lab_pin.sym} 180 40 0 0 {name=l6 lab=IBIAS}
C {lab_pin.sym} 460 -40 0 1 {name=l7 lab=CLK}
C {lab_pin.sym} 460 -20 0 1 {name=l8 lab=CLK_PAD}
C {lab_pin.sym} 460 0 0 1 {name=l9 lab=CLK_DIV}
C {lab_pin.sym} 460 40 0 1 {name=l10 lab=VREF_MON}
C {vsource.sym} -620 -160 0 0 {name=VDD value=3.3 savecurrent=false}
C {lab_pin.sym} -620 -190 0 0 {name=l11 lab=AVDD}
C {gnd.sym} -620 -130 0 0 {name=g3 lab=0}
C {vsource.sym} -500 -160 0 0 {name=VDDD value=1.8 savecurrent=false}
C {lab_pin.sym} -500 -190 0 0 {name=l12 lab=DVDD}
C {gnd.sym} -500 -130 0 0 {name=g4 lab=0}
C {isource.sym} -380 -160 0 0 {name=IBIAS value=1u}
C {gnd.sym} -380 -190 2 0 {name=g5 lab=0}
C {lab_pin.sym} -380 -130 0 0 {name=l13 lab=IBIAS}
C {vsource.sym} -620 20 0 0 {name=VEN value="pwl(0 0 100n 0 101n 1.8)" savecurrent=false}
C {lab_pin.sym} -620 -10 0 0 {name=l14 lab=EN}
C {gnd.sym} -620 50 0 0 {name=g6 lab=0}
C {vsource.sym} -440 20 0 0 {name=VR1 value=1.8 savecurrent=false}
C {lab_pin.sym} -440 -10 0 0 {name=l15 lab=RANGE[1]}
C {gnd.sym} -440 50 0 0 {name=g7 lab=0}
C {vsource.sym} -320 20 0 0 {name=VR0 value=1.8 savecurrent=false}
C {lab_pin.sym} -320 -10 0 0 {name=l16 lab=RANGE[0]}
C {gnd.sym} -320 50 0 0 {name=g8 lab=0}
C {capa.sym} 640 -10 0 0 {name=CL m=1 value=1p}
C {lab_pin.sym} 640 -40 0 0 {name=l17 lab=CLK_PAD}
C {gnd.sym} 640 20 0 0 {name=g9 lab=0}
C {sky130_fd_pr/corner.sym} -620 140 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code_shown.sym} -440 140 0 0 {name=SIM only_toplevel=true value="
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
* VREF needs about 10 us to settle. Start it at 1.2 V to keep the runs short.
.ic v(vref_mon)=1.2
.control
	save v(clk) v(vref_mon) i(VDD)

	* EN is still 0 here, so this is the current when off
	op
	print i(VDD)

	* RANGE = 11
	tran 0.2n 2.5u
	meas tran i_avdd avg i(VDD) from=1u to=2u
	meas tran t3 trig v(clk) val=0.9 rise=3 targ v(clk) val=0.9 rise=6
	meas tran thigh trig v(clk) val=0.9 rise=4 targ v(clk) val=0.9 fall=4
	let f_range11 = 3/t3
	let duty = 3*thigh/t3
	print f_range11 duty

	* RANGE = 10
	alter VR0 dc = 0
	tran 0.4n 4.5u
	meas tran t3 trig v(clk) val=0.9 rise=3 targ v(clk) val=0.9 rise=6
	let f_range10 = 3/t3
	print f_range10

	* RANGE = 01
	alter VR1 dc = 0
	alter VR0 dc = 1.8
	tran 0.8n 8.5u
	meas tran t3 trig v(clk) val=0.9 rise=3 targ v(clk) val=0.9 rise=6
	let f_range01 = 3/t3
	print f_range01

	* RANGE = 00
	alter VR0 dc = 0
	tran 1.6n 16u
	meas tran t3 trig v(clk) val=0.9 rise=3 targ v(clk) val=0.9 rise=6
	let f_range00 = 3/t3
	print f_range00
	plot v(clk) v(vref_mon)
.endc
"}
