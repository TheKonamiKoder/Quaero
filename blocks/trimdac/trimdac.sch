v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Trim DAC: a PMOS current mirror whose output size is set by TRIM[6:0]} -160 -220 0 0 0.5 0.5 {}
T {Every mirror transistor is the same unit, 0.5 / 10. IREF (10 uA) flows in 120 of them, so one unit carries 83 nA.
78 units are always on. Each TRIM bit switches in 1, 2, 4, 8, 16, 32 or 64 more.
IOUT = IREF x (78 + code) / 120.  Code 42 gives exactly IREF.} -160 -180 0 0 0.3 0.3 {}
N 20 -60 1660 -60 {}
N 20 -60 20 -30 {}
N -60 0 -20 0 {}
N -60 0 -60 60 {}
N -60 60 20 60 {}
N 20 30 20 200 {}
N 240 -60 240 -30 {}
N 240 30 240 160 {}
N 240 160 1740 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 0 0 0 0 {name=MREF W=0.5 L=10 body=AVDD nf=1 mult=120 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} -60 0 0 0 {name=l1 sig_type=std_logic lab=IREF}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 220 0 0 0 {name=MFIX W=0.5 L=10 body=AVDD nf=1 mult=78 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 200 0 0 0 {name=l2 sig_type=std_logic lab=IREF}
N 460 -60 460 -30 {}
N 460 30 460 70 {}
N 460 130 460 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 440 0 0 0 {name=MB0 W=0.5 L=10 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 420 0 0 0 {name=lg0 sig_type=std_logic lab=IREF}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 440 100 0 0 {name=MS0 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 420 100 0 0 {name=ls0 sig_type=std_logic lab=TRIMB[0]}
N 660 -60 660 -30 {}
N 660 30 660 70 {}
N 660 130 660 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 640 0 0 0 {name=MB1 W=0.5 L=10 body=AVDD nf=1 mult=2 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 620 0 0 0 {name=lg1 sig_type=std_logic lab=IREF}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 640 100 0 0 {name=MS1 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 620 100 0 0 {name=ls1 sig_type=std_logic lab=TRIMB[1]}
N 860 -60 860 -30 {}
N 860 30 860 70 {}
N 860 130 860 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 840 0 0 0 {name=MB2 W=0.5 L=10 body=AVDD nf=1 mult=4 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 820 0 0 0 {name=lg2 sig_type=std_logic lab=IREF}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 840 100 0 0 {name=MS2 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 820 100 0 0 {name=ls2 sig_type=std_logic lab=TRIMB[2]}
N 1060 -60 1060 -30 {}
N 1060 30 1060 70 {}
N 1060 130 1060 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1040 0 0 0 {name=MB3 W=0.5 L=10 body=AVDD nf=1 mult=8 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1020 0 0 0 {name=lg3 sig_type=std_logic lab=IREF}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1040 100 0 0 {name=MS3 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1020 100 0 0 {name=ls3 sig_type=std_logic lab=TRIMB[3]}
N 1260 -60 1260 -30 {}
N 1260 30 1260 70 {}
N 1260 130 1260 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1240 0 0 0 {name=MB4 W=0.5 L=10 body=AVDD nf=1 mult=16 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1220 0 0 0 {name=lg4 sig_type=std_logic lab=IREF}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1240 100 0 0 {name=MS4 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1220 100 0 0 {name=ls4 sig_type=std_logic lab=TRIMB[4]}
N 1460 -60 1460 -30 {}
N 1460 30 1460 70 {}
N 1460 130 1460 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1440 0 0 0 {name=MB5 W=0.5 L=10 body=AVDD nf=1 mult=32 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1420 0 0 0 {name=lg5 sig_type=std_logic lab=IREF}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1440 100 0 0 {name=MS5 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1420 100 0 0 {name=ls5 sig_type=std_logic lab=TRIMB[5]}
N 1660 -60 1660 -30 {}
N 1660 30 1660 70 {}
N 1660 130 1660 160 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1640 0 0 0 {name=MB6 W=0.5 L=10 body=AVDD nf=1 mult=64 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1620 0 0 0 {name=lg6 sig_type=std_logic lab=IREF}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 1640 100 0 0 {name=MS6 W=2 L=0.5 body=AVDD nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {lab_pin.sym} 1620 100 0 0 {name=ls6 sig_type=std_logic lab=TRIMB[6]}
C {iopin.sym} 20 -60 0 1 {name=p1 lab=AVDD}
C {iopin.sym} 20 200 1 0 {name=p2 lab=IREF}
C {iopin.sym} 1740 160 0 0 {name=p3 lab=IOUT}
T {The switches are PMOS, so they turn on with a 0. One inverter per bit flips TRIM.} 340 260 0 0 0.3 0.3 {}
N 380 320 420 320 {}
N 500 320 540 320 {}
C {ipin.sym} 380 320 0 0 {name=p4 lab=TRIM[6:0]}
C {sky130_stdcells/inv_1.sym} 460 320 0 0 {name=xinv[6:0] VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD prefix=sky130_fd_sc_hvl__ }
C {lab_pin.sym} 540 320 0 1 {name=l3 sig_type=std_logic lab=TRIMB[6:0]}
C {iopin.sym} 380 370 0 1 {name=p5 lab=AVSS}
