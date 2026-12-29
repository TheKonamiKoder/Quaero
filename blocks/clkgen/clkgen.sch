v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {clkgen: the current reference (iref) charges the oscillator core (osc_core)} -440 -300 0 0 0.5 0.5 {}
T {Still ideal, supplied by the testbench: VREF 1.2 V, IB_REF pull 1 uA, IB_OSC pull 2 uA.
EN, RANGE and CLK are 3.3 V logic until the level shifters go in.
Not built yet: trim DAC, VREF, bias mirror and shutdown, level shifters, divide-by-256, CLK_PAD.} -440 -260 0 0 0.3 0.3 {}
N 150 0 320 0 {}
N 520 30 600 30 {}
C {iref/iref.sym} 0 0 0 0 {name=xiref}
C {lab_pin.sym} 0 -60 0 0 {name=l1 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} 0 60 0 0 {name=l2 sig_type=std_logic lab=AVSS}
C {lab_pin.sym} -150 0 0 0 {name=l3 sig_type=std_logic lab=VREF}
C {lab_pin.sym} 60 60 0 1 {name=l4 sig_type=std_logic lab=IB_REF}
C {lab_wire.sym} 210 0 0 0 {name=l5 sig_type=std_logic lab=ichg}
C {osc_core/osc_core.sym} 420 50 0 0 {name=xosc}
C {lab_pin.sym} 420 -50 0 0 {name=l6 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} 420 150 0 0 {name=l7 sig_type=std_logic lab=AVSS}
C {lab_pin.sym} 320 20 0 0 {name=l8 sig_type=std_logic lab=VREF}
C {lab_pin.sym} 320 40 0 0 {name=l9 sig_type=std_logic lab=IB_OSC}
C {lab_pin.sym} 320 60 0 0 {name=l10 sig_type=std_logic lab=EN}
C {lab_pin.sym} 320 80 0 0 {name=l11 sig_type=std_logic lab=RANGE[1]}
C {lab_pin.sym} 320 100 0 0 {name=l12 sig_type=std_logic lab=RANGE[0]}
C {noconn.sym} 520 70 2 0 {name=nc1}
C {opin.sym} 600 30 0 0 {name=p1 lab=CLK}
C {iopin.sym} -400 -120 0 1 {name=p2 lab=AVDD}
C {iopin.sym} -400 -90 0 1 {name=p3 lab=AVSS}
C {iopin.sym} -400 -60 0 1 {name=p4 lab=VREF}
C {iopin.sym} -400 -30 0 1 {name=p5 lab=IB_REF}
C {iopin.sym} -400 0 0 1 {name=p6 lab=IB_OSC}
C {ipin.sym} -400 30 0 0 {name=p7 lab=EN}
C {ipin.sym} -400 60 0 0 {name=p8 lab=RANGE[1:0]}
C {lab_pin.sym} -150 -20 0 0 {name=l13 sig_type=std_logic lab=TRIM[6:0]}
C {ipin.sym} -400 90 0 0 {name=p9 lab=TRIM[6:0]}
