v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Trim DAC: 1, 2, 4 ... 64 more mirror transistors, each with a switch} -120 -160 0 0 0.5 0.5 {}
N 20 -60 1220 -60 {lab=AVDD}
N 20 160 1300 160 {lab=IOUT}
N -120 0 -20 0 {lab=GATE}
N 20 -60 20 -30 {}
N 20 30 20 70 {}
N 20 130 20 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 0 0 0 0 {name=MB0 W=0.5 L=10 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 0 100 0 0 {name=MS0 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} -20 100 0 0 {name=ls0 lab=TRIMB[0]}
N 220 -60 220 -30 {}
N 220 30 220 70 {}
N 220 130 220 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 200 0 0 0 {name=MB1 W=0.5 L=10 body=AVDD nf=1 mult=2 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 200 100 0 0 {name=MS1 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 180 100 0 0 {name=ls1 lab=TRIMB[1]}
C {lab_pin.sym} 180 0 0 0 {name=lg1 lab=GATE}
N 420 -60 420 -30 {}
N 420 30 420 70 {}
N 420 130 420 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 400 0 0 0 {name=MB2 W=0.5 L=10 body=AVDD nf=1 mult=4 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 400 100 0 0 {name=MS2 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 380 100 0 0 {name=ls2 lab=TRIMB[2]}
C {lab_pin.sym} 380 0 0 0 {name=lg2 lab=GATE}
N 620 -60 620 -30 {}
N 620 30 620 70 {}
N 620 130 620 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 600 0 0 0 {name=MB3 W=0.5 L=10 body=AVDD nf=1 mult=8 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 600 100 0 0 {name=MS3 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 580 100 0 0 {name=ls3 lab=TRIMB[3]}
C {lab_pin.sym} 580 0 0 0 {name=lg3 lab=GATE}
N 820 -60 820 -30 {}
N 820 30 820 70 {}
N 820 130 820 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 800 0 0 0 {name=MB4 W=0.5 L=10 body=AVDD nf=1 mult=16 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 800 100 0 0 {name=MS4 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 780 100 0 0 {name=ls4 lab=TRIMB[4]}
C {lab_pin.sym} 780 0 0 0 {name=lg4 lab=GATE}
N 1020 -60 1020 -30 {}
N 1020 30 1020 70 {}
N 1020 130 1020 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1000 0 0 0 {name=MB5 W=0.5 L=10 body=AVDD nf=1 mult=32 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1000 100 0 0 {name=MS5 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 980 100 0 0 {name=ls5 lab=TRIMB[5]}
C {lab_pin.sym} 980 0 0 0 {name=lg5 lab=GATE}
N 1220 -60 1220 -30 {}
N 1220 30 1220 70 {}
N 1220 130 1220 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1200 0 0 0 {name=MB6 W=0.5 L=10 body=AVDD nf=1 mult=64 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1200 100 0 0 {name=MS6 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1180 100 0 0 {name=ls6 lab=TRIMB[6]}
C {lab_pin.sym} 1180 0 0 0 {name=lg6 lab=GATE}
N 40 260 80 260 {}
N 160 260 200 260 {}
C {ipin.sym} 40 260 0 0 {name=p4 lab=TRIM[6:0]}
C {sky130_stdcells/inv_1.sym} 120 260 0 0 {name=xinv[6:0] VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD prefix=sky130_fd_sc_hvl__ }
C {lab_pin.sym} 200 260 0 1 {name=l1 lab=TRIMB[6:0]}
C {iopin.sym} 20 -60 0 1 {name=p1 lab=AVDD}
C {iopin.sym} -120 0 0 1 {name=p2 lab=GATE}
C {iopin.sym} 1300 160 0 0 {name=p3 lab=IOUT}
C {iopin.sym} 40 310 0 1 {name=p5 lab=AVSS}
