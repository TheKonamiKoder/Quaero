v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -280 -400 420 -400 {}
N -80 0 420 0 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} -300 -330 0 0 {name=M8 W=1 L=1 body=avdd nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N -280 -400 -280 -360 {}
N -280 -300 -280 -200 {}
N -360 -330 -320 -330 {}
N -360 -330 -360 -260 {}
N -360 -260 -280 -260 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 0 -330 0 0 {name=M5 W=1 L=1 body=avdd nf=1 mult=5 model=pfet_g5v0d10v5 spiceprefix=X}
N 20 -400 20 -360 {}
C {devices/lab_pin.sym} -20 -330 0 0 {name=l1 sig_type=std_logic lab=ibias}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 400 -330 0 0 {name=M7 W=1 L=1 body=avdd nf=1 mult=5 model=pfet_g5v0d10v5 spiceprefix=X}
N 420 -400 420 -360 {}
C {devices/lab_pin.sym} 380 -330 0 0 {name=l2 sig_type=std_logic lab=ibias}
N 20 -300 20 -260 {}
N -80 -260 120 -260 {}
N -80 -260 -80 -230 {}
N 120 -260 120 -230 {}
C {devices/lab_wire.sym} 20 -280 0 1 {name=l3 sig_type=std_logic lab=tail}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} -100 -200 0 0 {name=M1 W=5 L=0.5 body=tail nf=1 mult=2 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 140 -200 0 1 {name=M2 W=5 L=0.5 body=tail nf=1 mult=2 model=pfet_g5v0d10v5 spiceprefix=X}
N -160 -200 -120 -200 {}
N 160 -200 200 -200 {}
C {devices/ipin.sym} -160 -200 0 0 {name=p4 lab=inn}
C {devices/ipin.sym} 200 -200 0 1 {name=p5 lab=inp}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} -60 -60 0 1 {name=M3 W=2 L=1 body=avss nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 100 -60 0 0 {name=M4 W=2 L=1 body=avss nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N -80 -170 -80 -90 {}
N 120 -170 120 -90 {}
N -40 -60 80 -60 {}
N -80 -130 20 -130 {}
N 20 -130 20 -60 {}
C {devices/lab_wire.sym} -20 -130 0 0 {name=l6 sig_type=std_logic lab=mir}
N -80 -30 -80 0 {}
N 120 -30 120 0 {}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 400 -60 0 0 {name=M6 W=2 L=1 body=avss nf=1 mult=2 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 -130 300 -130 {}
N 300 -130 300 -60 {}
N 300 -60 380 -60 {}
N 420 -30 420 0 {}
N 420 -300 420 -90 {}
N 420 -190 500 -190 {}
C {devices/opin.sym} 500 -190 0 0 {name=p7 lab=out}
N 300 -180 300 -130 {}
C {devices/iopin.sym} 300 -180 3 0 {name=p8 lab=comp}
C {devices/iopin.sym} -280 -400 0 1 {name=p9 lab=avdd}
C {devices/iopin.sym} -80 0 0 1 {name=p10 lab=avss}
C {devices/iopin.sym} -280 -200 1 0 {name=p11 lab=ibias}
T {Two-stage amplifier, AVDD = 3.3 V, all devices g5v0d10v5} -360 -520 0 0 0.5 0.5 {}
T {ibias: pull 1 uA out of this pin.  Tail 5 uA, output stage 5 uA.} -360 -480 0 0 0.3 0.3 {}
T {comp: 1 pF + 12 kOhm to out for the op-amp. Leave open for a comparator.} -360 -455 0 0 0.3 0.3 {}
