v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 60 -460 60 -450 {lab=VDD}
N 60 -390 60 -380 {lab=0}
N 60 -250 60 -240 {lab=0}
N 210 -400 210 -390 {lab=VDD}
N 210 -330 210 -320 {lab=0}
N 60 -330 60 -310 {lab=Vin}
N 170 -360 190 -360 {lab=Vin}
N 240 -360 260 -360 {lab=Vout}
N 260 -360 280 -360 {lab=Vout}
C {sky130_fd_pr/corner.sym} 380 -440 0 0 {name=CORNER only_toplevel=false corner=tt}
C {vdd.sym} 60 -460 0 0 {name=l1 lab=VDD}
C {vsource.sym} 60 -420 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} 60 -380 0 0 {name=l3 lab=0}
C {vsource.sym} 60 -280 0 0 {name=Vin value="pulse(0 1.8 1n 1n 4ns 10ns)" savecurrent=false}
C {gnd.sym} 60 -240 0 0 {name=l4 lab=0}
C {buffer.sym} 160 -360 0 0 {}
C {gnd.sym} 210 -320 0 0 {name=l5 lab=0}
C {vdd.sym} 210 -400 0 0 {name=l2 lab=VDD}
C {lab_pin.sym} 60 -330 0 1 {name=p1 sig_type=std_logic lab=Vin}
C {lab_pin.sym} 170 -360 0 0 {name=p2 sig_type=std_logic lab=Vin}
C {lab_pin.sym} 280 -360 0 1 {name=p3 sig_type=std_logic lab=Vout}
C {code_shown.sym} 390 -260 0 0 {name=spice only_toplevel=false value=".tran 0.1n 50n
.save all"}
