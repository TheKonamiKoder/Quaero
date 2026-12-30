v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {clkgen: trimmable RC oscillator} -540 -240 0 0 0.6 0.6 {}
T {EN = 0 turns MSW off, which cuts AVDD_SW, the supply of iref, osc_core and vref.} -540 220 0 0 0.3 0.3 {}
N 150 0 320 0 {lab=ichg}
N 520 30 600 30 {}
N 680 30 860 30 {lab=CLK}
N 740 30 740 190 {lab=CLK}
N 740 110 760 110 {lab=CLK}
N 740 190 760 190 {lab=CLK}
N 840 110 860 110 {lab=CLK_PAD}
N 920 210 940 210 {lab=CLK_DIV}
N -520 320 -440 320 {lab=EN}
N -520 400 -440 400 {lab=RANGE[1:0]}
N -520 480 -440 480 {lab=TRIM[6:0]}
N -360 320 -200 320 {lab=EN_H}
N -120 320 -40 320 {}
C {iref/iref.sym} 0 0 0 0 {name=xiref}
C {lab_pin.sym} 0 -60 0 0 {name=l1 lab=AVDD_SW}
C {lab_pin.sym} 0 60 0 0 {name=l2 lab=AVSS}
C {lab_pin.sym} -150 0 0 0 {name=l3 lab=VREF_MON}
C {lab_pin.sym} -150 -20 0 0 {name=l4 lab=TRIM_H[6:0]}
C {lab_pin.sym} 60 60 0 1 {name=l5 lab=IB_REF}
C {lab_wire.sym} 210 0 0 0 {name=l6 lab=ichg}
C {osc_core/osc_core.sym} 420 50 0 0 {name=xosc}
C {lab_pin.sym} 420 -50 0 0 {name=l7 lab=AVDD_SW}
C {lab_pin.sym} 420 150 0 0 {name=l8 lab=AVSS}
C {lab_pin.sym} 320 20 0 0 {name=l9 lab=VREF_MON}
C {lab_pin.sym} 320 40 0 0 {name=l10 lab=IB_OSC}
C {lab_pin.sym} 320 60 0 0 {name=l11 lab=EN_H}
C {lab_pin.sym} 320 80 0 0 {name=l12 lab=RANGE_H[1]}
C {lab_pin.sym} 320 100 0 0 {name=l13 lab=RANGE_H[0]}
C {noconn.sym} 520 70 2 0 {name=nc1}
C {levelshift/lsbufhv2lv_1.sym} 640 30 0 0 {name=xls4 LVPWR=DVDD VGND=DVSS VNB=DVSS VPB=AVDD VPWR=AVDD}
C {sky130_stdcells/buf_4.sym} 800 110 0 0 {name=xbuf VGND=DVSS VNB=DVSS VPB=DVDD VPWR=DVDD prefix=sky130_fd_sc_hd__ }
C {div256/div256.sym} 840 210 0 0 {name=xdiv}
C {lab_pin.sym} 760 230 0 0 {name=l14 lab=EN}
C {lab_pin.sym} 840 150 0 1 {name=l15 lab=DVDD}
C {lab_pin.sym} 840 270 0 0 {name=l16 lab=DVSS}
C {opin.sym} 860 30 0 0 {name=p1 lab=CLK}
C {opin.sym} 860 110 0 0 {name=p2 lab=CLK_PAD}
C {opin.sym} 940 210 0 0 {name=p3 lab=CLK_DIV}
C {levelshift/lsbuflv2hv_1.sym} -400 320 0 0 {name=xls1 LVPWR=DVDD VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD}
C {levelshift/lsbuflv2hv_1.sym} -400 400 0 0 {name=xls2[1:0] LVPWR=DVDD VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD}
C {levelshift/lsbuflv2hv_1.sym} -400 480 0 0 {name=xls3[6:0] LVPWR=DVDD VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD}
C {lab_wire.sym} -280 320 0 0 {name=l17 lab=EN_H}
C {lab_pin.sym} -360 400 0 1 {name=l18 lab=RANGE_H[1:0]}
C {lab_pin.sym} -360 480 0 1 {name=l19 lab=TRIM_H[6:0]}
C {sky130_stdcells/inv_1.sym} -160 320 0 0 {name=xinv VGND=AVSS VNB=AVSS VPB=AVDD VPWR=AVDD prefix=sky130_fd_sc_hvl__ }
C {sky130_fd_pr/pfet3_g5v0d10v5.sym} -20 320 0 0 {name=MSW W=10 L=0.5 body=AVDD nf=1 mult=10 model=pfet_g5v0d10v5 spiceprefix=X}
N 0 260 0 290 {lab=AVDD}
N 0 350 0 390 {lab=AVDD_SW}
C {lab_pin.sym} 0 260 0 0 {name=l20 lab=AVDD}
C {lab_pin.sym} 0 390 0 0 {name=l21 lab=AVDD_SW}
C {vref/vref.sym} 240 380 0 0 {name=xvref}
C {lab_pin.sym} 240 320 0 0 {name=l22 lab=AVDD_SW}
C {lab_pin.sym} 240 440 0 0 {name=l23 lab=AVSS}
C {iopin.sym} 320 380 0 0 {name=p4 lab=VREF_MON}
C {bias/bias.sym} 640 380 0 0 {name=xbias}
C {iopin.sym} 560 360 0 1 {name=p5 lab=IBIAS}
C {lab_pin.sym} 720 360 0 1 {name=l24 lab=IB_REF}
C {lab_pin.sym} 720 400 0 1 {name=l25 lab=IB_OSC}
C {lab_pin.sym} 640 440 0 0 {name=l26 lab=AVSS}
C {iopin.sym} -520 -120 0 1 {name=p6 lab=AVDD}
C {iopin.sym} -520 -90 0 1 {name=p7 lab=AVSS}
C {iopin.sym} -520 -60 0 1 {name=p8 lab=DVDD}
C {iopin.sym} -520 -30 0 1 {name=p9 lab=DVSS}
C {ipin.sym} -520 320 0 0 {name=p10 lab=EN}
C {ipin.sym} -520 400 0 0 {name=p11 lab=RANGE[1:0]}
C {ipin.sym} -520 480 0 0 {name=p12 lab=TRIM[6:0]}
