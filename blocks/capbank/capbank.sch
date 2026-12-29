v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -80 -240 660 -240 {}
N -80 0 660 0 {}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 -190 0 0 {name=C0 model=cap_mim_m3_1 W=21.4 L=21.4 MF=1 spiceprefix=X}
N 0 -240 0 -220 {}
N 0 -160 0 0 {}
C {sky130_fd_pr/cap_mim_m3_1.sym} 220 -190 0 0 {name=C1 model=cap_mim_m3_1 W=22.6 L=22.6 MF=1 spiceprefix=X}
N 220 -240 220 -220 {}
N 220 -160 220 -90 {}
C {devices/lab_wire.sym} 220 -130 0 0 {name=l1 sig_type=std_logic lab=b2}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 200 -60 0 0 {name=M1 W=5 L=0.5 body=avss nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 220 -30 220 0 {}
C {devices/ipin.sym} 180 -60 0 0 {name=p2 lab=s2}
C {sky130_fd_pr/cap_mim_m3_1.sym} 440 -190 0 0 {name=C2 model=cap_mim_m3_1 W=22.6 L=22.6 MF=2 spiceprefix=X}
N 440 -240 440 -220 {}
N 440 -160 440 -90 {}
C {devices/lab_wire.sym} 440 -130 0 0 {name=l3 sig_type=std_logic lab=b1}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 420 -60 0 0 {name=M2 W=5 L=0.5 body=avss nf=1 mult=2 model=nfet_g5v0d10v5 spiceprefix=X}
N 440 -30 440 0 {}
C {devices/ipin.sym} 400 -60 0 0 {name=p4 lab=s1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 660 -190 0 0 {name=C3 model=cap_mim_m3_1 W=22.6 L=22.6 MF=4 spiceprefix=X}
N 660 -240 660 -220 {}
N 660 -160 660 -90 {}
C {devices/lab_wire.sym} 660 -130 0 0 {name=l5 sig_type=std_logic lab=b0}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 640 -60 0 0 {name=M3 W=5 L=0.5 body=avss nf=1 mult=4 model=nfet_g5v0d10v5 spiceprefix=X}
N 660 -30 660 0 {}
C {devices/ipin.sym} 620 -60 0 0 {name=p6 lab=s0}
C {devices/iopin.sym} -80 -240 0 1 {name=p7 lab=cap}
C {devices/iopin.sym} -80 0 0 1 {name=p8 lab=avss}
T {Range capacitor bank (one per side)} -120 -380 0 0 0.5 0.5 {}
T {4 MHz: C0 only     2 MHz: + C1     1 MHz: + C2     0.5 MHz: + C3} -120 -340 0 0 0.3 0.3 {}
T {C0 = 0.93 pF (shrunk to allow for comparator delay). C1, C2, C3 = 1.04, 2.08, 4.16 pF.} -120 -315 0 0 0.3 0.3 {}
