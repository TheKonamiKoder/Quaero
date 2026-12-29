v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Bias mirror: shares out the 1 uA from the harness} -260 -260 0 0 0.5 0.5 {}
T {The harness pushes 1 uA into IBIAS. M2 copies it (1 uA for the op-amp), M3 doubles it (2 uA for the two comparators).
M4 pulls the gates to ground when ENB is high, which switches both copies off.} -260 -220 0 0 0.3 0.3 {}
N 20 -90 20 -30 {}
N -20 0 -40 0 {}
N -40 -60 -40 0 {}
N -140 -60 20 -60 {}
N -140 -60 -140 -30 {}
N -140 30 -140 60 {}
N 20 30 20 60 {}
N 220 30 220 60 {}
N 420 30 420 60 {}
N -140 60 420 60 {}
N 220 -90 220 -30 {}
N 420 -90 420 -30 {}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 0 0 0 0 {name=M1 W=2 L=2 body=AVSS nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 200 0 0 0 {name=M2 W=2 L=2 body=AVSS nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 400 0 0 0 {name=M3 W=2 L=2 body=AVSS nf=1 mult=2 model=nfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} -160 0 0 0 {name=M4 W=2 L=0.5 body=AVSS nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 180 0 0 0 {name=l1 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} 380 0 0 0 {name=l2 sig_type=std_logic lab=IBIAS}
C {iopin.sym} 20 -90 3 0 {name=p1 lab=IBIAS}
C {iopin.sym} 220 -90 3 0 {name=p2 lab=IB_REF}
C {iopin.sym} 420 -90 3 0 {name=p3 lab=IB_OSC}
C {iopin.sym} -140 60 0 1 {name=p4 lab=AVSS}
C {ipin.sym} -180 0 0 0 {name=p5 lab=ENB}
