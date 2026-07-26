v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 80 -180 80 -140 {lab=#net1}
N 80 -180 220 -180 {lab=#net1}
N 220 -180 220 -140 {lab=#net1}
N 80 -80 80 -50 {lab=0}
N 220 -80 220 -50 {lab=b0}
N 220 -180 270 -180 {lab=#net1}
N 330 -180 380 -180 {lab=#net2}
N 380 -180 380 -140 {lab=#net2}
N 380 -80 380 -50 {lab=b1}
N 380 -180 430 -180 {lab=#net2}
N 490 -180 540 -180 {lab=#net3}
N 540 -180 540 -140 {lab=#net3}
N 540 -80 540 -50 {lab=b2}
N 540 -180 590 -180 {lab=#net3}
N 650 -180 700 -180 {lab=#net4}
N 700 -180 700 -140 {lab=#net4}
N 700 -80 700 -50 {lab=b3}
N 700 -180 750 -180 {lab=#net4}
N 810 -180 860 -180 {lab=#net5}
N 860 -180 860 -140 {lab=#net5}
N 860 -80 860 -50 {lab=b4}
N 860 -180 910 -180 {lab=#net5}
N 970 -180 1020 -180 {lab=#net6}
N 1020 -180 1020 -140 {lab=#net6}
N 1020 -80 1020 -50 {lab=b5}
N 1020 -180 1070 -180 {lab=#net6}
N 1130 -180 1180 -180 {lab=#net7}
N 1180 -180 1180 -140 {lab=#net7}
N 1180 -80 1180 -50 {lab=b6}
N 1180 -180 1230 -180 {lab=#net7}
N 1290 -180 1340 -180 {lab=out}
N 1340 -180 1340 -140 {lab=out}
N 1340 -80 1340 -50 {lab=b7}
N 1340 -180 1460 -180 {lab=out}
C {gnd.sym} 80 -50 0 0 {name=l1 lab=0}
C {sky130_fd_pr/res_high_po_0p69.sym} 1260 -180 3 0 {name=R15
L=0.69*100
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 1340 -110 0 0 {name=R16
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {gnd.sym} 60 -110 1 0 {name=l2 lab=0}
C {gnd.sym} 200 -110 1 0 {name=l3 lab=0}
C {gnd.sym} 360 -110 1 0 {name=l4 lab=0}
C {gnd.sym} 520 -110 1 0 {name=l5 lab=0}
C {gnd.sym} 680 -110 1 0 {name=l6 lab=0}
C {gnd.sym} 840 -110 1 0 {name=l7 lab=0}
C {gnd.sym} 1000 -110 1 0 {name=l8 lab=0}
C {gnd.sym} 1160 -110 1 0 {name=l9 lab=0}
C {gnd.sym} 1320 -110 1 0 {name=l10 lab=0}
C {code_shown.sym} 80 80 0 0 {name=spice simulation only_toplevel=true value="* SKY130 R-2R DAC Loop Testbench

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

    let current_out = Vout#branch

    echo \\"$&index:$&current_out A\\"

    let index = index + 1
  end
.endc"}
C {sky130_fd_pr/corner.sym} 80 -440 0 0 {name=CORNER only_toplevel=false corner=tt}
C {sky130_fd_pr/res_high_po_0p69.sym} 1180 -110 0 0 {name=R1
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 1020 -110 0 0 {name=R2
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 860 -110 0 0 {name=R4
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 700 -110 0 0 {name=R6
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 540 -110 0 0 {name=R8
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 380 -110 0 0 {name=R10
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 220 -110 0 0 {name=R12
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 80 -110 0 0 {name=R14
L=0.69*200
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 1100 -180 3 0 {name=R3
L=0.69*100
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 940 -180 3 0 {name=R5
L=0.69*100
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 780 -180 3 0 {name=R7
L=0.69*100
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 620 -180 3 0 {name=R9
L=0.69*100
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 460 -180 3 0 {name=R11
L=0.69*100
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_0p69.sym} 300 -180 3 0 {name=R13
L=0.69*100
model=res_high_po_0p69
spiceprefix=X
mult=1}
C {ipin.sym} 220 -50 3 0 {name=p10 lab=b0
}
C {ipin.sym} 380 -50 3 0 {name=p1 lab=b1
}
C {ipin.sym} 540 -50 3 0 {name=p2 lab=b2
}
C {ipin.sym} 700 -50 3 0 {name=p3 lab=b3
}
C {ipin.sym} 860 -50 3 0 {name=p4 lab=b4
}
C {ipin.sym} 1020 -50 3 0 {name=p5 lab=b5
}
C {ipin.sym} 1180 -50 3 0 {name=p6 lab=b6
}
C {ipin.sym} 1340 -50 3 0 {name=p7 lab=b7
}
C {opin.sym} 1460 -180 0 0 {name=p8 lab=out}
C {gnd.sym} 300 -160 0 0 {name=l11 lab=0}
C {gnd.sym} 460 -160 0 0 {name=l12 lab=0}
C {gnd.sym} 620 -160 0 0 {name=l13 lab=0}
C {gnd.sym} 780 -160 0 0 {name=l14 lab=0}
C {gnd.sym} 940 -160 0 0 {name=l15 lab=0}
C {gnd.sym} 1100 -160 0 0 {name=l16 lab=0}
C {gnd.sym} 1260 -160 0 0 {name=l17 lab=0}
