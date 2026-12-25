v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
B 2 10 -400 810 0 {flags=graph
y1=-1.52e-05
y2=3.7999976e-06
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=1e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node=i(vdd)
color=7
dataset=-1
unitx=1
logx=0
logy=0
smz0=50}
B 2 20 -840 820 -440 {flags=graph
y1=-1.9e-05
y2=1.8
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=1e-08
divx=5
subdivx=1
xlabmag=1.0
ylabmag=1.0
legendmag=1.0
node="vin
vout
i(vdd)"
color="4 10 9"
dataset=-1
unitx=1
logx=0
logy=0
smz0=50}
N -420 -260 -420 -220 {lab=vout}
N -490 -190 -460 -190 {lab=vin}
N -490 -290 -490 -190 {lab=vin}
N -490 -290 -460 -290 {lab=vin}
N -420 -160 -420 -140 {lab=0}
N -420 -350 -420 -320 {lab=VDD}
N -540 -240 -490 -240 {lab=vin}
N -420 -240 -380 -240 {lab=vout}
N -630 -310 -630 -300 {lab=0}
N -630 -380 -630 -370 {lab=VDD}
N -630 -135 -630 -125 {lab=0}
N -630 -205 -630 -195 {lab=vin}
N -630 -225 -630 -205 {lab=vin}
C {nfet_01v8_3pin.sym} -440 -190 0 0 {name=M1
W=1
L=0.15
nf=1 
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {pfet_01v8_3pin.sym} -440 -290 0 0 {name=M2
W=1
L=0.15
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {gnd.sym} -420 -140 0 0 {name=l1 lab=0}
C {vdd.sym} -420 -350 0 0 {name=l2 lab=VDD}
C {vsource.sym} -630 -340 0 0 {name=vdd value=1.8 savecurrent=false}
C {vdd.sym} -630 -380 0 0 {name=l3 lab=VDD}
C {gnd.sym} -630 -300 0 0 {name=l4 lab=0}
C {vsource.sym} -630 -165 0 0 {name=vin value="pulse (0 1.8 1ns 1ns 1ns 4ns 10ns)" savecurrent=false}
C {gnd.sym} -630 -125 0 0 {name=vin2 lab=0
value=0}
C {lab_pin.sym} -630 -225 0 0 {name=p1 sig_type=std_logic lab=vin}
C {sky130_fd_pr/corner.sym} -350 -420 0 0 {name=CORNER only_toplevel=false corner=tt}
C {code_shown.sym} -330 -220 0 0 {name=spice only_toplevel=false value= "
.tran 0.01n 10ns
.save all
"}
C {lab_pin.sym} -540 -240 0 0 {name=p2 sig_type=std_logic lab=vin}
C {lab_pin.sym} -380 -240 0 1 {name=p3 sig_type=std_logic lab=vout}
