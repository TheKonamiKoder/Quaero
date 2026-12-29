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
N -120 -70 -40 -70 {lab=#net2}
N -200 -70 -120 -70 {lab=#net2}
N -200 -10 -200 30 {lab=0}
N -240 -20 -240 30 {lab=#net1}
N -240 30 -240 50 {lab=#net1}
N -240 50 -240 110 {lab=#net1}
N -240 110 -0 110 {lab=#net1}
N -90 450 -0 450 {lab=AVSS}
N 80 450 80 490 {lab=AVSS}
N -0 -0 -0 110 {lab=#net1}
N -320 -60 -240 -60 {lab=VREF}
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
C {/foss/designs/Quaero/blocks/120kres_comp/120kres_comp.sym} 0 260 1 0 {name=x1}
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
C {vcvs.sym} -200 -40 0 0 {name=E1 value=1e8}
C {gnd.sym} -200 30 0 0 {name=l1 lab=0}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -20 -210 0 0 {name=M2
W=4
L=2
nf=1
mult=1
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
W=4
L=2
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {iopin.sym} 360 -140 0 0 {name=p4 lab=IOUT}
C {iopin.sym} -320 -60 2 0 {name=p1 lab=VREF}
