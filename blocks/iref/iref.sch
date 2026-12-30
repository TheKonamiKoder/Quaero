v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 0 410 0 450 {lab=AVSS}
N -90 260 -50 260 {lab=AVSS}
N -90 260 -90 450 {lab=AVSS}
N 0 -40 0 -0 {lab=#net1}
N -90 450 -0 450 {lab=AVSS}
N 80 450 80 490 {lab=AVSS}
N -0 -0 -0 110 {lab=#net1}
N 0 -180 0 -100 {lab=#net3}
N -40 -180 -0 -180 {lab=#net3}
N -40 -210 -40 -180 {lab=#net3}
N 0 -280 0 -240 {lab=AVDD}
N 0 -320 0 -280 {lab=AVDD}
N -0 -140 160 -140 {lab=#net3}
N 160 -210 160 -140 {lab=#net3}
N 0 -320 200 -320 {lab=AVDD}
N 200 -320 200 -240 {lab=AVDD}
N 280 -360 280 -320 {lab=AVDD}
N 200 -180 200 -140 {lab=IOUT}
N 200 -140 360 -140 {lab=IOUT}
N -0 -70 80 -70 {lab=AVSS}
N 80 -70 80 -10 {lab=AVSS}
N 80 -10 80 30 {lab=AVSS}
N -0 -210 80 -210 {lab=AVDD}
N 80 -320 80 -210 {lab=AVDD}
N 200 -210 280 -210 {lab=AVDD}
N 280 -320 280 -210 {lab=AVDD}
N 200 -320 280 -320 {lab=AVDD}
N 80 30 80 270 {lab=AVSS}
N 80 270 80 450 {lab=AVSS}
N -0 450 80 450 {lab=AVSS}
C {iopin.sym} 280 -360 0 0 {name=p2 lab=AVDD}
C {iopin.sym} 80 490 0 0 {name=p3 lab=AVSS}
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
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -20 -210 0 0 {name=M2
W=0.5
L=10
nf=1
mult=120
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 180 -210 0 0 {name=M3
W=0.5
L=10
nf=1
mult=78
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
N -480 -90 -420 -90 {lab=VREF}
N -440 -50 -420 -50 {}
N -440 -50 -440 110 {}
N -440 110 0 110 {}
N -260 -70 -40 -70 {}
N -320 -170 -320 -150 {}
N -320 -230 -220 -230 {}
N -220 -230 -220 -190 {}
N -220 -130 -220 -70 {}
N -320 10 -320 50 {lab=IBIAS}
C {iopin.sym} -480 -90 2 0 {name=p1 lab=VREF}
C {iopin.sym} -320 50 1 0 {name=p5 lab=IBIAS}
C {amp/amp.sym} -340 -70 0 0 {name=xamp}
C {lab_pin.sym} -360 -150 0 0 {name=l1 lab=AVDD}
C {lab_pin.sym} -360 10 0 0 {name=l2 lab=AVSS}
C {sky130_fd_pr/cap_mim_m3_1.sym} -320 -200 2 0 {name=Cc model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
C {sky130_fd_pr/res_xhigh_po_1p41.sym} -220 -160 0 0 {name=Rz
L=8.3
model=res_xhigh_po_1p41
spiceprefix=X
mult=1}
C {lab_pin.sym} -240 -160 0 0 {name=l3 lab=AVSS}
N 160 -140 160 -100 {}
N 160 -100 360 -100 {}
N 280 -320 480 -320 {lab=AVDD}
N 480 -320 480 -180 {lab=AVDD}
N 320 -180 320 -140 {lab=IOUT}
C {trimdac/trimdac.sym} 480 -120 0 0 {name=xdac}
C {lab_pin.sym} 480 -60 0 0 {name=l4 lab=AVSS}
C {iopin.sym} 320 -180 3 0 {name=p4 lab=IOUT}
C {ipin.sym} 600 -120 0 1 {name=p6 lab=TRIM[6:0]}
