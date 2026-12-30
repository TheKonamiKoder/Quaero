v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {1 uA goes into IBIAS. IB_REF pulls 1 uA, IB_OSC pulls 2 uA.} -80 -170 0 0 0.4 0.4 {}
N 20 -90 20 -30 {lab=IBIAS}
N -40 -60 20 -60 {lab=IBIAS}
N -40 -60 -40 0 {lab=IBIAS}
N -40 0 -20 0 {lab=IBIAS}
N 220 -90 220 -30 {lab=IB_REF}
N 420 -90 420 -30 {lab=IB_OSC}
N 20 30 20 60 {lab=AVSS}
N 220 30 220 60 {lab=AVSS}
N 420 30 420 60 {lab=AVSS}
N -40 60 420 60 {lab=AVSS}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 0 0 0 0 {name=M1 W=2 L=2 body=AVSS nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 200 0 0 0 {name=M2 W=2 L=2 body=AVSS nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 400 0 0 0 {name=M3 W=2 L=2 body=AVSS nf=1 mult=2 model=nfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 180 0 0 0 {name=l1 lab=IBIAS}
C {lab_pin.sym} 380 0 0 0 {name=l2 lab=IBIAS}
C {iopin.sym} 20 -90 0 0 {name=p1 lab=IBIAS}
C {iopin.sym} 220 -90 0 0 {name=p2 lab=IB_REF}
C {iopin.sym} 420 -90 0 0 {name=p3 lab=IB_OSC}
C {iopin.sym} -40 60 0 1 {name=p4 lab=AVSS}
