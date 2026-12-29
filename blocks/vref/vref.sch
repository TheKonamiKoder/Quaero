v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {VREF generator: a resistor divider from AVDD} -320 -420 0 0 0.5 0.5 {}
T {R1 : R2 = 7 : 4, so VREF = AVDD x 4/11 = 1.2 V at 3.3 V. It draws 2 uA.
VREF moves with AVDD, but it sets both the charging current and the trip level, so it cancels.
C1 (5 pF) keeps VREF quiet when the comparators switch.
M1 cuts the divider off when ENB is high.} -320 -380 0 0 0.3 0.3 {}
N 20 -250 20 -230 {}
N 20 -170 20 -130 {}
N 20 -70 20 30 {}
N 20 90 20 140 {}
N 20 -20 260 -20 {}
N 160 -20 160 20 {}
N 160 80 160 120 {}
N 20 120 160 120 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 0 -200 0 0 {name=M1 W=4 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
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
C {sky130_fd_pr/cap_mim_m3_1.sym} 160 50 0 0 {name=C1 model=cap_mim_m3_1 W=50 L=50 MF=1 spiceprefix=X}
C {iopin.sym} 20 -250 3 0 {name=p1 lab=AVDD}
C {iopin.sym} 20 140 1 0 {name=p2 lab=AVSS}
C {iopin.sym} 260 -20 0 0 {name=p3 lab=VREF}
C {ipin.sym} -20 -200 0 0 {name=p4 lab=ENB}
C {lab_pin.sym} 0 -100 0 0 {name=l1 sig_type=std_logic lab=AVSS}
C {lab_pin.sym} 0 60 0 0 {name=l2 sig_type=std_logic lab=AVSS}
