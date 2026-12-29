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
C {devices/lab_pin.sym} -80 -20 0 0 {name=l3 sig_type=std_logic lab=inp}
C {devices/lab_pin.sym} -80 20 0 0 {name=l4 sig_type=std_logic lab=inn}
N 80 0 240 0 {}
C {devices/lab_pin.sym} 240 0 0 1 {name=l5 sig_type=std_logic lab=out}
N 20 -140 20 -80 {}
N 20 -140 60 -140 {}
C {devices/capa.sym} 90 -140 3 0 {name=CC m=1 value=1p}
C {devices/res.sym} 170 -140 3 0 {name=RZ value=12k m=1}
N 120 -140 140 -140 {}
N 200 -140 220 -140 {}
N 220 -140 220 0 {}
C {devices/lab_wire.sym} 20 -120 0 0 {name=l6 sig_type=std_logic lab=comp}
N 220 0 220 40 {}
C {devices/capa.sym} 220 70 0 0 {name=CL m=1 value=100f}
C {devices/gnd.sym} 220 100 0 0 {name=g91 lab=0}
C {devices/ind.sym} 360 40 0 0 {name=LFB m=1 value=1G}
C {devices/lab_pin.sym} 360 10 0 0 {name=l7 sig_type=std_logic lab=out}
C {devices/lab_pin.sym} 360 70 0 0 {name=l8 sig_type=std_logic lab=inn}
C {devices/capa.sym} 460 40 0 0 {name=CFB m=1 value=1}
C {devices/lab_pin.sym} 460 10 0 0 {name=l9 sig_type=std_logic lab=inn}
C {devices/gnd.sym} 460 70 0 0 {name=g92 lab=0}
C {devices/vsource.sym} -420 40 0 0 {name=VDD value="3.3" savecurrent=false}
C {devices/lab_pin.sym} -420 10 0 0 {name=l10 sig_type=std_logic lab=avdd}
C {devices/gnd.sym} -420 70 0 0 {name=g11 lab=0}
C {devices/vsource.sym} -320 40 0 0 {name=VINP value="dc 1.2 ac 1" savecurrent=false}
C {devices/lab_pin.sym} -320 10 0 0 {name=l12 sig_type=std_logic lab=inp}
C {devices/gnd.sym} -320 70 0 0 {name=g13 lab=0}
C {devices/isource.sym} -220 40 0 0 {name=IB value="1u"}
C {devices/lab_pin.sym} -220 10 0 0 {name=l14 sig_type=std_logic lab=ibias}
C {devices/gnd.sym} -220 70 0 0 {name=g15 lab=0}
C {sky130_fd_pr/corner.sym} -420 160 0 0 {name=CORNER only_toplevel=true corner=tt}
C {devices/code_shown.sym} -260 160 0 0 {name=SIM only_toplevel=true value="
.control
save all
op
let vout_dc = v(out)
let tail = v(x1.tail)
print vout_dc tail
ac dec 20 10 1G
let gdb = db(v(out))
let ph = 180/pi*cph(v(out))
meas ac gain_dB find gdb at=20
meas ac f_unity when gdb=0
meas ac ph_u find ph when gdb=0
let phase_margin = 180 + ph_u
print phase_margin
plot gdb ph
.endc
"}
T {Test 1: op-amp mode (Cc and Rz fitted, feedback closed at DC only)} -440 -280 0 0 0.4 0.4 {}
T {Expect: vout_dc 1.20, tail about 2.1, gain about 70 dB, f_unity about 6 MHz, phase_margin about 76} -440 -245 0 0 0.3 0.3 {}
