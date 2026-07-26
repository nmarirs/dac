v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 80 -820 80 -720 {lab=#net1}
N 20 -820 80 -820 {lab=#net1}
N -70 -720 -30 -720 {lab=#net2}
N -30 -720 -30 -700 {lab=#net2}
N -30 -700 80 -700 {lab=#net2}
N 380 -720 380 -540 {lab=dac_out}
N 250 -540 380 -540 {lab=dac_out}
N 80 -540 190 -540 {lab=#net2}
N 80 -700 80 -540 {lab=#net2}
N 380 -720 410 -720 {lab=dac_out}
C {r2r.sym} -220 -650 0 0 {name=x1}
C {sky130_fd_pr/corner.sym} -1060 -1320 0 0 {name=CORNER only_toplevel=false corner=tt}
C {vsource.sym} 20 -790 0 0 {name=V1 value=0.9 savecurrent=false}
C {gnd.sym} 20 -760 0 0 {name=l1 lab=0}
C {sky130_fd_pr/res_high_po_0p69.sym} 220 -540 3 0 {name=R15
L=0.69*100
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {opin.sym} 410 -720 0 0 {name=p1 lab=dac_out}
C {ipin.sym} -370 -580 0 0 {name=p10 lab=b0
}
C {ipin.sym} -370 -600 0 0 {name=p2 lab=b1
}
C {ipin.sym} -370 -720 0 0 {name=p3 lab=b2
}
C {ipin.sym} -370 -620 0 0 {name=p4 lab=b3
}
C {ipin.sym} -370 -680 0 0 {name=p5 lab=b4
}
C {ipin.sym} -370 -660 0 0 {name=p6 lab=b5
}
C {ipin.sym} -370 -640 0 0 {name=p7 lab=b6
}
C {ipin.sym} -370 -700 0 0 {name=p8 lab=b7
}
C {code_shown.sym} -1370 -1040 0 0 {name=spice simulation only_toplevel=false value="* SKY130 R-2R DAC Loop Testbench

Vb0 b0 0 0V
Vb1 b1 0 0V
Vb2 b2 0 0V
Vb3 b3 0 0V
Vb4 b4 0 0V
Vb5 b5 0 0V
Vb6 b6 0 0V
Vb7 b7 0 0V

Vout out 0 0V

.control
  let index = 0

  while $&index < 256
    let bit0 = (index) % 2
    let bit1 = (floor(index / 2)) % 2
    let bit2 = (floor(index / 4)) % 2
    let bit3 = (floor(index / 8)) % 2
    let bit4 = (floor(index / 16)) % 2
    let bit5 = (floor(index / 32)) % 2
    let bit6 = (floor(index / 64)) % 2
    let bit7 = (floor(index / 128)) % 2

    alter Vb0 = \{bit0 * 1.8\}
    alter Vb1 = \{bit1 * 1.8\}
    alter Vb2 = \{bit2 * 1.8\}
    alter Vb3 = \{bit3 * 1.8\}
    alter Vb4 = \{bit4 * 1.8\}
    alter Vb5 = \{bit5 * 1.8\}
    alter Vb6 = \{bit6 * 1.8\}
    alter Vb7 = \{bit7 * 1.8\}

    op

    let current_out = V(dac_out)

    echo \\"$&index:$&current_out A\\"

    let index = index + 1
  end
.endc"}
C {amp2s.sym} 230 -710 0 0 {name=x2}
C {gnd.sym} 220 -520 0 0 {name=l2 lab=0}
