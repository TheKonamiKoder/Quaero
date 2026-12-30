v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 20 -170 20 -130 {lab=AVDD}
N 20 -70 20 30 {lab=VREF}
N 20 90 20 140 {lab=AVSS}
N 20 -20 320 -20 {lab=VREF}
N 220 -20 220 20 {lab=VREF}
N 220 80 220 120 {lab=AVSS}
N 20 120 220 120 {lab=AVSS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 20 -100 0 0 {name=R1
L=183.75
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 20 60 0 0 {name=R2
L=105
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 220 50 0 0 {name=C1 model=cap_mim_m3_1 W=50 L=50 MF=1 spiceprefix=X}
C {iopin.sym} 20 -170 0 0 {name=p1 lab=AVDD}
C {iopin.sym} 20 140 0 0 {name=p2 lab=AVSS}
C {iopin.sym} 320 -20 0 0 {name=p3 lab=VREF}
C {lab_pin.sym} 0 -100 0 0 {name=l1 lab=AVSS}
C {lab_pin.sym} 0 60 0 0 {name=l2 lab=AVSS}
T {VREF = 3.3 V x 600k / 1650k = 1.2 V} -80 -230 0 0 0.4 0.4 {}
