v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 1830 -280 1840 -280 {lab=#net1}
N 1870 -320 1870 -310 {lab=VP}
N 1790 -320 1870 -320 {lab=VP}
N 1790 -320 1790 -310 {lab=VP}
N 1790 -250 1790 -240 {lab=VN}
N 1790 -240 1870 -240 {lab=VN}
N 1870 -250 1870 -240 {lab=VN}
N 1740 -280 1760 -280 {lab=A}
N 1910 -280 1920 -280 {lab=B}
N 1790 -330 1790 -320 {lab=VP}
N 1790 -240 1790 -230 {lab=VN}
C {invertor.sym} -280 -280 0 0 {name=X1}
C {invertor.sym} -200 -280 0 0 {name=X2}
C {iopin.sym} 1790 -330 3 0 {name=p1 lab=VP}
C {iopin.sym} 1790 -230 1 0 {name=p2 lab=VN}
C {ipin.sym} 1740 -280 0 0 {name=p3 lab=A}
C {opin.sym} 1920 -280 0 0 {name=p4 lab=Y}
