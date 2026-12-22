v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -20 -0 20 {lab=#net1}
N 0 -120 -0 -80 {lab=IN}
N -0 80 0 120 {lab=OUT}
N -50 -50 -20 -50 {lab=#net2}
N -50 50 -20 50 {lab=#net2}
N -60 -50 -60 50 {lab=#net2}
N -60 -50 -50 -50 {lab=#net2}
N -60 50 -50 50 {lab=#net2}
N -100 0 -60 0 {lab=#net2}
C {sky130_fd_pr/res_high_po_1p41.sym} 0 -50 0 0 {name=R1
L=385.3793537
model=res_high_po_1p41
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} 0 50 0 0 {name=R2
L=21.75370116
model=res_xhigh_po_1p41
spiceprefix=X
mult=1}
C {iopin.sym} 0 -120 0 0 {name=p1 lab=IN}
C {iopin.sym} 0 120 0 0 {name=p2 lab=OUT}
C {iopin.sym} -100 0 1 0 {name=p3 lab=B}
