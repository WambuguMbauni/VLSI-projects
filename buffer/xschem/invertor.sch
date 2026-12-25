v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -1765 -1210 -1765 -1170 {lab=Y}
N -1835 -1140 -1805 -1140 {lab=A}
N -1835 -1240 -1835 -1140 {lab=A}
N -1835 -1240 -1805 -1240 {lab=A}
N -1765 -1110 -1765 -1090 {lab=VN}
N -1765 -1300 -1765 -1270 {lab=VP}
N -1885 -1190 -1835 -1190 {lab=A}
N -1765 -1190 -1725 -1190 {lab=Y}
C {nfet_01v8_3pin.sym} -1785 -1140 0 0 {name=M1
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
C {pfet_01v8_3pin.sym} -1785 -1240 0 0 {name=M2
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
C {ipin.sym} -1885 -1190 0 0 {name=p1 lab=A}
C {opin.sym} -1725 -1190 0 0 {name=p5 lab=Y}
C {iopin.sym} -1765 -1300 3 0 {name=p3 lab=VP}
C {iopin.sym} -1765 -1090 1 0 {name=p2 lab=VN}
