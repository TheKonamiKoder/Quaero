v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Top-level test: every range at AVDD = 3.0, 3.3 and 3.6 V} -640 -330 0 0 0.4 0.4 {}
T {Expect at 3.3 V: about 4.04, 2.01, 1.00 and 0.503 MHz, duty 0.50, changing by +-0.7% from 3.0 to 3.6 V.
Every source here is ideal: AVDD, VREF, both bias currents and the logic inputs.} -640 -295 0 0 0.3 0.3 {}
C {clkgen/clkgen.sym} 0 0 0 0 {name=x1}
C {lab_pin.sym} 0 -100 0 0 {name=l1 sig_type=std_logic lab=AVDD}
C {gnd.sym} 0 100 0 0 {name=g1 lab=0}
C {lab_pin.sym} -120 -40 0 0 {name=l2 sig_type=std_logic lab=VREF}
C {lab_pin.sym} -120 -20 0 0 {name=l3 sig_type=std_logic lab=IB_REF}
C {lab_pin.sym} -120 0 0 0 {name=l4 sig_type=std_logic lab=IB_OSC}
C {lab_pin.sym} -120 20 0 0 {name=l5 sig_type=std_logic lab=EN}
C {lab_pin.sym} -120 40 0 0 {name=l6 sig_type=std_logic lab=RANGE[1:0]}
C {lab_pin.sym} 120 0 0 1 {name=l7 sig_type=std_logic lab=CLK}
C {vsource.sym} -620 -160 0 0 {name=VDD value=3.3 savecurrent=false}
C {lab_pin.sym} -620 -190 0 0 {name=l8 sig_type=std_logic lab=AVDD}
C {gnd.sym} -620 -130 0 0 {name=g2 lab=0}
C {vsource.sym} -500 -160 0 0 {name=VREF value=1.2 savecurrent=false}
C {lab_pin.sym} -500 -190 0 0 {name=l9 sig_type=std_logic lab=VREF}
C {gnd.sym} -500 -130 0 0 {name=g3 lab=0}
C {isource.sym} -380 -160 0 0 {name=IBREF value=1u}
C {lab_pin.sym} -380 -190 0 0 {name=l10 sig_type=std_logic lab=IB_REF}
C {gnd.sym} -380 -130 0 0 {name=g4 lab=0}
C {isource.sym} -260 -160 0 0 {name=IBOSC value=2u}
C {lab_pin.sym} -260 -190 0 0 {name=l11 sig_type=std_logic lab=IB_OSC}
C {gnd.sym} -260 -130 0 0 {name=g5 lab=0}
C {vsource.sym} -620 20 0 0 {name=VEN value="pwl(0 0 50n 0 51n 3.3)" savecurrent=false}
C {lab_pin.sym} -620 -10 0 0 {name=l12 sig_type=std_logic lab=EN}
C {gnd.sym} -620 50 0 0 {name=g6 lab=0}
C {vsource.sym} -500 20 0 0 {name=VR1 value=3.3 savecurrent=false}
C {lab_pin.sym} -500 -10 0 0 {name=l13 sig_type=std_logic lab=RANGE[1]}
C {gnd.sym} -500 50 0 0 {name=g7 lab=0}
C {vsource.sym} -380 20 0 0 {name=VR0 value=3.3 savecurrent=false}
C {lab_pin.sym} -380 -10 0 0 {name=l14 sig_type=std_logic lab=RANGE[0]}
C {gnd.sym} -380 50 0 0 {name=g8 lab=0}
C {sky130_fd_pr/corner.sym} -620 130 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code_shown.sym} -440 130 0 0 {name=SIM only_toplevel=true value="
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice
* The trim code is one voltage (42 V = code 42). These lines split it into 7 bits.
VCODE code 0 42
B0 TRIM[0] 0 V = 3.3*(floor((v(code)+0.5)/1)  - 2*floor((v(code)+0.5)/2))
B1 TRIM[1] 0 V = 3.3*(floor((v(code)+0.5)/2)  - 2*floor((v(code)+0.5)/4))
B2 TRIM[2] 0 V = 3.3*(floor((v(code)+0.5)/4)  - 2*floor((v(code)+0.5)/8))
B3 TRIM[3] 0 V = 3.3*(floor((v(code)+0.5)/8)  - 2*floor((v(code)+0.5)/16))
B4 TRIM[4] 0 V = 3.3*(floor((v(code)+0.5)/16) - 2*floor((v(code)+0.5)/32))
B5 TRIM[5] 0 V = 3.3*(floor((v(code)+0.5)/32) - 2*floor((v(code)+0.5)/64))
B6 TRIM[6] 0 V = 3.3*(floor((v(code)+0.5)/64) - 2*floor((v(code)+0.5)/128))
.control
save v(clk) v(x1.ichg) i(VDD)
foreach vdd 3.0 3.3 3.6
  alter VDD dc = $vdd
  alter @VEN[pwl] = [ 0 0 50n 0 51n $vdd ]
  foreach r 11 10 01 00
    alter VR1 dc = 0
    alter VR0 dc = 0
    if $r > 9
      alter VR1 dc = $vdd
    end
    if ( $r = 11 ) | ( $r = 01 )
      alter VR0 dc = $vdd
    end
    if $r = 11
      tran 0.2n 1.8u
      meas tran iavg avg i(VDD) from=0.5u to=1.5u
    end
    if $r = 10
      tran 0.4n 3.6u
      meas tran iavg avg i(VDD) from=1u to=3u
    end
    if $r = 01
      tran 0.8n 7.2u
      meas tran iavg avg i(VDD) from=2u to=6u
    end
    if $r = 00
      tran 1.6n 14.4u
      meas tran iavg avg i(VDD) from=4u to=12u
    end
    meas tran t3 trig v(clk) val=1.65 rise=2 targ v(clk) val=1.65 rise=5
    meas tran th trig v(clk) val=1.65 rise=3 targ v(clk) val=1.65 fall=3
    let f = 3e-6/t3
    let duty = 3*th/t3
    let iua = -1e6*iavg
    echo RESULT AVDD $vdd RANGE $r f_MHz $&f duty $&duty I_AVDD_uA $&iua
  end
end
.endc
"}
C {lab_pin.sym} -120 60 0 0 {name=l15 sig_type=std_logic lab=TRIM[6:0]}
