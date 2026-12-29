v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
T {Top-level test: shutdown current, all four ranges, then the trim codes} -640 -330 0 0 0.4 0.4 {}
T {Expect at code 42: 4, 2, 1 and 0.5 MHz, duty 0.50. Off: below 1 uA.
Ideal here: only the supplies, the 1 uA from the harness and the logic inputs.} -640 -295 0 0 0.3 0.3 {}
C {clkgen/clkgen.sym} 60 0 0 0 {name=x1}
C {lab_pin.sym} 20 -100 0 0 {name=l1 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} 100 -100 0 1 {name=l2 sig_type=std_logic lab=DVDD}
C {gnd.sym} 20 100 0 0 {name=g1 lab=0}
C {gnd.sym} 100 100 0 0 {name=g2 lab=0}
C {lab_pin.sym} -80 -40 0 0 {name=l3 sig_type=std_logic lab=EN}
C {lab_pin.sym} -80 -20 0 0 {name=l4 sig_type=std_logic lab=RANGE[1:0]}
C {lab_pin.sym} -80 0 0 0 {name=l5 sig_type=std_logic lab=TRIM[6:0]}
C {lab_pin.sym} -80 40 0 0 {name=l6 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} 200 -40 0 1 {name=l7 sig_type=std_logic lab=CLK}
C {lab_pin.sym} 200 -20 0 1 {name=l8 sig_type=std_logic lab=CLK_PAD}
C {lab_pin.sym} 200 0 0 1 {name=l9 sig_type=std_logic lab=CLK_DIV}
C {lab_pin.sym} 200 40 0 1 {name=l10 sig_type=std_logic lab=VREF_MON}
C {vsource.sym} -620 -160 0 0 {name=VDD value=3.3 savecurrent=false}
C {lab_pin.sym} -620 -190 0 0 {name=l11 sig_type=std_logic lab=AVDD}
C {gnd.sym} -620 -130 0 0 {name=g3 lab=0}
C {vsource.sym} -500 -160 0 0 {name=VDDD value=1.8 savecurrent=false}
C {lab_pin.sym} -500 -190 0 0 {name=l12 sig_type=std_logic lab=DVDD}
C {gnd.sym} -500 -130 0 0 {name=g4 lab=0}
C {isource.sym} -380 -160 0 0 {name=IBIAS value=1u}
C {gnd.sym} -380 -190 2 0 {name=g5 lab=0}
C {lab_pin.sym} -380 -130 0 0 {name=l13 sig_type=std_logic lab=IBIAS}
C {vsource.sym} -620 20 0 0 {name=VEN value="pwl(0 0 100n 0 101n 1.8)" savecurrent=false}
C {lab_pin.sym} -620 -10 0 0 {name=l14 sig_type=std_logic lab=EN}
C {gnd.sym} -620 50 0 0 {name=g6 lab=0}
C {vsource.sym} -440 20 0 0 {name=VR1 value=1.8 savecurrent=false}
C {lab_pin.sym} -440 -10 0 0 {name=l15 sig_type=std_logic lab=RANGE[1]}
C {gnd.sym} -440 50 0 0 {name=g7 lab=0}
C {vsource.sym} -320 20 0 0 {name=VR0 value=1.8 savecurrent=false}
C {lab_pin.sym} -320 -10 0 0 {name=l16 sig_type=std_logic lab=RANGE[0]}
C {gnd.sym} -320 50 0 0 {name=g8 lab=0}
C {capa.sym} 380 -10 0 0 {name=CL1 m=1 value=100f}
C {lab_pin.sym} 380 -40 0 0 {name=l17 sig_type=std_logic lab=CLK}
C {gnd.sym} 380 20 0 0 {name=g9 lab=0}
C {capa.sym} 520 -10 0 0 {name=CL2 m=1 value=1p}
C {lab_pin.sym} 520 -40 0 0 {name=l18 sig_type=std_logic lab=CLK_PAD}
C {gnd.sym} 520 20 0 0 {name=g10 lab=0}
C {capa.sym} 660 -10 0 0 {name=CL3 m=1 value=100f}
C {lab_pin.sym} 660 -40 0 0 {name=l19 sig_type=std_logic lab=CLK_DIV}
C {gnd.sym} 660 20 0 0 {name=g11 lab=0}
C {sky130_fd_pr/corner.sym} -620 140 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code_shown.sym} -440 140 0 0 {name=SIM only_toplevel=true value="
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice
.include /foss/pdks/sky130A/libs.ref/sky130_fd_sc_hd/spice/sky130_fd_sc_hd.spice
* The trim code is one voltage (42 V = code 42). These lines split it into 7 bits.
VCODE code 0 42
B0 TRIM[0] 0 V = 1.8*(floor((v(code)+0.5)/1)  - 2*floor((v(code)+0.5)/2))
B1 TRIM[1] 0 V = 1.8*(floor((v(code)+0.5)/2)  - 2*floor((v(code)+0.5)/4))
B2 TRIM[2] 0 V = 1.8*(floor((v(code)+0.5)/4)  - 2*floor((v(code)+0.5)/8))
B3 TRIM[3] 0 V = 1.8*(floor((v(code)+0.5)/8)  - 2*floor((v(code)+0.5)/16))
B4 TRIM[4] 0 V = 1.8*(floor((v(code)+0.5)/16) - 2*floor((v(code)+0.5)/32))
B5 TRIM[5] 0 V = 1.8*(floor((v(code)+0.5)/32) - 2*floor((v(code)+0.5)/64))
B6 TRIM[6] 0 V = 1.8*(floor((v(code)+0.5)/64) - 2*floor((v(code)+0.5)/128))
* Start with the VREF capacitor already charged, so each run is short.
.ic v(vref_mon)=1.2
* CLK_DIV is tested in tb_div256. To watch it here, use steps of 0.2 ns or less, or the flip-flops miscount.
.control
save v(clk) v(clk_pad) v(clk_div) v(vref_mon) i(VDD) i(VDDD)

* 1. Switched off
op
let ia = -1e6*i(VDD)
let id = -1e6*i(VDDD)
echo RESULT off: AVDD $&ia uA, DVDD $&id uA

* 2. Four ranges at code 42
foreach r 11 10 01 00
  alter VR1 dc = 0
  alter VR0 dc = 0
  if $r > 9
    alter VR1 dc = 1.8
  end
  if ( $r = 11 ) | ( $r = 01 )
    alter VR0 dc = 1.8
  end
  if $r = 11
    tran 0.2n 2.2u
    meas tran iavg avg i(VDD) from=1u to=2u
  end
  if $r = 10
    tran 0.4n 4.2u
    meas tran iavg avg i(VDD) from=2u to=4u
  end
  if $r = 01
    tran 0.8n 8.2u
    meas tran iavg avg i(VDD) from=4u to=8u
  end
  if $r = 00
    tran 1.6n 16.2u
    meas tran iavg avg i(VDD) from=8u to=16u
  end
  meas tran t3 trig v(clk) val=0.9 rise=3 targ v(clk) val=0.9 rise=6
  meas tran th trig v(clk) val=0.9 rise=4 targ v(clk) val=0.9 fall=4
  let f = 3e-6/t3
  let duty = 3*th/t3
  let iua = -1e6*iavg
  echo RESULT range $r code 42: $&f MHz, duty $&duty, AVDD $&iua uA
end

* 3. Trim codes in the 4 MHz range
alter VR1 dc = 1.8
alter VR0 dc = 1.8
foreach c 0 63 64 127
  alter VCODE dc = $c
  tran 0.2n 3u
  meas tran t3 trig v(clk) val=0.9 rise=3 targ v(clk) val=0.9 rise=6
  let f = 3e-6/t3
  echo RESULT range 11 code $c: $&f MHz
end
.endc
"}
