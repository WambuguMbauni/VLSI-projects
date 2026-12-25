v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 475 -475 1275 -75 {flags=graph
y1=-0.6584
y2=2.4736
ypos1=0
ypos2=2
divy=5f
subdivy=1
unity=1
x1=2.3404555e-09
x2=2.2001255e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="vin
x1.net1"
color="9 11"
dataset=-1
unitx=1
logx=0
logy=0
smz0=50
rainbow=0}
B 2 447.5 -935 1247.5 -535 {flags=graph
y1=-1.1782115
y2=3.0398745
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=2.3404555e-09
x2=2.2001255e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="vin
vout"
color="11 10"
dataset=-1
unitx=1
logx=0
logy=0
smz0=50}
N 30 -420 30 -410 {lab=VDD}
N 30 -350 30 -340 {lab=0}
N 30 -210 30 -200 {lab=0}
N 180 -360 180 -350 {lab=VDD}
N 180 -290 180 -280 {lab=0}
N 30 -290 30 -270 {lab=Vin}
N 140 -320 160 -320 {lab=Vin}
N 210 -320 230 -320 {lab=Vout}
C {sky130_fd_pr/corner.sym} 290 -410 0 0 {name=CORNER only_toplevel=false corner=tt}
C {vdd.sym} 30 -420 0 0 {name=l1 lab=VDD}
C {vsource.sym} 30 -380 0 0 {name=V1 value=1.8 savecurrent=false}
C {gnd.sym} 30 -340 0 0 {name=l3 lab=0}
C {vsource.sym} 30 -240 0 0 {name=Vin value="pulse(0 1.8 1n 1n 1n 4ns 10ns)" savecurrent=false}
C {gnd.sym} 30 -200 0 0 {name=l4 lab=0}
C {gnd.sym} 180 -280 0 0 {name=l5 lab=0}
C {vdd.sym} 180 -360 0 0 {name=l2 lab=VDD}
C {lab_pin.sym} 30 -290 0 1 {name=p1 sig_type=std_logic lab=Vin}
C {lab_pin.sym} 140 -320 0 0 {name=p2 sig_type=std_logic lab=Vin}
C {lab_pin.sym} 230 -320 0 1 {name=p3 sig_type=std_logic lab=Vout}
C {code_shown.sym} 0 -630 0 0 {name=spice only_toplevel=false value=".dc Vin 0 1.8 0.001
.tran 0.01n 50n
.save all"}
C {code_shown.sym} 10 -500 0 0 {name=inc only_toplevel=false value="tcleval(.include [file dirname [xschem get schname]]/../netlist/buffer_layout.spice)"
 }
C {buffer_pl.sym} 130 -320 0 0 {name=X2}
