v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {clkgen: trimmable RC oscillator} -540 -300 0 0 0.6 0.6 {}
T {Top row, left to right: 10 uA reference with trim, oscillator, 3.3 V to 1.8 V, outputs.
Bottom row: inputs shifted from 1.8 V to 3.3 V, then VREF and the bias currents. ENB = NOT EN switches everything off.} -540 -250 0 0 0.3 0.3 {}
N 150 0 320 0 {}
N 520 30 600 30 {}
C {iref/iref.sym} 0 0 0 0 {name=xiref}
C {lab_pin.sym} 0 -60 0 0 {name=l1 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} 0 60 0 0 {name=l2 sig_type=std_logic lab=AVSS}
C {lab_pin.sym} -150 0 0 0 {name=l3 sig_type=std_logic lab=VREF_MON}
C {lab_pin.sym} -150 -20 0 0 {name=l4 sig_type=std_logic lab=TRIM_H[6:0]}
C {lab_pin.sym} -150 20 0 0 {name=l5 sig_type=std_logic lab=ENB}
C {lab_pin.sym} 60 60 0 1 {name=l6 sig_type=std_logic lab=IB_REF}
C {lab_wire.sym} 210 0 0 0 {name=l7 sig_type=std_logic lab=ichg}
C {osc_core/osc_core.sym} 420 50 0 0 {name=xosc}
C {lab_pin.sym} 420 -50 0 0 {name=l8 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} 420 150 0 0 {name=l9 sig_type=std_logic lab=AVSS}
C {lab_pin.sym} 320 20 0 0 {name=l10 sig_type=std_logic lab=VREF_MON}
C {lab_pin.sym} 320 40 0 0 {name=l11 sig_type=std_logic lab=IB_OSC}
C {lab_pin.sym} 320 60 0 0 {name=l12 sig_type=std_logic lab=EN_H}
C {lab_pin.sym} 320 80 0 0 {name=l13 sig_type=std_logic lab=RANGE_H[1]}
C {lab_pin.sym} 320 100 0 0 {name=l14 sig_type=std_logic lab=RANGE_H[0]}
C {noconn.sym} 520 70 2 0 {name=nc1}
C {sky130_stdcells/inv_1.sym} -160 320 0 0 {name=xinv VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD prefix=sky130_fd_sc_hvl__ }
C {lab_pin.sym} -120 320 0 1 {name=l16 sig_type=std_logic lab=ENB}
C {vref/vref.sym} 120 380 0 0 {name=xvref}
C {lab_pin.sym} 120 320 0 0 {name=l17 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} 120 440 0 0 {name=l18 sig_type=std_logic lab=AVSS}
C {lab_pin.sym} 40 380 0 0 {name=l19 sig_type=std_logic lab=ENB}
C {iopin.sym} 200 380 0 0 {name=p2 lab=VREF_MON}
C {bias/bias.sym} 520 380 0 0 {name=xbias}
C {iopin.sym} 440 360 0 1 {name=p3 lab=IBIAS}
C {lab_pin.sym} 440 400 0 0 {name=l20 sig_type=std_logic lab=ENB}
C {lab_pin.sym} 600 360 0 1 {name=l21 sig_type=std_logic lab=IB_REF}
C {lab_pin.sym} 600 400 0 1 {name=l22 sig_type=std_logic lab=IB_OSC}
C {lab_pin.sym} 520 440 0 0 {name=l23 sig_type=std_logic lab=AVSS}
C {iopin.sym} -520 -120 0 1 {name=p4 lab=AVDD}
C {iopin.sym} -520 -90 0 1 {name=p5 lab=AVSS}
C {ipin.sym} -520 320 0 0 {name=p6 lab=EN}
C {ipin.sym} -520 380 0 0 {name=p7 lab=RANGE[1:0]}
C {ipin.sym} -520 440 0 0 {name=p8 lab=TRIM[6:0]}
N -520 320 -440 320 {}
N -520 380 -440 380 {}
N -520 440 -440 440 {}
N -360 320 -200 320 {}
C {levelshift/lsbuflv2hv_1.sym} -400 320 0 0 {name=xls1 LVPWR=DVDD VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD}
C {levelshift/lsbuflv2hv_1.sym} -400 380 0 0 {name=xls2[1:0] LVPWR=DVDD VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD}
C {levelshift/lsbuflv2hv_1.sym} -400 440 0 0 {name=xls3[6:0] LVPWR=DVDD VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD}
C {lab_wire.sym} -280 320 0 0 {name=l24 sig_type=std_logic lab=EN_H}
C {lab_pin.sym} -360 380 0 1 {name=l25 sig_type=std_logic lab=RANGE_H[1:0]}
C {lab_pin.sym} -360 440 0 1 {name=l26 sig_type=std_logic lab=TRIM_H[6:0]}
C {levelshift/lsbufhv2lv_1.sym} 640 30 0 0 {name=xls4 LVPWR=DVDD VGND=DVSS VNB=DVSS VPB=AVDD VPWR=AVDD}
N 680 30 800 30 {}
N 740 30 740 190 {}
N 740 110 800 110 {}
N 740 190 780 190 {}
N 880 30 940 30 {}
N 880 110 940 110 {}
N 940 210 960 210 {}
N 1040 210 1080 210 {}
C {sky130_stdcells/buf_4.sym} 840 30 0 0 {name=xb1 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {sky130_stdcells/buf_4.sym} 840 110 0 0 {name=xb2 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {div256/div256.sym} 860 210 0 0 {name=xdiv}
C {lab_pin.sym} 780 230 0 0 {name=l27 sig_type=std_logic lab=EN}
C {lab_pin.sym} 860 150 0 1 {name=l28 sig_type=std_logic lab=DVDD}
C {lab_pin.sym} 860 270 0 0 {name=l29 sig_type=std_logic lab=DVSS}
C {sky130_stdcells/buf_4.sym} 1000 210 0 0 {name=xb3 VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {opin.sym} 940 30 0 0 {name=p1 lab=CLK}
C {opin.sym} 940 110 0 0 {name=p9 lab=CLK_PAD}
C {opin.sym} 1080 210 0 0 {name=p10 lab=CLK_DIV}
C {iopin.sym} -520 -60 0 1 {name=p11 lab=DVDD}
C {iopin.sym} -520 -30 0 1 {name=p12 lab=DVSS}
