* 4-bit CLA adder core (P/G, carry look-ahead, sum)
.include ./cells.sp
.subckt CLA4S a0 a1 a2 a3 ab0 ab1 ab2 ab3 b0 b1 b2 b3 bb0 bb1 bb2 bb3 c0 c0b s0 s1 s2 s3 c4 vdd gnd
Xgb0 a0 b0 gb0 vdd gnd NAND2_X1_5
Xtb0 a0 b0 tb0 vdd gnd NOR2_X2_5
Xp0 a0 b0 ab0 bb0 p0 vdd gnd XOR2
Xpb0 p0 pb0 vdd gnd INV1_X1_5
Xgb1 a1 b1 gb1 vdd gnd NAND2_X1_5
Xtb1 a1 b1 tb1 vdd gnd NOR2_X4
Xp1 a1 b1 ab1 bb1 p1 vdd gnd XOR2
Xpb1 p1 pb1 vdd gnd INV1
Xgb2 a2 b2 gb2 vdd gnd NAND2_X2
Xtb2 a2 b2 tb2 vdd gnd NOR2_X2
Xp2 a2 b2 ab2 bb2 p2 vdd gnd XOR2
Xpb2 p2 pb2 vdd gnd INV1
Xgb3 a3 b3 gb3 vdd gnd NAND2
Xtb3 a3 b3 tb3 vdd gnd NOR2_X1_5
Xp3 a3 b3 ab3 bb3 p3 vdd gnd XOR2
Xpb3 p3 pb3 vdd gnd INV1
XG10 tb1 gb0 gb1 G10 vdd gnd OAI21_X2_5
XT10 tb1 tb0 T10 vdd gnd NOR2_X3
XG32 tb3 gb2 gb3 G32 vdd gnd OAI21
XT32 tb3 tb2 T32 vdd gnd NOR2
Xg2 gb2 g2 vdd gnd INV1_X2
Xt2 tb2 t2 vdd gnd INV1_X2
XG20b t2 G10 g2 G20b vdd gnd AOI21_X2_5
XT20b t2 T10 T20b vdd gnd NAND2_X2
XG30b T32 G10 G32 G30b vdd gnd AOI21
XT30b T32 T10 T30b vdd gnd NAND2
Xc1 tb0 c0b gb0 c1 vdd gnd OAI21
Xc2b T10 c0 G10 c2b vdd gnd AOI21_X2
Xc3 T20b c0b G20b c3 vdd gnd OAI21_X2_5
Xc4 T30b c0b G30b c4 vdd gnd OAI21_X1_5
Xs0 p0 pb0 c0 s0 vdd gnd TGX6_X1_5
Xs1 p1 pb1 c1 s1 vdd gnd TGX6_X1_5
Xs2 pb2 p2 c2b s2 vdd gnd TGX6
Xs3 p3 pb3 c3 s3 vdd gnd TGX6_X2
.ends
