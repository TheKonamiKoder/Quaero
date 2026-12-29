v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 0 -190 0 -150 {lab=VIN}
N 0 150 0 190 {lab=0}
N 0 -290 -0 -250 {lab=0}
N -80 -290 -0 -290 {lab=0}
N -80 -290 -80 -250 {lab=0}
N -130 0 -50 0 {lab=0}
N -130 0 -130 40 {lab=0}
N -80 -170 -0 -170 {lab=VIN}
C {isource.sym} 0 -220 0 0 {name=I0 value=1u}
C {gnd.sym} 0 190 0 0 {name=l1 lab=0}
C {code_shown.sym} 100 -280 0 0 {name=s1 only_toplevel=false value=".lib "$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice" tt
.control
	dc temp -20 120 5
	let r_eff = v(VIN) / 1u
	
	* Calculate the reference voltage at the nominal temperature (30)
	let r_ref = r_eff[10]
	print r_ref

	* Calculate the drift percentage from the reference
	let drift_pct = (r_eff - r_ref) / r_ref * 100
	
	* Plot variables
	set nolegend
	plot r_eff title \\"120k Composite Resistor Temperature Sweep\\" xlabel \\"Temperature (C)\\" ylabel \\"Resistance\\"
	plot drift_pct title \\"Drift % vs Temperature\\" xlabel \\"Temperature (C)\\" ylabel \\"Drift (%)\\"
.endc"}
C {gnd.sym} -80 -250 0 0 {name=l3 lab=0}
C {gnd.sym} -130 40 0 0 {name=l4 lab=0}
C {lab_pin.sym} -80 -170 0 0 {name=p1 sig_type=std_logic lab=VIN}
C {120kres_comp/120kres_comp.sym} 0 0 1 0 {name=x1}
