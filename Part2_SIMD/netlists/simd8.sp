* SIMD8_REG (SIMD adder), BASE8_REG (baseline 8-bit adder), CGATE (carry-gating cell)
.include ./cells.sp
.subckt SIMD8_REG a0_d a1_d a2_d a3_d a4_d a5_d a6_d a7_d b0_d b1_d b2_d b3_d b4_d b5_d b6_d b7_d c0_d mode clk_s s0q s1q s2q s3q s4q s5q s6q s7q c8q c4q vdd gnd
XFFa0 a0_d clk a0 ab0 vdd gnd DFF_IN
XFFa1 a1_d clk a1 ab1 vdd gnd DFF_IN
XFFa2 a2_d clk a2 ab2 vdd gnd DFF_IN
XFFa3 a3_d clk a3 ab3 vdd gnd DFF_IN
XFFa4 a4_d clk a4 ab4 vdd gnd DFF_IN
XFFa5 a5_d clk a5 ab5 vdd gnd DFF_IN
XFFa6 a6_d clk a6 ab6 vdd gnd DFF_IN
XFFa7 a7_d clk a7 ab7 vdd gnd DFF_IN
XFFb0 b0_d clk b0 bb0 vdd gnd DFF_IN
XFFb1 b1_d clk b1 bb1 vdd gnd DFF_IN
XFFb2 b2_d clk b2 bb2 vdd gnd DFF_IN
XFFb3 b3_d clk b3 bb3 vdd gnd DFF_IN
XFFb4 b4_d clk b4 bb4 vdd gnd DFF_IN
XFFb5 b5_d clk b5 bb5 vdd gnd DFF_IN
XFFb6 b6_d clk b6 bb6 vdd gnd DFF_IN
XFFb7 b7_d clk b7 bb7 vdd gnd DFF_IN
XFFc0 c0_d clk c0 c0b vdd gnd DFF_IN
XL0_gb0 a0 b0 L0_gb0 vdd gnd NAND2_X2
XL0_tb0 a0 b0 L0_tb0 vdd gnd NOR2_X2
XL0_p0 a0 b0 ab0 bb0 L0_p0 vdd gnd XOR2
XL0_pb0 L0_p0 L0_pb0 vdd gnd INV1_X1_5
XL0_gb1 a1 b1 L0_gb1 vdd gnd NAND2_X1_5
XL0_tb1 a1 b1 L0_tb1 vdd gnd NOR2_X4
XL0_p1 a1 b1 ab1 bb1 L0_p1 vdd gnd XOR2
XL0_pb1 L0_p1 L0_pb1 vdd gnd INV1
XL0_gb2 a2 b2 L0_gb2 vdd gnd NAND2_X2
XL0_tb2 a2 b2 L0_tb2 vdd gnd NOR2_X2
XL0_p2 a2 b2 ab2 bb2 L0_p2 vdd gnd XOR2
XL0_pb2 L0_p2 L0_pb2 vdd gnd INV1
XL0_gb3 a3 b3 L0_gb3 vdd gnd NAND2
XL0_tb3 a3 b3 L0_tb3 vdd gnd NOR2_X2
XL0_p3 a3 b3 ab3 bb3 L0_p3 vdd gnd XOR2
XL0_pb3 L0_p3 L0_pb3 vdd gnd INV1
XL0_G10 L0_tb1 L0_gb0 L0_gb1 L0_G10 vdd gnd OAI21_X2_5
XL0_T10 L0_tb1 L0_tb0 L0_T10 vdd gnd NOR2_X3
XL0_G32 L0_tb3 L0_gb2 L0_gb3 L0_G32 vdd gnd OAI21
XL0_T32 L0_tb3 L0_tb2 L0_T32 vdd gnd NOR2_X2
XL0_g2 L0_gb2 L0_g2 vdd gnd INV1_X2
XL0_t2 L0_tb2 L0_t2 vdd gnd INV1_X2
XL0_G20b L0_t2 L0_G10 L0_g2 L0_G20b vdd gnd AOI21_X2_5
XL0_T20b L0_t2 L0_T10 L0_T20b vdd gnd NAND2_X2
XL0_G30b L0_T32 L0_G10 L0_G32 L0_G30b vdd gnd AOI21_X1_5
XL0_T30b L0_T32 L0_T10 L0_T30b vdd gnd NAND2_X1_5
XL0_c1 L0_tb0 c0b L0_gb0 L0_c1 vdd gnd OAI21
XL0_c2b L0_T10 c0 L0_G10 L0_c2b vdd gnd AOI21_X2
XL0_c3 L0_T20b c0b L0_G20b L0_c3 vdd gnd OAI21_X2_5
XL0_c4 L0_T30b c0b L0_G30b cmid vdd gnd OAI21_X1_5
XL0_s0 L0_p0 L0_pb0 c0 s0 vdd gnd TGX6_X1_5
XL0_s1 L0_p1 L0_pb1 L0_c1 s1 vdd gnd TGX6_X1_5
XL0_s2 L0_pb2 L0_p2 L0_c2b s2 vdd gnd TGX6
XL0_s3 L0_p3 L0_pb3 L0_c3 s3 vdd gnd TGX6_X2
XL1_gb0 a4 b4 L1_gb0 vdd gnd NAND2_X1_5
XL1_tb0 a4 b4 L1_tb0 vdd gnd NOR2_X2_5
XL1_p0 a4 b4 ab4 bb4 L1_p0 vdd gnd XOR2
XL1_pb0 L1_p0 L1_pb0 vdd gnd INV1_X1_5
XL1_gb1 a5 b5 L1_gb1 vdd gnd NAND2_X1_5
XL1_tb1 a5 b5 L1_tb1 vdd gnd NOR2_X4
XL1_p1 a5 b5 ab5 bb5 L1_p1 vdd gnd XOR2
XL1_pb1 L1_p1 L1_pb1 vdd gnd INV1
XL1_gb2 a6 b6 L1_gb2 vdd gnd NAND2_X2
XL1_tb2 a6 b6 L1_tb2 vdd gnd NOR2_X2
XL1_p2 a6 b6 ab6 bb6 L1_p2 vdd gnd XOR2
XL1_pb2 L1_p2 L1_pb2 vdd gnd INV1
XL1_gb3 a7 b7 L1_gb3 vdd gnd NAND2
XL1_tb3 a7 b7 L1_tb3 vdd gnd NOR2_X1_5
XL1_p3 a7 b7 ab7 bb7 L1_p3 vdd gnd XOR2
XL1_pb3 L1_p3 L1_pb3 vdd gnd INV1
XL1_G10 L1_tb1 L1_gb0 L1_gb1 L1_G10 vdd gnd OAI21_X2_5
XL1_T10 L1_tb1 L1_tb0 L1_T10 vdd gnd NOR2_X3
XL1_G32 L1_tb3 L1_gb2 L1_gb3 L1_G32 vdd gnd OAI21
XL1_T32 L1_tb3 L1_tb2 L1_T32 vdd gnd NOR2
XL1_g2 L1_gb2 L1_g2 vdd gnd INV1_X2
XL1_t2 L1_tb2 L1_t2 vdd gnd INV1_X2
XL1_G20b L1_t2 L1_G10 L1_g2 L1_G20b vdd gnd AOI21_X2_5
XL1_T20b L1_t2 L1_T10 L1_T20b vdd gnd NAND2_X2
XL1_G30b L1_T32 L1_G10 L1_G32 L1_G30b vdd gnd AOI21
XL1_T30b L1_T32 L1_T10 L1_T30b vdd gnd NAND2
XL1_c1 L1_tb0 cin1b L1_gb0 L1_c1 vdd gnd OAI21_X1_5
XL1_c2b L1_T10 cin1 L1_G10 L1_c2b vdd gnd AOI21_X2
XL1_c3 L1_T20b cin1b L1_G20b L1_c3 vdd gnd OAI21_X2_5
XL1_c4 L1_T30b cin1b L1_G30b c8 vdd gnd OAI21_X1_5
XL1_s0 L1_p0 L1_pb0 cin1 s4 vdd gnd TGX6
XL1_s1 L1_p1 L1_pb1 L1_c1 s5 vdd gnd TGX6_X1_5
XL1_s2 L1_pb2 L1_p2 L1_c2b s6 vdd gnd TGX6
XL1_s3 L1_p3 L1_pb3 L1_c3 s7 vdd gnd TGX6_X2
XGm mode modeb vdd gnd INV1
XGn modeb cmid cin1b vdd gnd NAND2_X2_5
XGt cmid mode modeb cin1 vdd gnd TGG
XLs0 s0 sl0 vdd gnd INVL
XFFs0 s0 clk s0q s0qb vdd gnd DFF_OUT
XLs1 s1 sl1 vdd gnd INVL
XFFs1 s1 clk s1q s1qb vdd gnd DFF_OUT
XLs2 s2 sl2 vdd gnd INVL
XFFs2 s2 clk s2q s2qb vdd gnd DFF_OUT
XLs3 s3 sl3 vdd gnd INVL
XFFs3 s3 clk s3q s3qb vdd gnd DFF_OUT
XLs4 s4 sl4 vdd gnd INVL
XFFs4 s4 clk s4q s4qb vdd gnd DFF_OUT
XLs5 s5 sl5 vdd gnd INVL
XFFs5 s5 clk s5q s5qb vdd gnd DFF_OUT
XLs6 s6 sl6 vdd gnd INVL
XFFs6 s6 clk s6q s6qb vdd gnd DFF_OUT
XLs7 s7 sl7 vdd gnd INVL
XFFs7 s7 clk s7q s7qb vdd gnd DFF_OUT
XFFc8 c8 clk c8q c8qb vdd gnd DFF_OUT
XFFc4 cmid clk c4q c4qb vdd gnd DFF_OUT
Xcb1 clk_s clk_m vdd gnd INV4_X1_75
Xcb2 clk_m clk vdd gnd INV8_X4_5
.ends

.subckt BASE8_REG a0_d a1_d a2_d a3_d a4_d a5_d a6_d a7_d b0_d b1_d b2_d b3_d b4_d b5_d b6_d b7_d c0_d clk_s s0q s1q s2q s3q s4q s5q s6q s7q c8q vdd gnd
XFFa0 a0_d clk a0 ab0 vdd gnd DFF_IN_BASE
XFFa1 a1_d clk a1 ab1 vdd gnd DFF_IN_BASE
XFFa2 a2_d clk a2 ab2 vdd gnd DFF_IN_BASE
XFFa3 a3_d clk a3 ab3 vdd gnd DFF_IN_BASE
XFFa4 a4_d clk a4 ab4 vdd gnd DFF_IN_BASE
XFFa5 a5_d clk a5 ab5 vdd gnd DFF_IN_BASE
XFFa6 a6_d clk a6 ab6 vdd gnd DFF_IN_BASE
XFFa7 a7_d clk a7 ab7 vdd gnd DFF_IN_BASE
XFFb0 b0_d clk b0 bb0 vdd gnd DFF_IN_BASE
XFFb1 b1_d clk b1 bb1 vdd gnd DFF_IN_BASE
XFFb2 b2_d clk b2 bb2 vdd gnd DFF_IN_BASE
XFFb3 b3_d clk b3 bb3 vdd gnd DFF_IN_BASE
XFFb4 b4_d clk b4 bb4 vdd gnd DFF_IN_BASE
XFFb5 b5_d clk b5 bb5 vdd gnd DFF_IN_BASE
XFFb6 b6_d clk b6 bb6 vdd gnd DFF_IN_BASE
XFFb7 b7_d clk b7 bb7 vdd gnd DFF_IN_BASE
XFFc0 c0_d clk c0 c0b vdd gnd DFF_IN_BASE
XL0_gb0 a0 b0 L0_gb0 vdd gnd NAND2_X2
XL0_tb0 a0 b0 L0_tb0 vdd gnd NOR2_X2
XL0_p0 a0 b0 ab0 bb0 L0_p0 vdd gnd XOR2
XL0_pb0 L0_p0 L0_pb0 vdd gnd INV1_X1_5
XL0_gb1 a1 b1 L0_gb1 vdd gnd NAND2_X1_5
XL0_tb1 a1 b1 L0_tb1 vdd gnd NOR2_X4
XL0_p1 a1 b1 ab1 bb1 L0_p1 vdd gnd XOR2
XL0_pb1 L0_p1 L0_pb1 vdd gnd INV1
XL0_gb2 a2 b2 L0_gb2 vdd gnd NAND2_X2
XL0_tb2 a2 b2 L0_tb2 vdd gnd NOR2_X2
XL0_p2 a2 b2 ab2 bb2 L0_p2 vdd gnd XOR2
XL0_pb2 L0_p2 L0_pb2 vdd gnd INV1
XL0_gb3 a3 b3 L0_gb3 vdd gnd NAND2
XL0_tb3 a3 b3 L0_tb3 vdd gnd NOR2_X2
XL0_p3 a3 b3 ab3 bb3 L0_p3 vdd gnd XOR2
XL0_pb3 L0_p3 L0_pb3 vdd gnd INV1
XL0_G10 L0_tb1 L0_gb0 L0_gb1 L0_G10 vdd gnd OAI21_X3
XL0_T10 L0_tb1 L0_tb0 L0_T10 vdd gnd NOR2_X3
XL0_G32 L0_tb3 L0_gb2 L0_gb3 L0_G32 vdd gnd OAI21_X1_5
XL0_T32 L0_tb3 L0_tb2 L0_T32 vdd gnd NOR2_X1_5
XL0_g2 L0_gb2 L0_g2 vdd gnd INV1_X1_5
XL0_t2 L0_tb2 L0_t2 vdd gnd INV1_X2
XL0_G20b L0_t2 L0_G10 L0_g2 L0_G20b vdd gnd AOI21_X2_5
XL0_T20b L0_t2 L0_T10 L0_T20b vdd gnd NAND2_X2
XL0_G30b L0_T32 L0_G10 L0_G32 L0_G30b vdd gnd AOI21_X1_5
XL0_T30b L0_T32 L0_T10 L0_T30b vdd gnd NAND2_X1_5
XL0_c1 L0_tb0 c0b L0_gb0 L0_c1 vdd gnd OAI21
XL0_c2b L0_T10 c0 L0_G10 L0_c2b vdd gnd AOI21_X2
XL0_c3 L0_T20b c0b L0_G20b L0_c3 vdd gnd OAI21_X2_5
XL0_c4 L0_T30b c0b L0_G30b cmid vdd gnd OAI21_X2
XL0_s0 L0_p0 L0_pb0 c0 s0 vdd gnd TGX6_X1_5
XL0_s1 L0_p1 L0_pb1 L0_c1 s1 vdd gnd TGX6_X1_5
XL0_s2 L0_pb2 L0_p2 L0_c2b s2 vdd gnd TGX6
XL0_s3 L0_p3 L0_pb3 L0_c3 s3 vdd gnd TGX6_X2
XL1_gb0 a4 b4 L1_gb0 vdd gnd NAND2_X1_5
XL1_tb0 a4 b4 L1_tb0 vdd gnd NOR2_X2_5
XL1_p0 a4 b4 ab4 bb4 L1_p0 vdd gnd XOR2
XL1_pb0 L1_p0 L1_pb0 vdd gnd INV1_X1_5
XL1_gb1 a5 b5 L1_gb1 vdd gnd NAND2_X1_5
XL1_tb1 a5 b5 L1_tb1 vdd gnd NOR2_X4
XL1_p1 a5 b5 ab5 bb5 L1_p1 vdd gnd XOR2
XL1_pb1 L1_p1 L1_pb1 vdd gnd INV1
XL1_gb2 a6 b6 L1_gb2 vdd gnd NAND2_X2
XL1_tb2 a6 b6 L1_tb2 vdd gnd NOR2_X2
XL1_p2 a6 b6 ab6 bb6 L1_p2 vdd gnd XOR2
XL1_pb2 L1_p2 L1_pb2 vdd gnd INV1
XL1_gb3 a7 b7 L1_gb3 vdd gnd NAND2
XL1_tb3 a7 b7 L1_tb3 vdd gnd NOR2_X1_5
XL1_p3 a7 b7 ab7 bb7 L1_p3 vdd gnd XOR2
XL1_pb3 L1_p3 L1_pb3 vdd gnd INV1
XL1_G10 L1_tb1 L1_gb0 L1_gb1 L1_G10 vdd gnd OAI21_X2_5
XL1_T10 L1_tb1 L1_tb0 L1_T10 vdd gnd NOR2_X3
XL1_G32 L1_tb3 L1_gb2 L1_gb3 L1_G32 vdd gnd OAI21
XL1_T32 L1_tb3 L1_tb2 L1_T32 vdd gnd NOR2
XL1_g2 L1_gb2 L1_g2 vdd gnd INV1_X2
XL1_t2 L1_tb2 L1_t2 vdd gnd INV1_X2
XL1_G20b L1_t2 L1_G10 L1_g2 L1_G20b vdd gnd AOI21_X3
XL1_T20b L1_t2 L1_T10 L1_T20b vdd gnd NAND2_X2
XL1_G30b L1_T32 L1_G10 L1_G32 L1_G30b vdd gnd AOI21
XL1_T30b L1_T32 L1_T10 L1_T30b vdd gnd NAND2
XL1_c1 L1_tb0 cin1b L1_gb0 L1_c1 vdd gnd OAI21_X2
XL1_c2b L1_T10 cmid L1_G10 L1_c2b vdd gnd AOI21_X1_5
XL1_c3 L1_T20b cin1b L1_G20b L1_c3 vdd gnd OAI21_X2
XL1_c4 L1_T30b cin1b L1_G30b c8 vdd gnd OAI21
XL1_s0 L1_p0 L1_pb0 cmid s4 vdd gnd TGX6
XL1_s1 L1_p1 L1_pb1 L1_c1 s5 vdd gnd TGX6_X2
XL1_s2 L1_pb2 L1_p2 L1_c2b s6 vdd gnd TGX6
XL1_s3 L1_p3 L1_pb3 L1_c3 s7 vdd gnd TGX6_X2
XGi cmid cin1b vdd gnd INV1_X2
XLs0 s0 sl0 vdd gnd INVL
XFFs0 s0 clk s0q s0qb vdd gnd DFF_OUT_BASE
XLs1 s1 sl1 vdd gnd INVL
XFFs1 s1 clk s1q s1qb vdd gnd DFF_OUT_BASE
XLs2 s2 sl2 vdd gnd INVL
XFFs2 s2 clk s2q s2qb vdd gnd DFF_OUT_BASE
XLs3 s3 sl3 vdd gnd INVL
XFFs3 s3 clk s3q s3qb vdd gnd DFF_OUT_BASE
XLs4 s4 sl4 vdd gnd INVL
XFFs4 s4 clk s4q s4qb vdd gnd DFF_OUT_BASE
XLs5 s5 sl5 vdd gnd INVL
XFFs5 s5 clk s5q s5qb vdd gnd DFF_OUT_BASE
XLs6 s6 sl6 vdd gnd INVL
XFFs6 s6 clk s6q s6qb vdd gnd DFF_OUT_BASE
XLs7 s7 sl7 vdd gnd INVL
XFFs7 s7 clk s7q s7qb vdd gnd DFF_OUT_BASE
XFFc8 c8 clk c8q c8qb vdd gnd DFF_OUT_BASE
Xcb1 clk_s clk_m vdd gnd INV4_X2
Xcb2 clk_m clk vdd gnd INV8_X5_5
.ends

.subckt CGATE C MODE CIN CINB vdd gnd
XGm MODE MODEB vdd gnd INV1
XGn MODEB C CINB vdd gnd NAND2_X2_5
XGt C MODE MODEB CIN vdd gnd TGG
.ends
