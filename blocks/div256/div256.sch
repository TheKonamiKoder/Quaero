v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Divide by 256: eight flip-flops in a row, each one halves the frequency} -200 -190 0 0 0.5 0.5 {}
T {D is tied to Q_N, so every flip-flop toggles on each rising clock edge. 2 x 2 x 2 x 2 x 2 x 2 x 2 x 2 = 256.
RESET_B low holds them all at 0 while the block is off. All 1.8 V logic.} -200 -150 0 0 0.3 0.3 {}
C {sky130_stdcells/dfrbp_1.sym} 0 0 0 0 {name=xff1 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -90 0 0 0 {name=ld1 sig_type=std_logic lab=n1}
C {lab_pin.sym} 90 0 0 1 {name=lq1 sig_type=std_logic lab=n1}
C {lab_pin.sym} -90 20 0 0 {name=lr1 sig_type=std_logic lab=RESET_B}
N 90 -20 230 -20 {}
C {sky130_stdcells/dfrbp_1.sym} 320 0 0 0 {name=xff2 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 230 0 0 0 {name=ld2 sig_type=std_logic lab=n2}
C {lab_pin.sym} 410 0 0 1 {name=lq2 sig_type=std_logic lab=n2}
C {lab_pin.sym} 230 20 0 0 {name=lr2 sig_type=std_logic lab=RESET_B}
N 410 -20 550 -20 {}
C {sky130_stdcells/dfrbp_1.sym} 640 0 0 0 {name=xff3 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 550 0 0 0 {name=ld3 sig_type=std_logic lab=n3}
C {lab_pin.sym} 730 0 0 1 {name=lq3 sig_type=std_logic lab=n3}
C {lab_pin.sym} 550 20 0 0 {name=lr3 sig_type=std_logic lab=RESET_B}
N 730 -20 870 -20 {}
C {sky130_stdcells/dfrbp_1.sym} 960 0 0 0 {name=xff4 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 870 0 0 0 {name=ld4 sig_type=std_logic lab=n4}
C {lab_pin.sym} 1050 0 0 1 {name=lq4 sig_type=std_logic lab=n4}
C {lab_pin.sym} 870 20 0 0 {name=lr4 sig_type=std_logic lab=RESET_B}
C {sky130_stdcells/dfrbp_1.sym} 0 160 0 0 {name=xff5 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} -90 160 0 0 {name=ld5 sig_type=std_logic lab=n5}
C {lab_pin.sym} 90 160 0 1 {name=lq5 sig_type=std_logic lab=n5}
C {lab_pin.sym} -90 180 0 0 {name=lr5 sig_type=std_logic lab=RESET_B}
N 90 140 230 140 {}
C {sky130_stdcells/dfrbp_1.sym} 320 160 0 0 {name=xff6 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 230 160 0 0 {name=ld6 sig_type=std_logic lab=n6}
C {lab_pin.sym} 410 160 0 1 {name=lq6 sig_type=std_logic lab=n6}
C {lab_pin.sym} 230 180 0 0 {name=lr6 sig_type=std_logic lab=RESET_B}
N 410 140 550 140 {}
C {sky130_stdcells/dfrbp_1.sym} 640 160 0 0 {name=xff7 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 550 160 0 0 {name=ld7 sig_type=std_logic lab=n7}
C {lab_pin.sym} 730 160 0 1 {name=lq7 sig_type=std_logic lab=n7}
C {lab_pin.sym} 550 180 0 0 {name=lr7 sig_type=std_logic lab=RESET_B}
N 730 140 870 140 {}
C {sky130_stdcells/dfrbp_1.sym} 960 160 0 0 {name=xff8 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {lab_pin.sym} 870 160 0 0 {name=ld8 sig_type=std_logic lab=n8}
C {lab_pin.sym} 1050 160 0 1 {name=lq8 sig_type=std_logic lab=n8}
C {lab_pin.sym} 870 180 0 0 {name=lr8 sig_type=std_logic lab=RESET_B}
C {ipin.sym} -90 -20 0 0 {name=p1 lab=CLK}
C {lab_pin.sym} 1050 -20 0 1 {name=l1 sig_type=std_logic lab=q4}
C {lab_pin.sym} -90 140 0 0 {name=l2 sig_type=std_logic lab=q4}
C {opin.sym} 1050 140 0 0 {name=p2 lab=OUT}
C {ipin.sym} -90 260 0 0 {name=p3 lab=RESET_B}
C {iopin.sym} 60 260 0 0 {name=p4 lab=DVDD}
C {iopin.sym} 180 260 0 0 {name=p5 lab=DVSS}
