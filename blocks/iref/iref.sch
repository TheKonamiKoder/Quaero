v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {xamp holds the top of R at VREF, so the current in M1 is VREF / 120k = 10 uA.
Cc = 1 pF and Rz = 12k keep that loop stable.
The trim DAC copies the 10 uA to IOUT, scaled by TRIM.
IBIAS: pull 1 uA out of this pin.
M4 pulls the gate of M1 low when ENB is high, which stops the current.} -640 -410 0 0 0.3 0.3 {}
N 0 410 0 450 {lab=AVSS}
N -90 260 -50 260 {lab=AVSS}
N -90 260 -90 450 {lab=AVSS}
N -90 450 -0 450 {lab=AVSS}
N -0 450 80 450 {lab=AVSS}
N 80 450 80 490 {lab=AVSS}
N -0 -70 80 -70 {lab=AVSS}
N 80 -70 80 450 {lab=AVSS}
N 0 -40 0 110 {}
N -360 110 0 110 {}
N -360 -50 -360 110 {}
N -360 -50 -340 -50 {}
N -400 -90 -340 -90 {lab=VREF}
N -180 -70 -40 -70 {}
N -240 -170 -240 -150 {}
N -240 -230 -140 -230 {}
N -140 -230 -140 -190 {}
N -140 -130 -140 -70 {}
N -240 10 -240 50 {}
N 0 -220 0 -100 {}
N 60 -360 60 -340 {lab=AVDD}
N 60 -360 280 -360 {lab=AVDD}
N 180 -280 360 -280 {lab=IOUT}
C {iopin.sym} 280 -360 0 0 {name=p2 lab=AVDD}
C {iopin.sym} 80 490 0 0 {name=p3 lab=AVSS}
C {iopin.sym} 360 -280 0 0 {name=p4 lab=IOUT}
C {iopin.sym} -400 -90 2 0 {name=p1 lab=VREF}
C {iopin.sym} -240 50 1 0 {name=p5 lab=IBIAS}
C {ipin.sym} -60 -280 0 0 {name=p6 lab=TRIM[6:0]}
C {120kres_comp/120kres_comp.sym} 0 260 1 0 {name=x1}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -20 -70 0 0 {name=M1
W=5
L=1
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {trimdac/trimdac.sym} 60 -280 0 0 {name=xdac}
C {lab_pin.sym} 120 -220 0 1 {name=l4 sig_type=std_logic lab=AVSS}
C {amp/amp.sym} -260 -70 0 0 {name=xamp}
C {lab_pin.sym} -280 -150 0 0 {name=l1 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} -280 10 0 0 {name=l2 sig_type=std_logic lab=AVSS}
C {sky130_fd_pr/cap_mim_m3_1.sym} -240 -200 2 0 {name=Cc model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} -140 -160 0 0 {name=Rz
L=8.3
model=res_xhigh_po_1p41
spiceprefix=X
mult=1}
C {lab_pin.sym} -160 -160 0 0 {name=l3 sig_type=std_logic lab=AVSS}
N -80 -70 -80 -40 {}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} -100 -10 0 0 {name=M4 W=2 L=0.5 body=AVSS nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N -80 20 -80 40 {}
C {lab_pin.sym} -80 40 0 1 {name=l5 sig_type=std_logic lab=AVSS}
C {ipin.sym} -120 -10 0 0 {name=p7 lab=ENB}
