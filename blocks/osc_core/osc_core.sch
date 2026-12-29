v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 0 -150 0 0 {name=MP1 W=4 L=0.5 body=avdd nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 0 30 0 0 {name=MR1 W=2 L=0.5 body=avss nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 -210 20 -180 {}
C {devices/lab_pin.sym} 20 -210 0 1 {name=l1 sig_type=std_logic lab=ichg}
N 20 -120 20 0 {}
N 20 60 20 80 {}
C {devices/lab_pin.sym} 20 80 0 1 {name=l2 sig_type=std_logic lab=avss}
N -60 -150 -20 -150 {}
N -60 -150 -60 30 {}
N -60 30 -20 30 {}
N -100 -60 -60 -60 {}
C {devices/lab_pin.sym} -100 -60 0 0 {name=l3 sig_type=std_logic lab=rst1}
N 20 -60 380 -60 {}
C {devices/lab_wire.sym} 120 -60 0 0 {name=l4 sig_type=std_logic lab=ramp1}
C {capbank/capbank.sym} 220 40 0 0 {name=xcb1}
N 220 -60 220 -20 {}
C {devices/lab_pin.sym} 150 20 0 0 {name=l5 sig_type=std_logic lab=s2}
C {devices/lab_pin.sym} 150 40 0 0 {name=l6 sig_type=std_logic lab=s1}
C {devices/lab_pin.sym} 150 60 0 0 {name=l7 sig_type=std_logic lab=s0}
N 220 100 220 110 {}
C {devices/lab_pin.sym} 220 110 0 1 {name=l8 sig_type=std_logic lab=avss}
C {amp/amp.sym} 460 -80 0 0 {name=xa1}
C {devices/lab_pin.sym} 380 -100 0 0 {name=l9 sig_type=std_logic lab=vref}
N 440 -180 440 -160 {}
C {devices/lab_pin.sym} 440 -180 0 0 {name=l10 sig_type=std_logic lab=avdd}
N 440 0 440 20 {}
C {devices/lab_pin.sym} 440 20 0 0 {name=l11 sig_type=std_logic lab=avss}
C {devices/lab_pin.sym} 480 0 0 1 {name=l12 sig_type=std_logic lab=ibias}
C {devices/noconn.sym} 480 -160 3 0 {name=nc1}
N 540 -80 620 -80 {}
C {devices/lab_wire.sym} 560 -80 0 0 {name=l13 sig_type=std_logic lab=t1b}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 0 290 0 0 {name=MP2 W=4 L=0.5 body=avdd nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
C {sky130_fd_pr/nfet3_g5v0d10v5.sym} 0 470 0 0 {name=MR2 W=2 L=0.5 body=avss nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 230 20 260 {}
C {devices/lab_pin.sym} 20 230 0 1 {name=l14 sig_type=std_logic lab=ichg}
N 20 320 20 440 {}
N 20 500 20 520 {}
C {devices/lab_pin.sym} 20 520 0 1 {name=l15 sig_type=std_logic lab=avss}
N -60 290 -20 290 {}
N -60 290 -60 470 {}
N -60 470 -20 470 {}
N -100 380 -60 380 {}
C {devices/lab_pin.sym} -100 380 0 0 {name=l16 sig_type=std_logic lab=rst2}
N 20 380 380 380 {}
C {devices/lab_wire.sym} 120 380 0 0 {name=l17 sig_type=std_logic lab=ramp2}
C {capbank/capbank.sym} 220 480 0 0 {name=xcb2}
N 220 380 220 420 {}
C {devices/lab_pin.sym} 150 460 0 0 {name=l18 sig_type=std_logic lab=s2}
C {devices/lab_pin.sym} 150 480 0 0 {name=l19 sig_type=std_logic lab=s1}
C {devices/lab_pin.sym} 150 500 0 0 {name=l20 sig_type=std_logic lab=s0}
N 220 540 220 550 {}
C {devices/lab_pin.sym} 220 550 0 1 {name=l21 sig_type=std_logic lab=avss}
C {amp/amp.sym} 460 360 0 0 {name=xa2}
C {devices/lab_pin.sym} 380 340 0 0 {name=l22 sig_type=std_logic lab=vref}
N 440 260 440 280 {}
C {devices/lab_pin.sym} 440 260 0 0 {name=l23 sig_type=std_logic lab=avdd}
N 440 440 440 460 {}
C {devices/lab_pin.sym} 440 460 0 0 {name=l24 sig_type=std_logic lab=avss}
C {devices/lab_pin.sym} 480 440 0 1 {name=l25 sig_type=std_logic lab=ibias}
C {devices/noconn.sym} 480 280 3 0 {name=nc2}
N 540 360 620 360 {}
C {devices/lab_wire.sym} 560 360 0 0 {name=l26 sig_type=std_logic lab=t2b}
C {sky130_stdcells/nand3_1.sym} 680 -40 0 0 {name=xl1 VGND=avss VNB=avss VPB=avdd VPWR=avdd prefix=sky130_fd_sc_hvl__ }
N 620 -80 620 -80 {}
C {devices/lab_pin.sym} 620 -40 0 0 {name=l27 sig_type=std_logic lab=q}
C {devices/lab_pin.sym} 620 0 0 0 {name=l28 sig_type=std_logic lab=en}
N 740 -40 800 -40 {}
C {devices/lab_pin.sym} 800 -40 0 1 {name=l29 sig_type=std_logic lab=qb}
C {sky130_stdcells/nand3_1.sym} 680 400 0 0 {name=xl2 VGND=avss VNB=avss VPB=avdd VPWR=avdd prefix=sky130_fd_sc_hvl__ }
C {devices/lab_pin.sym} 620 400 0 0 {name=l30 sig_type=std_logic lab=qb}
C {devices/lab_pin.sym} 620 440 0 0 {name=l31 sig_type=std_logic lab=avdd}
N 740 400 800 400 {}
C {devices/lab_pin.sym} 800 400 0 1 {name=l32 sig_type=std_logic lab=q}
C {sky130_stdcells/nand2_1.sym} 980 -40 0 0 {name=xg1 VGND=avss VNB=avss VPB=avdd VPWR=avdd prefix=sky130_fd_sc_hvl__ }
C {devices/lab_pin.sym} 920 -60 0 0 {name=l33 sig_type=std_logic lab=q}
C {devices/lab_pin.sym} 920 -20 0 0 {name=l34 sig_type=std_logic lab=en}
C {devices/lab_pin.sym} 1040 -40 0 1 {name=l35 sig_type=std_logic lab=rst1}
C {sky130_stdcells/nand2_1.sym} 980 400 0 0 {name=xg2 VGND=avss VNB=avss VPB=avdd VPWR=avdd prefix=sky130_fd_sc_hvl__ }
C {devices/lab_pin.sym} 920 380 0 0 {name=l36 sig_type=std_logic lab=rst1}
C {devices/lab_pin.sym} 920 420 0 0 {name=l37 sig_type=std_logic lab=en}
C {devices/lab_pin.sym} 1040 400 0 1 {name=l38 sig_type=std_logic lab=rst2}
C {sky130_stdcells/nand2_1.sym} 980 130 0 0 {name=xd2 VGND=avss VNB=avss VPB=avdd VPWR=avdd prefix=sky130_fd_sc_hvl__ }
C {devices/lab_pin.sym} 920 110 0 0 {name=l39 sig_type=std_logic lab=r1}
C {devices/lab_pin.sym} 920 150 0 0 {name=l40 sig_type=std_logic lab=r0}
C {devices/lab_pin.sym} 1040 130 0 1 {name=l41 sig_type=std_logic lab=s2}
C {sky130_stdcells/inv_1.sym} 980 210 0 0 {name=xd1 VGND=avss VNB=avss VPB=avdd VPWR=avdd prefix=sky130_fd_sc_hvl__ }
C {devices/lab_pin.sym} 940 210 0 0 {name=l42 sig_type=std_logic lab=r1}
C {devices/lab_pin.sym} 1020 210 0 1 {name=l43 sig_type=std_logic lab=s1}
C {sky130_stdcells/nor2_1.sym} 980 290 0 0 {name=xd0 VGND=avss VNB=avss VPB=avdd VPWR=avdd prefix=sky130_fd_sc_hvl__ }
C {devices/lab_pin.sym} 920 270 0 0 {name=l44 sig_type=std_logic lab=r1}
C {devices/lab_pin.sym} 920 310 0 0 {name=l45 sig_type=std_logic lab=r0}
C {devices/lab_pin.sym} 1040 290 0 1 {name=l46 sig_type=std_logic lab=s0}
C {devices/iopin.sym} -320 -200 0 1 {name=p47 lab=avdd}
C {devices/iopin.sym} -320 -170 0 1 {name=p48 lab=avss}
C {devices/iopin.sym} -320 -140 0 1 {name=p49 lab=ichg}
C {devices/iopin.sym} -320 -110 0 1 {name=p50 lab=vref}
C {devices/iopin.sym} -320 -80 0 1 {name=p51 lab=ibias}
C {devices/ipin.sym} -320 -50 0 0 {name=p52 lab=en}
C {devices/ipin.sym} -320 -20 0 0 {name=p53 lab=r1}
C {devices/ipin.sym} -320 10 0 0 {name=p54 lab=r0}
C {devices/opin.sym} -320 40 0 0 {name=p55 lab=q}
C {devices/opin.sym} -320 70 0 0 {name=p56 lab=qb}
T {Oscillator core: two capacitors, two comparators, NAND latch, range select} -420 -380 0 0 0.5 0.5 {}
T {q = 1: ramp1 rises, ramp2 is held at 0 V.   q = 0: the other way round.} -420 -340 0 0 0.3 0.3 {}
T {ibias: pull 2 uA out (1 uA per comparator).   r1 r0 = 11: 4 MHz, 10: 2 MHz, 01: 1 MHz, 00: 0.5 MHz} -420 -315 0 0 0.3 0.3 {}
T {Latch} 640 -140 0 0 0.3 0.3 {}
T {Switch drivers} 930 -120 0 0 0.3 0.3 {}
T {Range decoder} 930 45 0 0 0.3 0.3 {}
T {Pins} -340 -250 0 0 0.3 0.3 {}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 580 -130 0 0 {name=MP3 W=1 L=0.5 body=avdd nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 600 -100 600 -80 {}
N 600 -190 600 -160 {}
C {devices/lab_pin.sym} 600 -190 0 1 {name=l55 sig_type=std_logic lab=avdd}
C {devices/lab_pin.sym} 560 -130 0 0 {name=l56 sig_type=std_logic lab=en}
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} 580 310 0 0 {name=MP4 W=1 L=0.5 body=avdd nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 600 340 600 360 {}
N 600 250 600 280 {}
C {devices/lab_pin.sym} 600 250 0 1 {name=l57 sig_type=std_logic lab=avdd}
C {devices/lab_pin.sym} 560 310 0 0 {name=l58 sig_type=std_logic lab=en}
T {xg2 takes rst1, not qb. This way the two ramps can never charge at the same time, which would stop the clock for good.
MP3 and MP4 hold t1b and t2b high while en = 0. Without them these nodes float and the latch wastes current.} -420 690 0 0 0.3 0.3 {}
