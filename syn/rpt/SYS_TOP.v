/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Wed Oct  1 01:39:49 2025
/////////////////////////////////////////////////////////////


module ALU_DW_div_uns_0 ( a, b, quotient, remainder, divide_by_0 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   n1, n2, n3, n5, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47,
         n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61,
         n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75,
         n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102,
         n103, n104, n105, n106, n107, n108, n109, n110, n111, n112, n113,
         n114, n115, n116, n117, n118, n119, n120, n121, n122, n123, n124,
         n125, n126, n127, n128, n129, n130, n131, n132, n133, n134, n135,
         n136, n137, n138, n139, n140, n4, n6;

  OAI32X1M U1 ( .A0(n136), .A1(n15), .A2(n125), .B0(n137), .B1(n22), .Y(
        quotient[5]) );
  OAI31X1M U2 ( .A0(n95), .A1(n100), .A2(n21), .B0(n101), .Y(n85) );
  AOI221XLM U3 ( .A0(n9), .A1(b[1]), .B0(n10), .B1(b[0]), .C0(n22), .Y(
        quotient[6]) );
  NOR3X2M U4 ( .A(b[6]), .B(b[7]), .C(b[5]), .Y(n27) );
  OAI211X2M U5 ( .A0(n109), .A1(n110), .B0(n111), .C0(n27), .Y(n95) );
  OAI22X1M U6 ( .A0(n65), .A1(n15), .B0(b[7]), .B1(n66), .Y(quotient[1]) );
  INVX2M U7 ( .A(b[0]), .Y(n21) );
  OAI21X2M U8 ( .A0(n113), .A1(n117), .B0(b[2]), .Y(n129) );
  OAI22X1M U9 ( .A0(n76), .A1(n78), .B0(n98), .B1(n6), .Y(n82) );
  AND2X2M U10 ( .A(n78), .B(n76), .Y(n98) );
  OAI21X2M U11 ( .A0(n89), .A1(n85), .B0(n99), .Y(n78) );
  AO21XLM U12 ( .A0(n85), .A1(n89), .B0(b[1]), .Y(n99) );
  OAI21X2M U13 ( .A0(n122), .A1(n12), .B0(n134), .Y(n117) );
  OAI2BB1X2M U14 ( .A0N(n12), .A1N(n122), .B0(b[1]), .Y(n134) );
  CLKXOR2X2M U15 ( .A(n130), .B(n131), .Y(n113) );
  NOR2X2M U16 ( .A(n132), .B(n10), .Y(n131) );
  NAND2X2M U17 ( .A(n133), .B(quotient[5]), .Y(n130) );
  XNOR2X2M U18 ( .A(b[1]), .B(n11), .Y(n133) );
  OAI2BB1X2M U19 ( .A0N(n61), .A1N(n59), .B0(n83), .Y(n73) );
  OAI21X2M U20 ( .A0(n59), .A1(n61), .B0(n6), .Y(n83) );
  OAI2BB1X2M U21 ( .A0N(n102), .A1N(n100), .B0(n119), .Y(n97) );
  OAI21X2M U22 ( .A0(n100), .A1(n102), .B0(b[1]), .Y(n119) );
  NOR2X2M U23 ( .A(n33), .B(n35), .Y(n65) );
  OAI21X2M U24 ( .A0(n93), .A1(n97), .B0(n118), .Y(n108) );
  OAI2BB1X2M U25 ( .A0N(n97), .A1N(n93), .B0(n6), .Y(n118) );
  INVX2M U26 ( .A(n33), .Y(n3) );
  CLKXOR2X2M U27 ( .A(n84), .B(n85), .Y(n59) );
  NAND2X2M U28 ( .A(n86), .B(quotient[2]), .Y(n84) );
  XNOR2X2M U29 ( .A(b[1]), .B(n13), .Y(n86) );
  NOR3X2M U30 ( .A(quotient[4]), .B(quotient[5]), .C(n125), .Y(n109) );
  XNOR2X2M U31 ( .A(n75), .B(n76), .Y(n63) );
  NAND2X2M U32 ( .A(n77), .B(quotient[2]), .Y(n75) );
  XNOR2X2M U33 ( .A(b[2]), .B(n78), .Y(n77) );
  INVX2M U34 ( .A(n139), .Y(n11) );
  INVX2M U35 ( .A(b[2]), .Y(n6) );
  INVX2M U36 ( .A(n35), .Y(n2) );
  INVX2M U37 ( .A(b[1]), .Y(n4) );
  INVX2M U38 ( .A(n120), .Y(n12) );
  INVX2M U39 ( .A(n89), .Y(n13) );
  INVX2M U40 ( .A(n53), .Y(n14) );
  NOR2BX2M U41 ( .AN(n125), .B(n138), .Y(n137) );
  NAND3X2M U42 ( .A(n18), .B(n17), .C(n138), .Y(n136) );
  OAI32X1M U43 ( .A0(n10), .A1(n139), .A2(n132), .B0(b[1]), .B1(n140), .Y(n138) );
  AO21XLM U44 ( .A0(n100), .A1(quotient[3]), .B0(a[3]), .Y(n101) );
  OAI21X2M U45 ( .A0(n15), .A1(n28), .B0(n26), .Y(quotient[2]) );
  OAI31X1M U46 ( .A0(n115), .A1(n120), .A2(n21), .B0(n121), .Y(n102) );
  OAI21BX1M U47 ( .A0(n12), .A1(n115), .B0N(a[4]), .Y(n121) );
  OAI21X2M U48 ( .A0(n40), .A1(n42), .B0(n72), .Y(n33) );
  OAI2BB1X2M U49 ( .A0N(n42), .A1N(n40), .B0(n17), .Y(n72) );
  OAI31X1M U50 ( .A0(n21), .A1(n53), .A2(n1), .B0(n54), .Y(n51) );
  OAI21BX1M U51 ( .A0(n1), .A1(n14), .B0N(a[1]), .Y(n54) );
  XNOR2X2M U52 ( .A(n102), .B(n103), .Y(n76) );
  NOR2X2M U53 ( .A(n104), .B(n95), .Y(n103) );
  XNOR2X2M U54 ( .A(n100), .B(b[1]), .Y(n104) );
  OAI21X2M U55 ( .A0(n7), .A1(n11), .B0(n135), .Y(n122) );
  OAI21X2M U56 ( .A0(n7), .A1(n21), .B0(a[5]), .Y(n135) );
  INVX2M U57 ( .A(quotient[5]), .Y(n7) );
  NAND4X2M U58 ( .A(n27), .B(n6), .C(n18), .D(n17), .Y(n22) );
  OAI2BB1X2M U59 ( .A0N(n14), .A1N(n56), .B0(n87), .Y(n61) );
  OAI21X2M U60 ( .A0(n56), .A1(n14), .B0(n4), .Y(n87) );
  INVX2M U61 ( .A(quotient[1]), .Y(n1) );
  OAI2BB2X1M U62 ( .B0(n46), .B1(n47), .A0N(n17), .A1N(n43), .Y(n45) );
  OAI2BB1X2M U63 ( .A0N(b[2]), .A1N(n48), .B0(n49), .Y(n47) );
  OAI221X1M U64 ( .A0(n50), .A1(n51), .B0(b[2]), .B1(n48), .C0(n52), .Y(n49)
         );
  CLKXOR2X2M U65 ( .A(n55), .B(n56), .Y(n48) );
  OAI2BB1X2M U66 ( .A0N(n51), .A1N(n50), .B0(n4), .Y(n52) );
  NAND2X2M U67 ( .A(n57), .B(quotient[1]), .Y(n55) );
  XNOR2X2M U68 ( .A(b[1]), .B(n14), .Y(n57) );
  NOR2X2M U69 ( .A(n8), .B(n21), .Y(n132) );
  INVX2M U70 ( .A(quotient[6]), .Y(n8) );
  INVX2M U71 ( .A(n95), .Y(quotient[3]) );
  XNOR2X2M U72 ( .A(n122), .B(n123), .Y(n93) );
  NOR2X2M U73 ( .A(n124), .B(n115), .Y(n123) );
  XNOR2X2M U74 ( .A(n120), .B(b[1]), .Y(n124) );
  OAI211X2M U75 ( .A0(b[1]), .A1(n22), .B0(n8), .C0(a[7]), .Y(n125) );
  XNOR2X2M U76 ( .A(n105), .B(n106), .Y(n69) );
  NOR2X2M U77 ( .A(n107), .B(n95), .Y(n106) );
  XNOR2X2M U78 ( .A(n18), .B(n108), .Y(n107) );
  XNOR2X2M U79 ( .A(n79), .B(n80), .Y(n40) );
  NAND2X2M U80 ( .A(n81), .B(quotient[2]), .Y(n79) );
  XNOR2X2M U81 ( .A(n82), .B(n18), .Y(n81) );
  NAND2X2M U82 ( .A(n109), .B(n95), .Y(n28) );
  NOR2X2M U83 ( .A(n21), .B(a[5]), .Y(n139) );
  NAND2X2M U84 ( .A(n41), .B(quotient[1]), .Y(n39) );
  XNOR2X2M U85 ( .A(n42), .B(n17), .Y(n41) );
  INVX2M U86 ( .A(n27), .Y(n15) );
  AOI21X2M U87 ( .A0(a[6]), .A1(n22), .B0(n11), .Y(n140) );
  XNOR2X2M U88 ( .A(n113), .B(n114), .Y(n105) );
  NOR2X2M U89 ( .A(n115), .B(n116), .Y(n114) );
  XNOR2X2M U90 ( .A(b[2]), .B(n117), .Y(n116) );
  CLKXOR2X2M U91 ( .A(n68), .B(n69), .Y(n35) );
  NAND2X2M U92 ( .A(n70), .B(quotient[2]), .Y(n68) );
  XNOR2X2M U93 ( .A(n71), .B(n17), .Y(n70) );
  CLKXOR2X2M U94 ( .A(n93), .B(n94), .Y(n80) );
  NOR2X2M U95 ( .A(n95), .B(n96), .Y(n94) );
  XNOR2X2M U96 ( .A(b[2]), .B(n97), .Y(n96) );
  CLKXOR2X2M U97 ( .A(n58), .B(n59), .Y(n46) );
  NAND2X2M U98 ( .A(n60), .B(quotient[1]), .Y(n58) );
  XNOR2X2M U99 ( .A(b[2]), .B(n61), .Y(n60) );
  INVX2M U100 ( .A(n115), .Y(quotient[4]) );
  INVX2M U101 ( .A(a[6]), .Y(n10) );
  INVX2M U102 ( .A(a[7]), .Y(n9) );
  NOR4BX1M U103 ( .AN(n26), .B(quotient[1]), .C(n27), .D(n28), .Y(n25) );
  NOR2X2M U104 ( .A(n21), .B(a[4]), .Y(n120) );
  NOR2X2M U105 ( .A(n21), .B(a[3]), .Y(n100) );
  NOR2X2M U106 ( .A(n21), .B(a[2]), .Y(n89) );
  NOR2X2M U107 ( .A(n21), .B(a[1]), .Y(n53) );
  NOR2X2M U108 ( .A(a[0]), .B(n21), .Y(n50) );
  AOI32X1M U109 ( .A0(n33), .A1(n16), .A2(n35), .B0(n5), .B1(n67), .Y(n66) );
  INVX2M U110 ( .A(n28), .Y(n5) );
  OAI222X1M U111 ( .A0(n3), .A1(n2), .B0(b[5]), .B1(n65), .C0(b[6]), .C1(
        quotient[2]), .Y(n67) );
  AOI31X2M U112 ( .A0(b[0]), .A1(n13), .A2(quotient[2]), .B0(n88), .Y(n56) );
  AOI21X2M U113 ( .A0(quotient[2]), .A1(n89), .B0(a[2]), .Y(n88) );
  NAND3X2M U114 ( .A(n126), .B(n17), .C(n127), .Y(n115) );
  AOI21X2M U115 ( .A0(b[3]), .A1(n128), .B0(n15), .Y(n127) );
  OAI22XLM U116 ( .A0(quotient[5]), .A1(n125), .B0(b[3]), .B1(n128), .Y(n126)
         );
  OAI2BB1X2M U117 ( .A0N(n117), .A1N(n113), .B0(n129), .Y(n128) );
  OAI21X2M U118 ( .A0(n63), .A1(n73), .B0(n74), .Y(n42) );
  OAI2BB1X2M U119 ( .A0N(n73), .A1N(n63), .B0(b[3]), .Y(n74) );
  NAND4BX1M U120 ( .AN(b[7]), .B(n16), .C(n90), .D(n91), .Y(n26) );
  OAI21X2M U121 ( .A0(n69), .A1(n71), .B0(b[4]), .Y(n90) );
  AOI22X1M U122 ( .A0(n69), .A1(n71), .B0(n28), .B1(n15), .Y(n91) );
  OAI2BB1X2M U123 ( .A0N(n29), .A1N(b[6]), .B0(n30), .Y(n23) );
  OAI211X2M U124 ( .A0(b[6]), .A1(n29), .B0(n31), .C0(n32), .Y(n30) );
  NAND4X2M U125 ( .A(n2), .B(b[5]), .C(quotient[1]), .D(n33), .Y(n32) );
  OAI21X2M U126 ( .A0(n1), .A1(n34), .B0(n35), .Y(n31) );
  OAI2BB1X2M U127 ( .A0N(n82), .A1N(n80), .B0(n92), .Y(n71) );
  OAI21X2M U128 ( .A0(n80), .A1(n82), .B0(b[3]), .Y(n92) );
  AOI21X2M U129 ( .A0(n46), .A1(n47), .B0(b[3]), .Y(n44) );
  AOI21X2M U130 ( .A0(b[7]), .A1(n23), .B0(n24), .Y(quotient[0]) );
  AOI2BB1X2M U131 ( .A0N(n23), .A1N(b[7]), .B0(n25), .Y(n24) );
  OAI2BB1X2M U132 ( .A0N(n110), .A1N(n109), .B0(b[4]), .Y(n111) );
  OAI2BB1X2M U133 ( .A0N(n108), .A1N(n105), .B0(n112), .Y(n110) );
  OAI21X2M U134 ( .A0(n105), .A1(n108), .B0(n18), .Y(n112) );
  OAI2BB1X2M U135 ( .A0N(n36), .A1N(n37), .B0(n38), .Y(n29) );
  OAI21X2M U136 ( .A0(n37), .A1(n36), .B0(b[5]), .Y(n38) );
  OAI22X1M U137 ( .A0(n17), .A1(n43), .B0(n44), .B1(n45), .Y(n36) );
  XNOR2X2M U138 ( .A(n39), .B(n40), .Y(n37) );
  XNOR2X2M U139 ( .A(n62), .B(n63), .Y(n43) );
  NAND2X2M U140 ( .A(n64), .B(quotient[1]), .Y(n62) );
  XNOR2X2M U141 ( .A(b[3]), .B(n73), .Y(n64) );
  INVX2M U142 ( .A(b[3]), .Y(n18) );
  INVX2M U143 ( .A(b[4]), .Y(n17) );
  XNOR2X2M U144 ( .A(n3), .B(b[5]), .Y(n34) );
  INVX2M U145 ( .A(b[6]), .Y(n16) );
  AOI211X2M U146 ( .A0(b[0]), .A1(n9), .B0(n22), .C0(b[1]), .Y(quotient[7]) );
endmodule


module ALU_DW01_sub_0 ( A, B, CI, DIFF, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19;

  OAI21X2M U1 ( .A0(n4), .A1(n3), .B0(n16), .Y(n15) );
  AO21XLM U2 ( .A0(n3), .A1(n4), .B0(B[2]), .Y(n16) );
  INVX2M U3 ( .A(n17), .Y(n4) );
  XOR3XLM U4 ( .A(B[2]), .B(n3), .C(n17), .Y(DIFF[2]) );
  OAI2BB2X1M U5 ( .B0(B[1]), .B1(n18), .A0N(n19), .A1N(A[1]), .Y(n17) );
  NOR2X2M U6 ( .A(A[1]), .B(n19), .Y(n18) );
  INVX2M U7 ( .A(A[0]), .Y(n5) );
  XNOR3X2M U8 ( .A(B[1]), .B(A[1]), .C(n19), .Y(DIFF[1]) );
  INVX2M U9 ( .A(A[2]), .Y(n3) );
  INVX2M U10 ( .A(A[6]), .Y(n1) );
  XNOR3X2M U11 ( .A(B[3]), .B(A[3]), .C(n15), .Y(DIFF[3]) );
  XNOR3X2M U12 ( .A(B[4]), .B(A[4]), .C(n13), .Y(DIFF[4]) );
  XNOR3X2M U13 ( .A(B[7]), .B(A[7]), .C(n6), .Y(DIFF[7]) );
  OAI21X2M U14 ( .A0(A[7]), .A1(n6), .B0(n7), .Y(DIFF[8]) );
  OAI2BB1X2M U15 ( .A0N(n6), .A1N(A[7]), .B0(B[7]), .Y(n7) );
  XNOR3X2M U16 ( .A(B[5]), .B(A[5]), .C(n11), .Y(DIFF[5]) );
  XOR3XLM U17 ( .A(B[6]), .B(n1), .C(n9), .Y(DIFF[6]) );
  NAND2X2M U18 ( .A(B[0]), .B(n5), .Y(n19) );
  OAI2BB2X1M U19 ( .B0(B[5]), .B1(n10), .A0N(n11), .A1N(A[5]), .Y(n9) );
  NOR2X2M U20 ( .A(A[5]), .B(n11), .Y(n10) );
  OAI2BB2X1M U21 ( .B0(B[3]), .B1(n14), .A0N(n15), .A1N(A[3]), .Y(n13) );
  NOR2X2M U22 ( .A(A[3]), .B(n15), .Y(n14) );
  OAI2BB2X1M U23 ( .B0(B[4]), .B1(n12), .A0N(n13), .A1N(A[4]), .Y(n11) );
  NOR2X2M U24 ( .A(A[4]), .B(n13), .Y(n12) );
  OAI21X2M U25 ( .A0(n2), .A1(n1), .B0(n8), .Y(n6) );
  AO21XLM U26 ( .A0(n1), .A1(n2), .B0(B[6]), .Y(n8) );
  INVX2M U27 ( .A(n9), .Y(n2) );
  OAI21XLM U28 ( .A0(B[0]), .A1(n5), .B0(n19), .Y(DIFF[0]) );
endmodule


module ALU_DW01_add_0 ( A, B, CI, SUM, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] SUM;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14;

  XOR3XLM U1 ( .A(B[1]), .B(A[1]), .C(n13), .Y(SUM[1]) );
  XOR3XLM U2 ( .A(B[2]), .B(A[2]), .C(n11), .Y(SUM[2]) );
  OAI2BB1X2M U3 ( .A0N(n11), .A1N(A[2]), .B0(n12), .Y(n9) );
  OAI21X2M U4 ( .A0(A[2]), .A1(n11), .B0(B[2]), .Y(n12) );
  OAI2BB1X2M U5 ( .A0N(n13), .A1N(A[1]), .B0(n14), .Y(n11) );
  OAI21X2M U6 ( .A0(n13), .A1(A[1]), .B0(B[1]), .Y(n14) );
  NOR2X2M U7 ( .A(A[7]), .B(n1), .Y(n2) );
  CLKXOR2X2M U8 ( .A(B[0]), .B(A[0]), .Y(SUM[0]) );
  AO2B2X2M U9 ( .B0(n1), .B1(A[7]), .A0(B[7]), .A1N(n2), .Y(SUM[8]) );
  XOR3XLM U10 ( .A(B[5]), .B(A[5]), .C(n5), .Y(SUM[5]) );
  XOR3XLM U11 ( .A(B[4]), .B(A[4]), .C(n7), .Y(SUM[4]) );
  XOR3XLM U12 ( .A(B[6]), .B(A[6]), .C(n3), .Y(SUM[6]) );
  OAI2BB1X2M U13 ( .A0N(n5), .A1N(A[5]), .B0(n6), .Y(n3) );
  OAI21X2M U14 ( .A0(A[5]), .A1(n5), .B0(B[5]), .Y(n6) );
  XOR3XLM U15 ( .A(B[7]), .B(A[7]), .C(n1), .Y(SUM[7]) );
  AO22X1M U16 ( .A0(n3), .A1(A[6]), .B0(n4), .B1(B[6]), .Y(n1) );
  OR2X2M U17 ( .A(A[6]), .B(n3), .Y(n4) );
  AO22X1M U18 ( .A0(n9), .A1(A[3]), .B0(n10), .B1(B[3]), .Y(n7) );
  OR2X2M U19 ( .A(A[3]), .B(n9), .Y(n10) );
  AND2X2M U20 ( .A(B[0]), .B(A[0]), .Y(n13) );
  AO22X1M U21 ( .A0(n7), .A1(A[4]), .B0(n8), .B1(B[4]), .Y(n5) );
  OR2X2M U22 ( .A(A[4]), .B(n7), .Y(n8) );
  XOR3XLM U23 ( .A(B[3]), .B(A[3]), .C(n9), .Y(SUM[3]) );
endmodule


module ALU_DW01_add_1 ( A, B, CI, SUM, CO );
  input [13:0] A;
  input [13:0] B;
  output [13:0] SUM;
  input CI;
  output CO;
  wire   \A[6] , \A[5] , \A[4] , \A[3] , \A[2] , \A[1] , \A[0] , n1, n2, n3,
         n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16;
  assign SUM[6] = \A[6] ;
  assign \A[6]  = A[6];
  assign SUM[5] = \A[5] ;
  assign \A[5]  = A[5];
  assign SUM[4] = \A[4] ;
  assign \A[4]  = A[4];
  assign SUM[3] = \A[3] ;
  assign \A[3]  = A[3];
  assign SUM[2] = \A[2] ;
  assign \A[2]  = A[2];
  assign SUM[1] = \A[1] ;
  assign \A[1]  = A[1];
  assign SUM[0] = \A[0] ;
  assign \A[0]  = A[0];

  OAI21BX1M U1 ( .A0(n5), .A1(n2), .B0N(n4), .Y(n14) );
  OAI22X1M U2 ( .A0(A[10]), .A1(n14), .B0(B[10]), .B1(n15), .Y(n12) );
  AND2X2M U3 ( .A(n14), .B(A[10]), .Y(n15) );
  NAND2X2M U4 ( .A(B[7]), .B(A[7]), .Y(n6) );
  OA21X2M U5 ( .A0(n16), .A1(n6), .B0(n8), .Y(n2) );
  NOR2X2M U6 ( .A(B[8]), .B(A[8]), .Y(n16) );
  NOR2X2M U7 ( .A(A[9]), .B(B[9]), .Y(n5) );
  NAND2X2M U8 ( .A(B[8]), .B(A[8]), .Y(n8) );
  AND2X2M U9 ( .A(B[9]), .B(A[9]), .Y(n4) );
  OAI21X2M U10 ( .A0(n12), .A1(n1), .B0(n13), .Y(n10) );
  OAI2BB1X2M U11 ( .A0N(n12), .A1N(n1), .B0(B[11]), .Y(n13) );
  INVX2M U12 ( .A(A[11]), .Y(n1) );
  CLKXOR2X2M U13 ( .A(n9), .B(B[13]), .Y(SUM[13]) );
  AO2B2X2M U14 ( .B0(n10), .B1(A[12]), .A0(B[12]), .A1N(n11), .Y(n9) );
  NOR2X2M U15 ( .A(A[12]), .B(n10), .Y(n11) );
  XOR3XLM U16 ( .A(B[10]), .B(A[10]), .C(n14), .Y(SUM[10]) );
  XOR3XLM U17 ( .A(B[12]), .B(A[12]), .C(n10), .Y(SUM[12]) );
  XOR3XLM U18 ( .A(B[11]), .B(n1), .C(n12), .Y(SUM[11]) );
  CLKXOR2X2M U19 ( .A(B[7]), .B(A[7]), .Y(SUM[7]) );
  CLKXOR2X2M U20 ( .A(n6), .B(n7), .Y(SUM[8]) );
  OAI21X2M U21 ( .A0(B[8]), .A1(A[8]), .B0(n8), .Y(n7) );
  XNOR2X2M U22 ( .A(n2), .B(n3), .Y(SUM[9]) );
  NOR2X2M U23 ( .A(n4), .B(n5), .Y(n3) );
endmodule


module ALU_DW02_mult_0 ( A, B, TC, PRODUCT );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC;
  wire   n10, n16, n15, n14, n13, n12, n11, \A1[12] , \A1[11] , \A1[10] ,
         \A1[9] , \A1[8] , \A1[7] , \A1[6] , \SUMB[7][0] , \A1[4] , \A1[3] ,
         \A1[2] , \A1[1] , \A1[0] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n17,
         n18, n19, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47,
         n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61,
         n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75,
         n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102,
         n103, n104, n105, n106, n107, n108, n109, n110, n111, n112, n113,
         n114, n115, n116, n117, n118, n119, n120, n121, n122, n123, n124,
         n125, n126, n127, n128, n129, n130, n131, n132, n133, n134, n135,
         n136, n137, n138, n139, n140, n141, n142, n143, n144, n145, n146,
         n147, n148, n149, n150, n151, n152, n153, n154, n155, n156, n157,
         n158, n159, n160, n161, n162, n163, n164, n165, n166, n167, n168,
         n169, n170, n171, n172, n173, n174, n175, n176, n177, n178, n179,
         n180, n181, n182, n183, n184, n185, n186, n187, n188, n189, n190,
         n191, n192, n193, n194, n195, n196, n197, n198, n199, n200, n201,
         n202, n203, n204, n206, n207, n208, n209, n210, n211, n212, n213,
         n214, n215, n217, n218, n20, n21, n205, n216, n219, n220;

  ALU_DW01_add_1 FS_1 ( .A({1'b0, \A1[12] , \A1[11] , \A1[10] , \A1[9] , 
        \A1[8] , \A1[7] , \A1[6] , \SUMB[7][0] , \A1[4] , \A1[3] , \A1[2] , 
        \A1[1] , \A1[0] }), .B({n10, n16, n15, n14, n13, n12, n11, 1'b0, 1'b0, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(PRODUCT[15:2]) );
  NOR2BX2M U2 ( .AN(n33), .B(n34), .Y(n11) );
  XOR3XLM U3 ( .A(n70), .B(n73), .C(n71), .Y(n33) );
  XNOR2X2M U4 ( .A(n29), .B(n30), .Y(\A1[8] ) );
  OAI22X1M U5 ( .A0(n70), .A1(n71), .B0(n72), .B1(n73), .Y(n32) );
  AND2X2M U6 ( .A(n71), .B(n70), .Y(n72) );
  XNOR2X2M U7 ( .A(n32), .B(n31), .Y(\A1[7] ) );
  NOR2BX2M U8 ( .AN(n31), .B(n32), .Y(n12) );
  NOR2BX2M U9 ( .AN(n29), .B(n30), .Y(n13) );
  CLKXOR2X2M U10 ( .A(n28), .B(n27), .Y(\A1[9] ) );
  NOR3BX2M U11 ( .AN(n128), .B(n220), .C(n219), .Y(n145) );
  XNOR2X2M U12 ( .A(n34), .B(n33), .Y(\A1[6] ) );
  NOR2X2M U13 ( .A(n27), .B(n28), .Y(n14) );
  CLKXOR2X2M U14 ( .A(n26), .B(n25), .Y(\A1[10] ) );
  NOR2X2M U15 ( .A(n25), .B(n26), .Y(n15) );
  OAI22X1M U16 ( .A0(n85), .A1(n86), .B0(n87), .B1(n88), .Y(n73) );
  AND2X2M U17 ( .A(n86), .B(n85), .Y(n87) );
  XNOR3X2M U18 ( .A(n81), .B(n83), .C(n82), .Y(n85) );
  AOI21BX2M U19 ( .A0(n97), .A1(n98), .B0N(n99), .Y(n83) );
  OAI21X2M U20 ( .A0(n98), .A1(n97), .B0(n100), .Y(n99) );
  OAI22X1M U21 ( .A0(n44), .A1(n45), .B0(n46), .B1(n47), .Y(n28) );
  AND2X2M U22 ( .A(n45), .B(n44), .Y(n46) );
  OAI2BB2X1M U23 ( .B0(n194), .B1(n195), .A0N(n196), .A1N(n20), .Y(n199) );
  NAND2X2M U24 ( .A(n195), .B(n194), .Y(n20) );
  OAI22X1M U25 ( .A0(n48), .A1(n49), .B0(n50), .B1(n51), .Y(n30) );
  AND2X2M U26 ( .A(n49), .B(n48), .Y(n50) );
  NOR2X2M U27 ( .A(n8), .B(n9), .Y(n128) );
  OAI21X2M U28 ( .A0(n64), .A1(n65), .B0(n185), .Y(n54) );
  OAI2BB1X2M U29 ( .A0N(n65), .A1N(n64), .B0(n63), .Y(n185) );
  OAI21X2M U30 ( .A0(n36), .A1(n37), .B0(n89), .Y(n34) );
  OAI2BB1X2M U31 ( .A0N(n37), .A1N(n36), .B0(n38), .Y(n89) );
  OAI2BB2X1M U32 ( .B0(n101), .B1(n102), .A0N(n103), .A1N(n3), .Y(n86) );
  NOR2X2M U33 ( .A(n3), .B(n103), .Y(n102) );
  INVX2M U34 ( .A(n104), .Y(n3) );
  XOR3XLM U35 ( .A(n123), .B(n120), .C(n121), .Y(n124) );
  OAI21X2M U36 ( .A0(n90), .A1(n91), .B0(n187), .Y(n75) );
  OAI2BB1X2M U37 ( .A0N(n91), .A1N(n90), .B0(n92), .Y(n187) );
  XOR3XLM U38 ( .A(n74), .B(n75), .C(n76), .Y(n62) );
  XOR3XLM U39 ( .A(n97), .B(n100), .C(n98), .Y(n103) );
  OAI21X2M U40 ( .A0(n76), .A1(n75), .B0(n186), .Y(n65) );
  OAI2BB1X2M U41 ( .A0N(n75), .A1N(n76), .B0(n74), .Y(n186) );
  XOR3XLM U42 ( .A(n69), .B(n67), .C(n66), .Y(n71) );
  XOR3XLM U43 ( .A(n52), .B(n53), .C(n54), .Y(n45) );
  XOR3XLM U44 ( .A(n101), .B(n104), .C(n103), .Y(n105) );
  XOR3XLM U45 ( .A(n48), .B(n51), .C(n49), .Y(n31) );
  XNOR3X2M U46 ( .A(n90), .B(n91), .C(n92), .Y(n77) );
  XOR3XLM U47 ( .A(n116), .B(n118), .C(n119), .Y(n121) );
  XOR3XLM U48 ( .A(n44), .B(n47), .C(n45), .Y(n29) );
  XNOR3X2M U49 ( .A(n194), .B(n195), .C(n196), .Y(n76) );
  XNOR3X2M U50 ( .A(n63), .B(n64), .C(n65), .Y(n55) );
  OAI2BB1X2M U51 ( .A0N(n120), .A1N(n121), .B0(n122), .Y(n104) );
  OAI21X2M U52 ( .A0(n121), .A1(n120), .B0(n123), .Y(n122) );
  XOR3XLM U53 ( .A(n88), .B(n86), .C(n85), .Y(n38) );
  OAI2BB1X2M U54 ( .A0N(n66), .A1N(n67), .B0(n68), .Y(n51) );
  OAI21X2M U55 ( .A0(n67), .A1(n66), .B0(n69), .Y(n68) );
  OAI2BB2X1M U56 ( .B0(n116), .B1(n117), .A0N(n118), .A1N(n119), .Y(n100) );
  NOR2X2M U57 ( .A(n119), .B(n118), .Y(n117) );
  AOI2BB2XLM U58 ( .B0(n81), .B1(n82), .A0N(n83), .A1N(n84), .Y(n67) );
  NOR2X2M U59 ( .A(n82), .B(n81), .Y(n84) );
  OA22X2M U60 ( .A0(n131), .A1(n132), .B0(n133), .B1(n134), .Y(n116) );
  AND2X2M U61 ( .A(n132), .B(n131), .Y(n134) );
  OAI22X1M U62 ( .A0(n135), .A1(n136), .B0(n137), .B1(n138), .Y(n120) );
  AND2X2M U63 ( .A(n136), .B(n135), .Y(n137) );
  OAI2BB2X1M U64 ( .B0(n181), .B1(n53), .A0N(n54), .A1N(n2), .Y(n43) );
  NOR2X2M U65 ( .A(n2), .B(n54), .Y(n181) );
  INVX2M U66 ( .A(n52), .Y(n2) );
  XOR3XLM U67 ( .A(n41), .B(n42), .C(n43), .Y(n27) );
  XOR3XLM U68 ( .A(n168), .B(n169), .C(n171), .Y(n25) );
  XNOR3X2M U69 ( .A(n133), .B(n132), .C(n131), .Y(n135) );
  XOR3XLM U70 ( .A(n138), .B(n136), .C(n135), .Y(n139) );
  OAI21X2M U71 ( .A0(n42), .A1(n43), .B0(n180), .Y(n26) );
  OAI2BB1X2M U72 ( .A0N(n43), .A1N(n42), .B0(n41), .Y(n180) );
  INVX2M U73 ( .A(B[2]), .Y(n220) );
  INVX2M U74 ( .A(B[1]), .Y(n219) );
  OAI21X2M U75 ( .A0(n168), .A1(n169), .B0(n170), .Y(n24) );
  OAI2BB1X2M U76 ( .A0N(n169), .A1N(n168), .B0(n171), .Y(n170) );
  NOR2X2M U77 ( .A(n23), .B(n24), .Y(n16) );
  CLKXOR2X2M U78 ( .A(n24), .B(n23), .Y(\A1[11] ) );
  NOR2X2M U79 ( .A(n219), .B(n1), .Y(n70) );
  NOR2X2M U80 ( .A(n220), .B(n1), .Y(n48) );
  CLKXOR2X2M U81 ( .A(n39), .B(n40), .Y(PRODUCT[1]) );
  NAND2X2M U82 ( .A(B[1]), .B(A[0]), .Y(n40) );
  XOR3XLM U83 ( .A(n158), .B(n157), .C(n155), .Y(\A1[0] ) );
  OAI22X1M U84 ( .A0(n112), .A1(n113), .B0(n114), .B1(n115), .Y(n93) );
  AND2X2M U85 ( .A(n113), .B(n112), .Y(n114) );
  XOR3XLM U86 ( .A(n93), .B(n96), .C(n94), .Y(n98) );
  CLKXOR2X2M U87 ( .A(n129), .B(n130), .Y(n112) );
  NAND2X2M U88 ( .A(n205), .B(A[1]), .Y(n129) );
  NOR2X2M U89 ( .A(n18), .B(n9), .Y(n130) );
  NOR2X2M U90 ( .A(n1), .B(n35), .Y(n10) );
  XNOR3X2M U91 ( .A(n149), .B(n152), .C(n150), .Y(\A1[1] ) );
  NOR3BX2M U92 ( .AN(n128), .B(n19), .C(n220), .Y(n131) );
  OAI21X2M U93 ( .A0(n188), .A1(n190), .B0(n206), .Y(n195) );
  OAI2BB1X2M U94 ( .A0N(n188), .A1N(n190), .B0(n189), .Y(n206) );
  XOR3XLM U95 ( .A(n109), .B(n110), .C(n111), .Y(n94) );
  OAI2BB2X1M U96 ( .B0(n59), .B1(n60), .A0N(n61), .A1N(n62), .Y(n56) );
  NOR2X2M U97 ( .A(n62), .B(n61), .Y(n59) );
  XOR3XLM U98 ( .A(n80), .B(n78), .C(n77), .Y(n82) );
  XOR3XLM U99 ( .A(n115), .B(n112), .C(n113), .Y(n119) );
  XOR3XLM U100 ( .A(n58), .B(n55), .C(n56), .Y(n49) );
  NOR2X2M U101 ( .A(n17), .B(n8), .Y(n207) );
  OAI21X2M U102 ( .A0(n77), .A1(n78), .B0(n79), .Y(n60) );
  AO21XLM U103 ( .A0(n78), .A1(n77), .B0(n80), .Y(n79) );
  OAI21X2M U104 ( .A0(n55), .A1(n56), .B0(n57), .Y(n47) );
  OAI2BB1X2M U105 ( .A0N(n56), .A1N(n55), .B0(n58), .Y(n57) );
  XOR3XLM U106 ( .A(n60), .B(n61), .C(n62), .Y(n66) );
  AOI2BB2XLM U107 ( .B0(n124), .B1(n4), .A0N(n125), .A1N(n126), .Y(n107) );
  NOR2X2M U108 ( .A(n4), .B(n124), .Y(n125) );
  INVX2M U109 ( .A(n127), .Y(n4) );
  XNOR3X2M U110 ( .A(n197), .B(n198), .C(n199), .Y(n64) );
  NOR2BX2M U111 ( .AN(A[3]), .B(n18), .Y(n194) );
  XOR3XLM U112 ( .A(n188), .B(n189), .C(n190), .Y(n92) );
  AOI2BB2XLM U113 ( .B0(n93), .B1(n94), .A0N(n95), .A1N(n96), .Y(n80) );
  NOR2X2M U114 ( .A(n94), .B(n93), .Y(n95) );
  INVX2M U115 ( .A(A[1]), .Y(n8) );
  INVX2M U116 ( .A(A[0]), .Y(n9) );
  OA22X2M U117 ( .A0(n6), .A1(n111), .B0(n191), .B1(n109), .Y(n90) );
  AND2X2M U118 ( .A(n111), .B(n6), .Y(n191) );
  INVX2M U119 ( .A(n110), .Y(n6) );
  CLKXOR2X2M U120 ( .A(n207), .B(n208), .Y(n189) );
  OAI22X1M U121 ( .A0(n105), .A1(n106), .B0(n107), .B1(n108), .Y(n37) );
  AND2X2M U122 ( .A(n106), .B(n105), .Y(n108) );
  XNOR3X2M U123 ( .A(n142), .B(n140), .C(n139), .Y(\A1[2] ) );
  OAI22X1M U124 ( .A0(n183), .A1(n182), .B0(n200), .B1(n184), .Y(n173) );
  AND2X2M U125 ( .A(n182), .B(n183), .Y(n200) );
  OAI2BB2X1M U126 ( .B0(n202), .B1(n203), .A0N(n204), .A1N(n21), .Y(n214) );
  NAND2X2M U127 ( .A(n202), .B(n203), .Y(n21) );
  OAI22X1M U128 ( .A0(n145), .A1(n146), .B0(n147), .B1(n148), .Y(n138) );
  AND2X2M U129 ( .A(n146), .B(n145), .Y(n148) );
  XNOR2X2M U130 ( .A(n217), .B(n218), .Y(n158) );
  NAND2X2M U131 ( .A(B[2]), .B(A[0]), .Y(n217) );
  NOR2X2M U132 ( .A(n8), .B(n219), .Y(n218) );
  XNOR2X2M U133 ( .A(n143), .B(n144), .Y(n132) );
  NAND2X2M U134 ( .A(n216), .B(A[0]), .Y(n143) );
  NOR2X2M U135 ( .A(n8), .B(n19), .Y(n144) );
  OAI22X1M U136 ( .A0(n172), .A1(n173), .B0(n174), .B1(n175), .Y(n171) );
  AND2X2M U137 ( .A(n173), .B(n172), .Y(n175) );
  XOR3XLM U138 ( .A(n147), .B(n146), .C(n145), .Y(n150) );
  XOR3XLM U139 ( .A(n176), .B(n177), .C(n179), .Y(n172) );
  XOR3XLM U140 ( .A(n212), .B(n213), .C(n214), .Y(n183) );
  XOR3XLM U141 ( .A(n174), .B(n172), .C(n173), .Y(n42) );
  XOR3XLM U142 ( .A(n202), .B(n203), .C(n204), .Y(n198) );
  XOR3XLM U143 ( .A(n182), .B(n183), .C(n184), .Y(n53) );
  OAI21X2M U144 ( .A0(n210), .A1(n209), .B0(n211), .Y(n204) );
  XOR3XLM U145 ( .A(n209), .B(n210), .C(n211), .Y(n196) );
  OAI2BB1X2M U146 ( .A0N(n139), .A1N(n140), .B0(n141), .Y(n127) );
  OAI21X2M U147 ( .A0(n140), .A1(n139), .B0(n142), .Y(n141) );
  OAI2BB2X1M U148 ( .B0(n201), .B1(n198), .A0N(n197), .A1N(n199), .Y(n184) );
  NOR2X2M U149 ( .A(n199), .B(n197), .Y(n201) );
  AOI2BB2XLM U150 ( .B0(n149), .B1(n150), .A0N(n151), .A1N(n152), .Y(n140) );
  NOR2X2M U151 ( .A(n150), .B(n149), .Y(n151) );
  NAND2X2M U152 ( .A(B[2]), .B(A[3]), .Y(n118) );
  OAI2BB1X2M U153 ( .A0N(n214), .A1N(n5), .B0(n215), .Y(n179) );
  OAI21X2M U154 ( .A0(n5), .A1(n214), .B0(n213), .Y(n215) );
  INVX2M U155 ( .A(n212), .Y(n5) );
  NAND2X2M U156 ( .A(n207), .B(n208), .Y(n211) );
  NAND2X2M U157 ( .A(B[1]), .B(A[3]), .Y(n136) );
  NAND2X2M U158 ( .A(n205), .B(A[3]), .Y(n91) );
  AND2X2M U159 ( .A(A[2]), .B(B[1]), .Y(n147) );
  NAND2X2M U160 ( .A(n216), .B(A[2]), .Y(n109) );
  OAI22X1M U161 ( .A0(n7), .A1(n155), .B0(n156), .B1(n157), .Y(n149) );
  AND2X2M U162 ( .A(n155), .B(n7), .Y(n156) );
  INVX2M U163 ( .A(n158), .Y(n7) );
  AND2X2M U164 ( .A(A[2]), .B(B[2]), .Y(n133) );
  XNOR3X2M U165 ( .A(n36), .B(n37), .C(n38), .Y(\SUMB[7][0] ) );
  XOR3XLM U166 ( .A(n163), .B(n160), .C(n161), .Y(n23) );
  OAI21X2M U167 ( .A0(n164), .A1(n165), .B0(n166), .Y(n161) );
  AO21XLM U168 ( .A0(n165), .A1(n164), .B0(n167), .Y(n166) );
  XOR3XLM U169 ( .A(n126), .B(n127), .C(n124), .Y(\A1[3] ) );
  XNOR3X2M U170 ( .A(n164), .B(n165), .C(n167), .Y(n169) );
  NOR2X2M U171 ( .A(n19), .B(n1), .Y(n44) );
  NOR2X2M U172 ( .A(n1), .B(n18), .Y(n168) );
  NOR2X2M U173 ( .A(n22), .B(n1), .Y(n36) );
  NAND2X2M U174 ( .A(B[2]), .B(A[5]), .Y(n81) );
  OAI2BB1X2M U175 ( .A0N(n176), .A1N(n177), .B0(n178), .Y(n167) );
  OAI21BX1M U176 ( .A0(n176), .A1(n177), .B0N(n179), .Y(n178) );
  NAND2X2M U177 ( .A(B[2]), .B(A[4]), .Y(n97) );
  NAND2X2M U178 ( .A(n205), .B(A[6]), .Y(n52) );
  NAND2X2M U179 ( .A(B[1]), .B(A[6]), .Y(n88) );
  NAND2X2M U180 ( .A(n216), .B(A[4]), .Y(n74) );
  AND2X2M U181 ( .A(A[5]), .B(B[1]), .Y(n101) );
  AND2X2M U182 ( .A(A[4]), .B(B[1]), .Y(n123) );
  AND2X2M U183 ( .A(A[6]), .B(B[2]), .Y(n69) );
  XNOR3X2M U184 ( .A(n107), .B(n106), .C(n105), .Y(\A1[4] ) );
  AND2X2M U185 ( .A(n216), .B(A[5]), .Y(n63) );
  OAI21X2M U186 ( .A0(n160), .A1(n161), .B0(n162), .Y(n35) );
  OAI2BB1X2M U187 ( .A0N(n161), .A1N(n160), .B0(n163), .Y(n162) );
  INVX2M U188 ( .A(A[7]), .Y(n1) );
  NOR2X2M U189 ( .A(n1), .B(n17), .Y(n160) );
  NAND2X2M U190 ( .A(n205), .B(A[7]), .Y(n41) );
  NOR2X2M U191 ( .A(n9), .B(n22), .Y(PRODUCT[0]) );
  INVX2M U192 ( .A(B[5]), .Y(n18) );
  XNOR2X2M U193 ( .A(n192), .B(n193), .Y(n110) );
  NOR2X2M U194 ( .A(n9), .B(n17), .Y(n193) );
  NAND2X2M U195 ( .A(A[1]), .B(B[5]), .Y(n192) );
  NAND3X2M U196 ( .A(n128), .B(B[5]), .C(B[6]), .Y(n190) );
  NAND3X2M U197 ( .A(n128), .B(B[5]), .C(n205), .Y(n111) );
  NAND2X2M U198 ( .A(A[4]), .B(B[5]), .Y(n197) );
  NAND2X2M U199 ( .A(A[2]), .B(B[5]), .Y(n188) );
  INVX2M U200 ( .A(B[6]), .Y(n17) );
  INVX2M U201 ( .A(B[3]), .Y(n19) );
  NAND3X2M U202 ( .A(n216), .B(n128), .C(B[3]), .Y(n113) );
  AND2X2M U203 ( .A(B[7]), .B(A[0]), .Y(n208) );
  XNOR2X2M U204 ( .A(n153), .B(n154), .Y(n146) );
  NOR2X2M U205 ( .A(n8), .B(n220), .Y(n154) );
  NAND2X2M U206 ( .A(B[3]), .B(A[0]), .Y(n153) );
  NAND2X2M U207 ( .A(B[0]), .B(A[2]), .Y(n157) );
  NAND2X2M U208 ( .A(B[0]), .B(A[4]), .Y(n142) );
  NAND2X2M U209 ( .A(A[5]), .B(B[5]), .Y(n182) );
  NAND3X2M U210 ( .A(B[1]), .B(n128), .C(B[0]), .Y(n155) );
  NAND2X2M U211 ( .A(B[0]), .B(A[3]), .Y(n152) );
  NAND2X2M U212 ( .A(B[7]), .B(A[2]), .Y(n203) );
  NAND2X2M U213 ( .A(B[3]), .B(A[4]), .Y(n78) );
  NAND2X2M U214 ( .A(B[3]), .B(A[2]), .Y(n115) );
  NAND2X2M U215 ( .A(B[7]), .B(A[1]), .Y(n209) );
  NAND2X2M U216 ( .A(B[6]), .B(A[2]), .Y(n210) );
  NAND2X2M U217 ( .A(A[3]), .B(B[6]), .Y(n202) );
  NAND2X2M U218 ( .A(A[3]), .B(B[7]), .Y(n212) );
  NAND2X2M U219 ( .A(B[3]), .B(A[3]), .Y(n96) );
  BUFX2M U220 ( .A(B[4]), .Y(n205) );
  AND2X2M U221 ( .A(A[6]), .B(B[5]), .Y(n174) );
  BUFX2M U222 ( .A(B[4]), .Y(n216) );
  AND2X2M U223 ( .A(A[4]), .B(B[6]), .Y(n213) );
  NAND2X2M U224 ( .A(B[0]), .B(A[6]), .Y(n106) );
  INVX2M U225 ( .A(B[0]), .Y(n22) );
  NAND2X2M U226 ( .A(B[0]), .B(A[5]), .Y(n126) );
  NAND2X2M U227 ( .A(B[3]), .B(A[5]), .Y(n61) );
  NAND2X2M U228 ( .A(B[7]), .B(A[4]), .Y(n177) );
  NAND2X2M U229 ( .A(A[5]), .B(B[6]), .Y(n176) );
  AND2X2M U230 ( .A(A[6]), .B(B[3]), .Y(n58) );
  NAND2X2M U231 ( .A(B[6]), .B(A[6]), .Y(n165) );
  NAND2X2M U232 ( .A(A[5]), .B(B[7]), .Y(n164) );
  NAND2X2M U233 ( .A(B[7]), .B(A[6]), .Y(n163) );
  CLKXOR2X2M U234 ( .A(n35), .B(n159), .Y(\A1[12] ) );
  NAND2X2M U235 ( .A(A[7]), .B(B[7]), .Y(n159) );
  NAND2X2M U236 ( .A(B[0]), .B(A[1]), .Y(n39) );
endmodule


module ALU ( A, B, ALU_FUN, EN, CLK, RST, ALU_OUT, OUT_VALID );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [15:0] ALU_OUT;
  input EN, CLK, RST;
  output OUT_VALID;
  wire   N131, N130, N129, N128, N127, N126, N125, N124, N107, N106, N105,
         N104, N103, N102, N101, N100, N99, N98, N97, N96, N95, N94, N93, N92,
         N91, N90, N123, N122, N121, N120, N119, N118, N117, N116, N115, N114,
         N113, N112, N111, N110, N109, N108, OUT_VALID_COMB, n1, n2, n3, n4,
         n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n18, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49,
         n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63,
         n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77,
         n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91,
         n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103, n104,
         n105, n106, n107, n108, n109, n110, n111, n112, n113, n114, n115,
         n116, n117, n118, n119, n120, n121, n122, n123, n124, n125, n126,
         n127, n128, n129, n130, n131, n132, n16, n17, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144;
  wire   [15:0] ALU_OUT_COMB;

  ALU_DW_div_uns_0 div_39 ( .a({n138, n137, n136, n135, n134, n133, n17, n16}), 
        .b(B), .quotient({N131, N130, N129, N128, N127, N126, N125, N124}) );
  ALU_DW01_sub_0 sub_33 ( .A({1'b0, n139, n137, n136, n135, n134, n133, n17, 
        n16}), .B({1'b0, B}), .CI(1'b0), .DIFF({N107, N106, N105, N104, N103, 
        N102, N101, N100, N99}) );
  ALU_DW01_add_0 add_30 ( .A({1'b0, n138, n137, n136, n135, n134, n133, n17, 
        n16}), .B({1'b0, B}), .CI(1'b0), .SUM({N98, N97, N96, N95, N94, N93, 
        N92, N91, N90}) );
  ALU_DW02_mult_0 mult_36 ( .A({n138, n137, n136, n135, n134, n133, A[1], n16}), .B(B), .TC(1'b0), .PRODUCT({N123, N122, N121, N120, N119, N118, N117, N116, 
        N115, N114, N113, N112, N111, N110, N109, N108}) );
  DFFRQX2M \ALU_OUT_reg[8]  ( .D(ALU_OUT_COMB[8]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[8]) );
  DFFRQX2M \ALU_OUT_reg[11]  ( .D(ALU_OUT_COMB[11]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[11]) );
  DFFRQX2M \ALU_OUT_reg[10]  ( .D(ALU_OUT_COMB[10]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[10]) );
  DFFRQX2M \ALU_OUT_reg[9]  ( .D(ALU_OUT_COMB[9]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[9]) );
  DFFRQX2M \ALU_OUT_reg[12]  ( .D(ALU_OUT_COMB[12]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[12]) );
  DFFRQX2M \ALU_OUT_reg[13]  ( .D(ALU_OUT_COMB[13]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[13]) );
  DFFRQX2M \ALU_OUT_reg[14]  ( .D(ALU_OUT_COMB[14]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[14]) );
  DFFRQX2M \ALU_OUT_reg[15]  ( .D(ALU_OUT_COMB[15]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[15]) );
  DFFRQX2M \ALU_OUT_reg[6]  ( .D(ALU_OUT_COMB[6]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[6]) );
  DFFRQX2M \ALU_OUT_reg[4]  ( .D(ALU_OUT_COMB[4]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[4]) );
  DFFRQX2M \ALU_OUT_reg[3]  ( .D(ALU_OUT_COMB[3]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[3]) );
  DFFRQX2M \ALU_OUT_reg[5]  ( .D(ALU_OUT_COMB[5]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[5]) );
  DFFRQX2M \ALU_OUT_reg[2]  ( .D(ALU_OUT_COMB[2]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[2]) );
  DFFRQX2M \ALU_OUT_reg[7]  ( .D(ALU_OUT_COMB[7]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[7]) );
  DFFRQX2M \ALU_OUT_reg[0]  ( .D(ALU_OUT_COMB[0]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[0]) );
  DFFRQX2M \ALU_OUT_reg[1]  ( .D(ALU_OUT_COMB[1]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[1]) );
  DFFRQX2M OUT_VALID_reg ( .D(OUT_VALID_COMB), .CK(CLK), .RN(RST), .Q(
        OUT_VALID) );
  NOR4X1M U2 ( .A(n27), .B(ALU_FUN[1]), .C(ALU_FUN[2]), .D(ALU_FUN[3]), .Y(n36) );
  NOR4X1M U3 ( .A(n24), .B(ALU_FUN[0]), .C(ALU_FUN[1]), .D(ALU_FUN[2]), .Y(n33) );
  NOR4X1M U4 ( .A(n25), .B(n24), .C(ALU_FUN[0]), .D(ALU_FUN[1]), .Y(n32) );
  BUFX2M U5 ( .A(A[0]), .Y(n16) );
  INVX2M U6 ( .A(EN), .Y(n28) );
  INVX2M U7 ( .A(n141), .Y(n22) );
  NOR2X2M U8 ( .A(n25), .B(n110), .Y(n34) );
  BUFX2M U9 ( .A(n54), .Y(n141) );
  NOR3X2M U10 ( .A(n25), .B(n26), .C(n37), .Y(n54) );
  NAND2X2M U11 ( .A(n24), .B(n27), .Y(n37) );
  INVX2M U12 ( .A(n52), .Y(n20) );
  INVX2M U13 ( .A(n42), .Y(n23) );
  BUFX2M U14 ( .A(n38), .Y(n142) );
  NOR3BX2M U15 ( .AN(n35), .B(n37), .C(n28), .Y(n38) );
  INVX2M U16 ( .A(n140), .Y(n19) );
  NOR2X2M U17 ( .A(n29), .B(n28), .Y(OUT_VALID_COMB) );
  NOR4X1M U18 ( .A(n30), .B(n31), .C(n32), .D(n33), .Y(n29) );
  OR3X2M U19 ( .A(n34), .B(n35), .C(n36), .Y(n31) );
  NAND4X2M U20 ( .A(n19), .B(n23), .C(n20), .D(n37), .Y(n30) );
  INVX2M U21 ( .A(n33), .Y(n21) );
  NOR2X2M U22 ( .A(n9), .B(B[1]), .Y(n126) );
  NAND2X2M U23 ( .A(B[1]), .B(n9), .Y(n125) );
  AOI2BB1X2M U24 ( .A0N(n107), .A1N(n108), .B0(n28), .Y(ALU_OUT_COMB[0]) );
  OAI211X2M U25 ( .A0(n111), .A1(n18), .B0(n112), .C0(n113), .Y(n107) );
  OAI221X1M U26 ( .A0(n20), .A1(n10), .B0(n16), .B1(n22), .C0(n109), .Y(n108)
         );
  AOI222X1M U27 ( .A0(N108), .A1(n142), .B0(n32), .B1(n105), .C0(N99), .C1(n36), .Y(n113) );
  OAI221X1M U28 ( .A0(n20), .A1(n9), .B0(n17), .B1(n22), .C0(n104), .Y(n98) );
  AOI222X1M U29 ( .A0(n133), .A1(n34), .B0(N125), .B1(n47), .C0(N91), .C1(n43), 
        .Y(n104) );
  OAI2BB2X1M U30 ( .B0(n96), .B1(n28), .A0N(N109), .A1N(n142), .Y(
        ALU_OUT_COMB[1]) );
  NOR3BX2M U31 ( .AN(n97), .B(n98), .C(n99), .Y(n96) );
  AOI221XLM U32 ( .A0(N101), .A1(n36), .B0(N126), .B1(n47), .C0(n92), .Y(n91)
         );
  OAI222X1M U33 ( .A0(n93), .A1(n144), .B0(B[2]), .B1(n94), .C0(n23), .C1(n9), 
        .Y(n92) );
  AOI21X2M U34 ( .A0(n140), .A1(n8), .B0(n141), .Y(n94) );
  AO21XLM U35 ( .A0(N110), .A1(n142), .B0(n88), .Y(ALU_OUT_COMB[2]) );
  AOI31X2M U36 ( .A0(n89), .A1(n90), .A2(n91), .B0(n28), .Y(n88) );
  AOI22X1M U37 ( .A0(n33), .A1(n95), .B0(n141), .B1(n8), .Y(n89) );
  OAI2BB1X2M U38 ( .A0N(N123), .A1N(n142), .B0(n39), .Y(ALU_OUT_COMB[15]) );
  AO21XLM U39 ( .A0(N111), .A1(n142), .B0(n81), .Y(ALU_OUT_COMB[3]) );
  AOI21X2M U40 ( .A0(n82), .A1(n83), .B0(n28), .Y(n81) );
  AOI221XLM U41 ( .A0(N93), .A1(n43), .B0(n135), .B1(n34), .C0(n87), .Y(n82)
         );
  OAI2BB1X2M U42 ( .A0N(N120), .A1N(n142), .B0(n39), .Y(ALU_OUT_COMB[12]) );
  OAI2BB1X2M U43 ( .A0N(N122), .A1N(n142), .B0(n39), .Y(ALU_OUT_COMB[14]) );
  OAI2BB1X2M U44 ( .A0N(N121), .A1N(n142), .B0(n39), .Y(ALU_OUT_COMB[13]) );
  AO21XLM U45 ( .A0(N112), .A1(n142), .B0(n73), .Y(ALU_OUT_COMB[4]) );
  AOI31X2M U46 ( .A0(n74), .A1(n75), .A2(n76), .B0(n28), .Y(n73) );
  AOI22X1M U47 ( .A0(n33), .A1(n80), .B0(n141), .B1(n6), .Y(n74) );
  OAI2BB1X2M U48 ( .A0N(N117), .A1N(n142), .B0(n39), .Y(ALU_OUT_COMB[9]) );
  OAI2BB1X2M U49 ( .A0N(N118), .A1N(n142), .B0(n39), .Y(ALU_OUT_COMB[10]) );
  OAI2BB1X2M U50 ( .A0N(N119), .A1N(n142), .B0(n39), .Y(ALU_OUT_COMB[11]) );
  AO21XLM U51 ( .A0(N115), .A1(n142), .B0(n44), .Y(ALU_OUT_COMB[7]) );
  AOI21X2M U52 ( .A0(n45), .A1(n46), .B0(n28), .Y(n44) );
  AOI221XLM U53 ( .A0(N97), .A1(n43), .B0(n52), .B1(n139), .C0(n55), .Y(n45)
         );
  OAI32X1M U54 ( .A0(n37), .A1(ALU_FUN[1]), .A2(n25), .B0(ALU_FUN[2]), .B1(
        n110), .Y(n51) );
  NOR4X2M U55 ( .A(n25), .B(n27), .C(ALU_FUN[1]), .D(ALU_FUN[3]), .Y(n52) );
  NOR3X2M U56 ( .A(ALU_FUN[1]), .B(ALU_FUN[2]), .C(n37), .Y(n43) );
  AOI222X1M U57 ( .A0(n133), .A1(n52), .B0(N92), .B1(n43), .C0(n134), .C1(n34), 
        .Y(n90) );
  AOI221XLM U58 ( .A0(n33), .A1(n10), .B0(n16), .B1(n51), .C0(n52), .Y(n111)
         );
  INVX2M U59 ( .A(ALU_FUN[2]), .Y(n25) );
  OAI221X1M U60 ( .A0(B[1]), .A1(n100), .B0(n101), .B1(n143), .C0(n102), .Y(
        n99) );
  NAND4X2M U61 ( .A(n103), .B(n35), .C(ALU_FUN[3]), .D(ALU_FUN[0]), .Y(n102)
         );
  AOI221XLM U62 ( .A0(n17), .A1(n33), .B0(n140), .B1(n9), .C0(n141), .Y(n100)
         );
  AOI221XLM U63 ( .A0(n33), .A1(n9), .B0(n17), .B1(n51), .C0(n52), .Y(n101) );
  AOI221XLM U64 ( .A0(n33), .A1(n4), .B0(n136), .B1(n51), .C0(n52), .Y(n70) );
  AOI221XLM U65 ( .A0(n33), .A1(n7), .B0(n134), .B1(n51), .C0(n52), .Y(n85) );
  INVX2M U66 ( .A(ALU_FUN[1]), .Y(n26) );
  INVX2M U67 ( .A(ALU_FUN[3]), .Y(n24) );
  AOI221XLM U68 ( .A0(n33), .A1(n139), .B0(n140), .B1(n2), .C0(n141), .Y(n49)
         );
  AOI32X1M U69 ( .A0(n1), .A1(n35), .A2(n114), .B0(n115), .B1(n18), .Y(n112)
         );
  NOR3X2M U70 ( .A(n24), .B(ALU_FUN[0]), .C(n103), .Y(n114) );
  INVX2M U71 ( .A(n105), .Y(n1) );
  OAI221X1M U72 ( .A0(n16), .A1(n19), .B0(n21), .B1(n10), .C0(n22), .Y(n115)
         );
  INVX2M U73 ( .A(ALU_FUN[0]), .Y(n27) );
  NOR4X1M U74 ( .A(n25), .B(n24), .C(n26), .D(ALU_FUN[0]), .Y(n42) );
  NAND3X2M U75 ( .A(ALU_FUN[0]), .B(n26), .C(ALU_FUN[3]), .Y(n110) );
  NOR2X2M U76 ( .A(n26), .B(ALU_FUN[2]), .Y(n35) );
  OAI22X1M U77 ( .A0(n134), .A1(n22), .B0(n20), .B1(n7), .Y(n87) );
  OAI22X1M U78 ( .A0(n139), .A1(n22), .B0(n21), .B1(n56), .Y(n55) );
  AOI21X2M U79 ( .A0(n139), .A1(n51), .B0(n52), .Y(n50) );
  AOI21X2M U80 ( .A0(n133), .A1(n51), .B0(n52), .Y(n93) );
  AOI21X2M U81 ( .A0(n135), .A1(n51), .B0(n52), .Y(n78) );
  AOI21X2M U82 ( .A0(n137), .A1(n51), .B0(n52), .Y(n62) );
  AO21XLM U83 ( .A0(N113), .A1(n142), .B0(n65), .Y(ALU_OUT_COMB[5]) );
  AOI31X2M U84 ( .A0(n66), .A1(n67), .A2(n68), .B0(n28), .Y(n65) );
  AOI22X1M U85 ( .A0(n72), .A1(n33), .B0(n141), .B1(n4), .Y(n66) );
  BUFX2M U86 ( .A(n53), .Y(n140) );
  OAI32X1M U87 ( .A0(n25), .A1(ALU_FUN[3]), .A2(n26), .B0(ALU_FUN[2]), .B1(
        n110), .Y(n53) );
  AO21XLM U88 ( .A0(N114), .A1(n142), .B0(n57), .Y(ALU_OUT_COMB[6]) );
  AOI31X2M U89 ( .A0(n58), .A1(n59), .A2(n60), .B0(n28), .Y(n57) );
  AOI22X1M U90 ( .A0(n33), .A1(n64), .B0(n141), .B1(n3), .Y(n58) );
  AOI222X1M U91 ( .A0(N100), .A1(n36), .B0(n16), .B1(n42), .C0(n32), .C1(n105), 
        .Y(n97) );
  XNOR2X2M U92 ( .A(n144), .B(n133), .Y(n95) );
  OAI2B2X1M U93 ( .A1N(n132), .A0(n95), .B0(n133), .B1(n144), .Y(n130) );
  OAI31X1M U94 ( .A0(n126), .A1(n16), .A2(n18), .B0(n125), .Y(n132) );
  AND3X2M U95 ( .A(n35), .B(ALU_FUN[0]), .C(n24), .Y(n47) );
  NOR2X2M U96 ( .A(n13), .B(n136), .Y(n118) );
  AOI2BB1X2M U97 ( .A0N(n130), .A1N(n7), .B0(n15), .Y(n131) );
  INVX2M U98 ( .A(n17), .Y(n9) );
  OAI2BB1X2M U99 ( .A0N(n122), .A1N(n134), .B0(n123), .Y(n121) );
  OAI21X2M U100 ( .A0(n134), .A1(n122), .B0(n15), .Y(n123) );
  OAI22X1M U101 ( .A0(B[2]), .A1(n8), .B0(n124), .B1(n95), .Y(n122) );
  AOI31X2M U102 ( .A0(n125), .A1(n18), .A2(n16), .B0(n126), .Y(n124) );
  INVX2M U103 ( .A(n134), .Y(n7) );
  INVX2M U104 ( .A(n137), .Y(n3) );
  INVX2M U105 ( .A(n135), .Y(n6) );
  INVX2M U106 ( .A(n136), .Y(n4) );
  INVX2M U107 ( .A(n80), .Y(n5) );
  NAND2X2M U108 ( .A(n139), .B(n11), .Y(n120) );
  INVX2M U109 ( .A(n133), .Y(n8) );
  INVX2M U110 ( .A(n139), .Y(n2) );
  INVX2M U111 ( .A(n16), .Y(n10) );
  AOI222X1M U112 ( .A0(n17), .A1(n34), .B0(N124), .B1(n47), .C0(N90), .C1(n43), 
        .Y(n109) );
  BUFX2M U113 ( .A(A[6]), .Y(n137) );
  BUFX2M U114 ( .A(A[7]), .Y(n138) );
  INVX2M U115 ( .A(B[2]), .Y(n144) );
  INVX2M U116 ( .A(B[1]), .Y(n143) );
  BUFX2M U117 ( .A(A[5]), .Y(n136) );
  BUFX2M U118 ( .A(A[4]), .Y(n135) );
  BUFX2M U119 ( .A(A[3]), .Y(n134) );
  AOI221XLM U120 ( .A0(N102), .A1(n36), .B0(N127), .B1(n47), .C0(n84), .Y(n83)
         );
  OAI222X1M U121 ( .A0(n85), .A1(n15), .B0(B[3]), .B1(n86), .C0(n23), .C1(n8), 
        .Y(n84) );
  AOI221XLM U122 ( .A0(n134), .A1(n33), .B0(n140), .B1(n7), .C0(n141), .Y(n86)
         );
  BUFX2M U123 ( .A(A[2]), .Y(n133) );
  AOI221XLM U124 ( .A0(N103), .A1(n36), .B0(N128), .B1(n47), .C0(n77), .Y(n76)
         );
  OAI222X1M U125 ( .A0(n78), .A1(n14), .B0(B[4]), .B1(n79), .C0(n23), .C1(n7), 
        .Y(n77) );
  AOI21X2M U126 ( .A0(n140), .A1(n6), .B0(n141), .Y(n79) );
  OAI211X2M U127 ( .A0(n40), .A1(n28), .B0(n39), .C0(n41), .Y(ALU_OUT_COMB[8])
         );
  AOI22X1M U128 ( .A0(n139), .A1(n42), .B0(N98), .B1(n43), .Y(n40) );
  NAND2X2M U129 ( .A(N116), .B(n142), .Y(n41) );
  BUFX2M U130 ( .A(A[1]), .Y(n17) );
  AOI222X1M U131 ( .A0(n136), .A1(n52), .B0(N95), .B1(n43), .C0(n34), .C1(n137), .Y(n67) );
  AOI222X1M U132 ( .A0(n135), .A1(n52), .B0(N94), .B1(n43), .C0(n34), .C1(n136), .Y(n75) );
  AOI222X1M U133 ( .A0(n52), .A1(n137), .B0(N96), .B1(n43), .C0(n34), .C1(n139), .Y(n59) );
  AOI221XLM U134 ( .A0(N106), .A1(n36), .B0(N131), .B1(n47), .C0(n48), .Y(n46)
         );
  OAI222X1M U135 ( .A0(B[7]), .A1(n49), .B0(n50), .B1(n11), .C0(n23), .C1(n3), 
        .Y(n48) );
  OAI21X2M U136 ( .A0(n106), .A1(n140), .B0(EN), .Y(n39) );
  AND2X2M U137 ( .A(N107), .B(n36), .Y(n106) );
  AOI221XLM U138 ( .A0(N104), .A1(n36), .B0(N129), .B1(n47), .C0(n69), .Y(n68)
         );
  OAI222X1M U139 ( .A0(n70), .A1(n13), .B0(B[5]), .B1(n71), .C0(n23), .C1(n6), 
        .Y(n69) );
  AOI21X2M U140 ( .A0(n140), .A1(n4), .B0(n141), .Y(n71) );
  AOI221XLM U141 ( .A0(N105), .A1(n36), .B0(N130), .B1(n47), .C0(n61), .Y(n60)
         );
  OAI222X1M U142 ( .A0(n62), .A1(n12), .B0(B[6]), .B1(n63), .C0(n23), .C1(n4), 
        .Y(n61) );
  AOI21X2M U143 ( .A0(n140), .A1(n3), .B0(n141), .Y(n63) );
  INVX2M U144 ( .A(B[0]), .Y(n18) );
  INVX2M U145 ( .A(B[5]), .Y(n13) );
  NOR2X2M U146 ( .A(n4), .B(B[5]), .Y(n72) );
  OAI2BB1X2M U147 ( .A0N(n120), .A1N(n127), .B0(n56), .Y(n105) );
  OAI32X1M U148 ( .A0(n128), .A1(n72), .A2(n64), .B0(n12), .B1(n137), .Y(n127)
         );
  AOI221XLM U149 ( .A0(n129), .A1(n5), .B0(n6), .B1(B[4]), .C0(n118), .Y(n128)
         );
  AO21XLM U150 ( .A0(n130), .A1(n7), .B0(n131), .Y(n129) );
  OA21X2M U151 ( .A0(n116), .A1(n117), .B0(n56), .Y(n103) );
  NOR2X2M U152 ( .A(B[6]), .B(n3), .Y(n116) );
  OAI31X1M U153 ( .A0(n64), .A1(n118), .A2(n119), .B0(n120), .Y(n117) );
  AOI221XLM U154 ( .A0(n135), .A1(n14), .B0(n5), .B1(n121), .C0(n72), .Y(n119)
         );
  XNOR2X2M U155 ( .A(B[4]), .B(n6), .Y(n80) );
  XNOR2X2M U156 ( .A(B[6]), .B(n3), .Y(n64) );
  NAND2X2M U157 ( .A(B[7]), .B(n2), .Y(n56) );
  INVX2M U158 ( .A(B[3]), .Y(n15) );
  INVX2M U159 ( .A(B[7]), .Y(n11) );
  INVX2M U160 ( .A(B[6]), .Y(n12) );
  BUFX2M U161 ( .A(A[7]), .Y(n139) );
  INVX2M U162 ( .A(B[4]), .Y(n14) );
endmodule


module CLK_GATE ( CLK_EN, CLK, GATED_CLK );
  input CLK_EN, CLK;
  output GATED_CLK;
  wire   latch_out;

  CLKAND2X6M U2 ( .A(latch_out), .B(CLK), .Y(GATED_CLK) );
  TLATNX2M latch_out_reg ( .D(CLK_EN), .GN(CLK), .Q(latch_out) );
endmodule


module FIFO_MEMORY_DEPTH8 ( WR_DATA, W_ADDR, R_ADDR, W_INC, W_FULL, W_CLK, 
        W_RST, RD_DATA );
  input [7:0] WR_DATA;
  input [2:0] W_ADDR;
  input [2:0] R_ADDR;
  output [7:0] RD_DATA;
  input W_INC, W_FULL, W_CLK, W_RST;
  wire   n22, \memory[0][0] , n29, \memory[0][7] , n61, \memory[4][7] , n57,
         \memory[4][3] , n56, \memory[4][2] , n25, \memory[0][3] , n24,
         \memory[0][2] , n23, \memory[0][1] , n54, \memory[4][0] , n60,
         \memory[4][6] , n28, \memory[0][6] , n27, \memory[0][5] , n55,
         \memory[4][1] , n58, \memory[4][4] , n26, \memory[0][4] , n59,
         \memory[4][5] , n63, \memory[5][1] , n30, \memory[1][0] , n69,
         \memory[5][7] , n65, \memory[5][3] , n64, \memory[5][2] , n33,
         \memory[1][3] , n32, \memory[1][2] , n31, \memory[1][1] , n62,
         \memory[5][0] , n68, \memory[5][6] , n36, \memory[1][6] , n35,
         \memory[1][5] , n34, \memory[1][4] , n66, \memory[5][4] , n67,
         \memory[5][5] , n37, \memory[1][7] , n39, \memory[2][1] , n71,
         \memory[6][1] , n78, \memory[7][0] , n70, \memory[6][0] , n79,
         \memory[7][1] , n47, \memory[3][1] , n75, \memory[6][5] , n83,
         \memory[7][5] , n77, \memory[6][7] , n81, \memory[7][3] , n80,
         \memory[7][2] , n73, \memory[6][3] , n72, \memory[6][2] , n49,
         \memory[3][3] , n48, \memory[3][2] , n41, \memory[2][3] , n40,
         \memory[2][2] , n44, \memory[2][6] , n43, \memory[2][5] , n52,
         \memory[3][6] , n51, \memory[3][5] , n46, \memory[3][0] , n50,
         \memory[3][4] , n76, \memory[6][6] , n84, \memory[7][6] , n38,
         \memory[2][0] , n42, \memory[2][4] , n45, \memory[2][7] , n82,
         \memory[7][4] , n53, \memory[3][7] , n74, \memory[6][4] , n85,
         \memory[7][7] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n86, n87, n88, n89, n90,
         n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103,
         n104, n105, n106, n107, n108, n109, n110, n111, n112, n113, n114,
         n115, n116, n117, n118, n119, n120, n121, n123, n124, n125, n126,
         n127, n128, n129, n130, n131, n132, n133, n134, n135, n136, n137,
         n138, n139, n140, n141, n142, n143, n144, n145, n146, n147, n148,
         n149, n150, n151, n152, n153, n154, n155, n156, n157, n158, n159,
         n122, n160, n161, n162, n163, n164, n165, n166, n167, n168, n169,
         n170, n171, n172, n173;

  DFFRQX2M \memory_reg[5][1]  ( .D(n63), .CK(W_CLK), .RN(n170), .Q(
        \memory[5][1] ) );
  DFFRQX2M \memory_reg[1][0]  ( .D(n30), .CK(W_CLK), .RN(n170), .Q(
        \memory[1][0] ) );
  DFFRQX2M \memory_reg[5][7]  ( .D(n69), .CK(W_CLK), .RN(n170), .Q(
        \memory[5][7] ) );
  DFFRQX2M \memory_reg[5][3]  ( .D(n65), .CK(W_CLK), .RN(n170), .Q(
        \memory[5][3] ) );
  DFFRQX2M \memory_reg[5][2]  ( .D(n64), .CK(W_CLK), .RN(n170), .Q(
        \memory[5][2] ) );
  DFFRQX2M \memory_reg[1][3]  ( .D(n33), .CK(W_CLK), .RN(n170), .Q(
        \memory[1][3] ) );
  DFFRQX2M \memory_reg[1][2]  ( .D(n32), .CK(W_CLK), .RN(n170), .Q(
        \memory[1][2] ) );
  DFFRQX2M \memory_reg[1][1]  ( .D(n31), .CK(W_CLK), .RN(n170), .Q(
        \memory[1][1] ) );
  DFFRQX2M \memory_reg[5][0]  ( .D(n62), .CK(W_CLK), .RN(n170), .Q(
        \memory[5][0] ) );
  DFFRQX2M \memory_reg[5][6]  ( .D(n68), .CK(W_CLK), .RN(n170), .Q(
        \memory[5][6] ) );
  DFFRQX2M \memory_reg[1][6]  ( .D(n36), .CK(W_CLK), .RN(n171), .Q(
        \memory[1][6] ) );
  DFFRQX2M \memory_reg[1][5]  ( .D(n35), .CK(W_CLK), .RN(n171), .Q(
        \memory[1][5] ) );
  DFFRQX2M \memory_reg[1][4]  ( .D(n34), .CK(W_CLK), .RN(n171), .Q(
        \memory[1][4] ) );
  DFFRQX2M \memory_reg[5][4]  ( .D(n66), .CK(W_CLK), .RN(n171), .Q(
        \memory[5][4] ) );
  DFFRQX2M \memory_reg[5][5]  ( .D(n67), .CK(W_CLK), .RN(n171), .Q(
        \memory[5][5] ) );
  DFFRQX2M \memory_reg[1][7]  ( .D(n37), .CK(W_CLK), .RN(n171), .Q(
        \memory[1][7] ) );
  DFFRQX2M \memory_reg[0][0]  ( .D(n22), .CK(W_CLK), .RN(n169), .Q(
        \memory[0][0] ) );
  DFFRQX2M \memory_reg[0][7]  ( .D(n29), .CK(W_CLK), .RN(n169), .Q(
        \memory[0][7] ) );
  DFFRQX2M \memory_reg[4][7]  ( .D(n61), .CK(W_CLK), .RN(n169), .Q(
        \memory[4][7] ) );
  DFFRQX2M \memory_reg[4][3]  ( .D(n57), .CK(W_CLK), .RN(n169), .Q(
        \memory[4][3] ) );
  DFFRQX2M \memory_reg[4][2]  ( .D(n56), .CK(W_CLK), .RN(n169), .Q(
        \memory[4][2] ) );
  DFFRQX2M \memory_reg[0][3]  ( .D(n25), .CK(W_CLK), .RN(n169), .Q(
        \memory[0][3] ) );
  DFFRQX2M \memory_reg[0][2]  ( .D(n24), .CK(W_CLK), .RN(n169), .Q(
        \memory[0][2] ) );
  DFFRQX2M \memory_reg[0][1]  ( .D(n23), .CK(W_CLK), .RN(n169), .Q(
        \memory[0][1] ) );
  DFFRQX2M \memory_reg[4][0]  ( .D(n54), .CK(W_CLK), .RN(n169), .Q(
        \memory[4][0] ) );
  DFFRQX2M \memory_reg[4][6]  ( .D(n60), .CK(W_CLK), .RN(n169), .Q(
        \memory[4][6] ) );
  DFFRQX2M \memory_reg[0][6]  ( .D(n28), .CK(W_CLK), .RN(n169), .Q(
        \memory[0][6] ) );
  DFFRQX2M \memory_reg[0][5]  ( .D(n27), .CK(W_CLK), .RN(n169), .Q(
        \memory[0][5] ) );
  DFFRQX2M \memory_reg[4][1]  ( .D(n55), .CK(W_CLK), .RN(n169), .Q(
        \memory[4][1] ) );
  DFFRQX2M \memory_reg[4][4]  ( .D(n58), .CK(W_CLK), .RN(n170), .Q(
        \memory[4][4] ) );
  DFFRQX2M \memory_reg[0][4]  ( .D(n26), .CK(W_CLK), .RN(n170), .Q(
        \memory[0][4] ) );
  DFFRQX2M \memory_reg[4][5]  ( .D(n59), .CK(W_CLK), .RN(n170), .Q(
        \memory[4][5] ) );
  DFFRQX2M \memory_reg[2][1]  ( .D(n39), .CK(W_CLK), .RN(n171), .Q(
        \memory[2][1] ) );
  DFFRQX2M \memory_reg[6][1]  ( .D(n71), .CK(W_CLK), .RN(n171), .Q(
        \memory[6][1] ) );
  DFFRQX2M \memory_reg[7][0]  ( .D(n78), .CK(W_CLK), .RN(n171), .Q(
        \memory[7][0] ) );
  DFFRQX2M \memory_reg[6][0]  ( .D(n70), .CK(W_CLK), .RN(n171), .Q(
        \memory[6][0] ) );
  DFFRQX2M \memory_reg[7][1]  ( .D(n79), .CK(W_CLK), .RN(n171), .Q(
        \memory[7][1] ) );
  DFFRQX2M \memory_reg[3][1]  ( .D(n47), .CK(W_CLK), .RN(n171), .Q(
        \memory[3][1] ) );
  DFFRQX2M \memory_reg[6][5]  ( .D(n75), .CK(W_CLK), .RN(n171), .Q(
        \memory[6][5] ) );
  DFFRQX2M \memory_reg[7][5]  ( .D(n83), .CK(W_CLK), .RN(n172), .Q(
        \memory[7][5] ) );
  DFFRQX2M \memory_reg[6][7]  ( .D(n77), .CK(W_CLK), .RN(n172), .Q(
        \memory[6][7] ) );
  DFFRQX2M \memory_reg[7][3]  ( .D(n81), .CK(W_CLK), .RN(n172), .Q(
        \memory[7][3] ) );
  DFFRQX2M \memory_reg[7][2]  ( .D(n80), .CK(W_CLK), .RN(n172), .Q(
        \memory[7][2] ) );
  DFFRQX2M \memory_reg[6][3]  ( .D(n73), .CK(W_CLK), .RN(n172), .Q(
        \memory[6][3] ) );
  DFFRQX2M \memory_reg[6][2]  ( .D(n72), .CK(W_CLK), .RN(n172), .Q(
        \memory[6][2] ) );
  DFFRQX2M \memory_reg[3][3]  ( .D(n49), .CK(W_CLK), .RN(n172), .Q(
        \memory[3][3] ) );
  DFFRQX2M \memory_reg[3][2]  ( .D(n48), .CK(W_CLK), .RN(n172), .Q(
        \memory[3][2] ) );
  DFFRQX2M \memory_reg[2][3]  ( .D(n41), .CK(W_CLK), .RN(n172), .Q(
        \memory[2][3] ) );
  DFFRQX2M \memory_reg[2][2]  ( .D(n40), .CK(W_CLK), .RN(n172), .Q(
        \memory[2][2] ) );
  DFFRQX2M \memory_reg[2][6]  ( .D(n44), .CK(W_CLK), .RN(n172), .Q(
        \memory[2][6] ) );
  DFFRQX2M \memory_reg[2][5]  ( .D(n43), .CK(W_CLK), .RN(n172), .Q(
        \memory[2][5] ) );
  DFFRQX2M \memory_reg[3][6]  ( .D(n52), .CK(W_CLK), .RN(n172), .Q(
        \memory[3][6] ) );
  DFFRQX2M \memory_reg[3][5]  ( .D(n51), .CK(W_CLK), .RN(n173), .Q(
        \memory[3][5] ) );
  DFFRQX2M \memory_reg[3][0]  ( .D(n46), .CK(W_CLK), .RN(n173), .Q(
        \memory[3][0] ) );
  DFFRQX2M \memory_reg[3][4]  ( .D(n50), .CK(W_CLK), .RN(n173), .Q(
        \memory[3][4] ) );
  DFFRQX2M \memory_reg[6][6]  ( .D(n76), .CK(W_CLK), .RN(n173), .Q(
        \memory[6][6] ) );
  DFFRQX2M \memory_reg[7][6]  ( .D(n84), .CK(W_CLK), .RN(n173), .Q(
        \memory[7][6] ) );
  DFFRQX2M \memory_reg[2][0]  ( .D(n38), .CK(W_CLK), .RN(n173), .Q(
        \memory[2][0] ) );
  DFFRQX2M \memory_reg[2][4]  ( .D(n42), .CK(W_CLK), .RN(n173), .Q(
        \memory[2][4] ) );
  DFFRQX2M \memory_reg[2][7]  ( .D(n45), .CK(W_CLK), .RN(n173), .Q(
        \memory[2][7] ) );
  DFFRQX2M \memory_reg[7][4]  ( .D(n82), .CK(W_CLK), .RN(n173), .Q(
        \memory[7][4] ) );
  DFFRQX2M \memory_reg[3][7]  ( .D(n53), .CK(W_CLK), .RN(n173), .Q(
        \memory[3][7] ) );
  DFFRQX2M \memory_reg[6][4]  ( .D(n74), .CK(W_CLK), .RN(n173), .Q(
        \memory[6][4] ) );
  DFFRQX2M \memory_reg[7][7]  ( .D(n85), .CK(W_CLK), .RN(n173), .Q(
        \memory[7][7] ) );
  NAND3X2M U1 ( .A(W_ADDR[0]), .B(n110), .C(n120), .Y(n122) );
  BUFX2M U2 ( .A(n167), .Y(n171) );
  BUFX2M U3 ( .A(n167), .Y(n170) );
  BUFX2M U4 ( .A(n167), .Y(n169) );
  BUFX2M U5 ( .A(n168), .Y(n172) );
  BUFX2M U6 ( .A(n168), .Y(n173) );
  BUFX2M U7 ( .A(W_RST), .Y(n167) );
  BUFX2M U8 ( .A(W_RST), .Y(n168) );
  NAND3X2M U9 ( .A(n111), .B(n110), .C(n107), .Y(n117) );
  OAI22X1M U10 ( .A0(n106), .A1(n96), .B0(n114), .B1(n97), .Y(n85) );
  OAI22X1M U11 ( .A0(n106), .A1(n93), .B0(n114), .B1(n100), .Y(n82) );
  OAI22X1M U12 ( .A0(n106), .A1(n89), .B0(n114), .B1(n98), .Y(n84) );
  OAI22X1M U13 ( .A0(n106), .A1(n11), .B0(n114), .B1(n102), .Y(n80) );
  OAI22X1M U14 ( .A0(n106), .A1(n10), .B0(n114), .B1(n101), .Y(n81) );
  OAI22X1M U15 ( .A0(n106), .A1(n8), .B0(n114), .B1(n99), .Y(n83) );
  OAI22X1M U16 ( .A0(n106), .A1(n5), .B0(n114), .B1(n103), .Y(n79) );
  OAI22X1M U17 ( .A0(n106), .A1(n3), .B0(n114), .B1(n104), .Y(n78) );
  OAI22X1M U18 ( .A0(n105), .A1(n95), .B0(n100), .B1(n115), .Y(n74) );
  OAI22X1M U19 ( .A0(n105), .A1(n88), .B0(n98), .B1(n115), .Y(n76) );
  OAI22X1M U20 ( .A0(n105), .A1(n13), .B0(n102), .B1(n115), .Y(n72) );
  OAI22X1M U21 ( .A0(n105), .A1(n12), .B0(n101), .B1(n115), .Y(n73) );
  OAI22X1M U22 ( .A0(n105), .A1(n9), .B0(n97), .B1(n115), .Y(n77) );
  OAI22X1M U23 ( .A0(n105), .A1(n7), .B0(n99), .B1(n115), .Y(n75) );
  OAI22X1M U24 ( .A0(n105), .A1(n4), .B0(n104), .B1(n115), .Y(n70) );
  OAI22X1M U25 ( .A0(n105), .A1(n2), .B0(n103), .B1(n115), .Y(n71) );
  OAI22X1M U26 ( .A0(n109), .A1(n94), .B0(n97), .B1(n166), .Y(n53) );
  OAI22X1M U27 ( .A0(n108), .A1(n92), .B0(n97), .B1(n165), .Y(n45) );
  OAI22X1M U28 ( .A0(n108), .A1(n91), .B0(n100), .B1(n165), .Y(n42) );
  OAI22X1M U29 ( .A0(n108), .A1(n90), .B0(n104), .B1(n165), .Y(n38) );
  OAI22X1M U30 ( .A0(n109), .A1(n87), .B0(n100), .B1(n166), .Y(n50) );
  OAI22X1M U31 ( .A0(n109), .A1(n86), .B0(n104), .B1(n166), .Y(n46) );
  OAI22X1M U32 ( .A0(n109), .A1(n21), .B0(n99), .B1(n166), .Y(n51) );
  OAI22X1M U33 ( .A0(n109), .A1(n20), .B0(n98), .B1(n166), .Y(n52) );
  OAI22X1M U34 ( .A0(n108), .A1(n19), .B0(n99), .B1(n165), .Y(n43) );
  OAI22X1M U35 ( .A0(n108), .A1(n18), .B0(n98), .B1(n165), .Y(n44) );
  OAI22X1M U36 ( .A0(n108), .A1(n17), .B0(n102), .B1(n165), .Y(n40) );
  OAI22X1M U37 ( .A0(n108), .A1(n16), .B0(n101), .B1(n165), .Y(n41) );
  OAI22X1M U38 ( .A0(n109), .A1(n15), .B0(n102), .B1(n166), .Y(n48) );
  OAI22X1M U39 ( .A0(n109), .A1(n14), .B0(n101), .B1(n166), .Y(n49) );
  OAI22X1M U40 ( .A0(n109), .A1(n6), .B0(n103), .B1(n166), .Y(n47) );
  OAI22X1M U41 ( .A0(n108), .A1(n1), .B0(n103), .B1(n165), .Y(n39) );
  INVX2M U42 ( .A(n114), .Y(n106) );
  INVX2M U43 ( .A(n115), .Y(n105) );
  INVX2M U44 ( .A(n166), .Y(n109) );
  INVX2M U45 ( .A(n165), .Y(n108) );
  BUFX2M U46 ( .A(n123), .Y(n164) );
  NAND3X2M U47 ( .A(n111), .B(n110), .C(n120), .Y(n123) );
  OAI22X1M U48 ( .A0(n96), .A1(n163), .B0(n9), .B1(n130), .Y(n131) );
  OAI22X1M U49 ( .A0(n11), .A1(n162), .B0(n13), .B1(n130), .Y(n151) );
  OAI22X1M U50 ( .A0(n93), .A1(n163), .B0(n95), .B1(n130), .Y(n143) );
  OAI22X1M U51 ( .A0(n8), .A1(n163), .B0(n7), .B1(n130), .Y(n139) );
  OAI22X1M U52 ( .A0(n89), .A1(n163), .B0(n88), .B1(n130), .Y(n135) );
  OAI22X1M U53 ( .A0(n3), .A1(n162), .B0(n4), .B1(n130), .Y(n159) );
  OAI22X1M U54 ( .A0(n5), .A1(n162), .B0(n2), .B1(n130), .Y(n155) );
  OAI22X1M U55 ( .A0(n10), .A1(n162), .B0(n12), .B1(n130), .Y(n147) );
  INVX2M U56 ( .A(n160), .Y(n112) );
  BUFX2M U57 ( .A(n129), .Y(n163) );
  BUFX2M U58 ( .A(n129), .Y(n162) );
  NOR3BX2M U59 ( .AN(W_INC), .B(W_ADDR[2]), .C(W_FULL), .Y(n120) );
  NAND3X2M U60 ( .A(n107), .B(n110), .C(W_ADDR[0]), .Y(n116) );
  NAND3X2M U61 ( .A(W_ADDR[0]), .B(n107), .C(W_ADDR[1]), .Y(n114) );
  NAND3X2M U62 ( .A(n107), .B(n111), .C(W_ADDR[1]), .Y(n115) );
  BUFX2M U63 ( .A(n119), .Y(n166) );
  NAND3X2M U64 ( .A(W_ADDR[1]), .B(W_ADDR[0]), .C(n120), .Y(n119) );
  BUFX2M U65 ( .A(n121), .Y(n165) );
  NAND3X2M U66 ( .A(W_ADDR[1]), .B(n111), .C(n120), .Y(n121) );
  INVX2M U67 ( .A(n118), .Y(n107) );
  NAND3BX2M U68 ( .AN(W_FULL), .B(W_ADDR[2]), .C(W_INC), .Y(n118) );
  OAI2BB2X1M U69 ( .B0(n99), .B1(n116), .A0N(n116), .A1N(\memory[5][5] ), .Y(
        n67) );
  OAI2BB2X1M U70 ( .B0(n100), .B1(n116), .A0N(n116), .A1N(\memory[5][4] ), .Y(
        n66) );
  OAI2BB2X1M U71 ( .B0(n98), .B1(n116), .A0N(n116), .A1N(\memory[5][6] ), .Y(
        n68) );
  OAI2BB2X1M U72 ( .B0(n104), .B1(n116), .A0N(n116), .A1N(\memory[5][0] ), .Y(
        n62) );
  OAI2BB2X1M U73 ( .B0(n102), .B1(n116), .A0N(n116), .A1N(\memory[5][2] ), .Y(
        n64) );
  OAI2BB2X1M U74 ( .B0(n101), .B1(n116), .A0N(n116), .A1N(\memory[5][3] ), .Y(
        n65) );
  OAI2BB2X1M U75 ( .B0(n97), .B1(n116), .A0N(n116), .A1N(\memory[5][7] ), .Y(
        n69) );
  OAI2BB2X1M U76 ( .B0(n103), .B1(n116), .A0N(n116), .A1N(\memory[5][1] ), .Y(
        n63) );
  OAI2BB2X1M U77 ( .B0(n99), .B1(n117), .A0N(n117), .A1N(\memory[4][5] ), .Y(
        n59) );
  OAI2BB2X1M U78 ( .B0(n100), .B1(n117), .A0N(n117), .A1N(\memory[4][4] ), .Y(
        n58) );
  OAI2BB2X1M U79 ( .B0(n103), .B1(n117), .A0N(n117), .A1N(\memory[4][1] ), .Y(
        n55) );
  OAI2BB2X1M U80 ( .B0(n98), .B1(n117), .A0N(n117), .A1N(\memory[4][6] ), .Y(
        n60) );
  OAI2BB2X1M U81 ( .B0(n104), .B1(n117), .A0N(n117), .A1N(\memory[4][0] ), .Y(
        n54) );
  OAI2BB2X1M U82 ( .B0(n102), .B1(n117), .A0N(n117), .A1N(\memory[4][2] ), .Y(
        n56) );
  OAI2BB2X1M U83 ( .B0(n101), .B1(n117), .A0N(n117), .A1N(\memory[4][3] ), .Y(
        n57) );
  OAI2BB2X1M U84 ( .B0(n97), .B1(n117), .A0N(n117), .A1N(\memory[4][7] ), .Y(
        n61) );
  INVX2M U85 ( .A(WR_DATA[4]), .Y(n100) );
  INVX2M U86 ( .A(WR_DATA[5]), .Y(n99) );
  INVX2M U87 ( .A(WR_DATA[6]), .Y(n98) );
  INVX2M U88 ( .A(WR_DATA[1]), .Y(n103) );
  INVX2M U89 ( .A(WR_DATA[2]), .Y(n102) );
  INVX2M U90 ( .A(WR_DATA[3]), .Y(n101) );
  INVX2M U91 ( .A(WR_DATA[7]), .Y(n97) );
  INVX2M U92 ( .A(WR_DATA[0]), .Y(n104) );
  OAI2BB2X1M U93 ( .B0(n97), .B1(n122), .A0N(n122), .A1N(\memory[1][7] ), .Y(
        n37) );
  OAI2BB2X1M U94 ( .B0(n100), .B1(n122), .A0N(n122), .A1N(\memory[1][4] ), .Y(
        n34) );
  OAI2BB2X1M U95 ( .B0(n99), .B1(n122), .A0N(n122), .A1N(\memory[1][5] ), .Y(
        n35) );
  OAI2BB2X1M U96 ( .B0(n98), .B1(n122), .A0N(n122), .A1N(\memory[1][6] ), .Y(
        n36) );
  OAI2BB2X1M U97 ( .B0(n103), .B1(n122), .A0N(n122), .A1N(\memory[1][1] ), .Y(
        n31) );
  OAI2BB2X1M U98 ( .B0(n102), .B1(n122), .A0N(n122), .A1N(\memory[1][2] ), .Y(
        n32) );
  OAI2BB2X1M U99 ( .B0(n101), .B1(n122), .A0N(n122), .A1N(\memory[1][3] ), .Y(
        n33) );
  OAI2BB2X1M U100 ( .B0(n104), .B1(n122), .A0N(n122), .A1N(\memory[1][0] ), 
        .Y(n30) );
  OAI2BB2X1M U101 ( .B0(n100), .B1(n164), .A0N(n164), .A1N(\memory[0][4] ), 
        .Y(n26) );
  OAI2BB2X1M U102 ( .B0(n99), .B1(n164), .A0N(n164), .A1N(\memory[0][5] ), .Y(
        n27) );
  OAI2BB2X1M U103 ( .B0(n98), .B1(n164), .A0N(n164), .A1N(\memory[0][6] ), .Y(
        n28) );
  OAI2BB2X1M U104 ( .B0(n103), .B1(n164), .A0N(n164), .A1N(\memory[0][1] ), 
        .Y(n23) );
  OAI2BB2X1M U105 ( .B0(n102), .B1(n164), .A0N(n164), .A1N(\memory[0][2] ), 
        .Y(n24) );
  OAI2BB2X1M U106 ( .B0(n101), .B1(n164), .A0N(n164), .A1N(\memory[0][3] ), 
        .Y(n25) );
  OAI2BB2X1M U107 ( .B0(n97), .B1(n164), .A0N(n164), .A1N(\memory[0][7] ), .Y(
        n29) );
  OAI2BB2X1M U108 ( .B0(n104), .B1(n164), .A0N(n164), .A1N(\memory[0][0] ), 
        .Y(n22) );
  INVX2M U109 ( .A(W_ADDR[0]), .Y(n111) );
  INVX2M U110 ( .A(W_ADDR[1]), .Y(n110) );
  INVX2M U111 ( .A(\memory[7][7] ), .Y(n96) );
  INVX2M U112 ( .A(\memory[3][7] ), .Y(n94) );
  INVX2M U113 ( .A(\memory[7][2] ), .Y(n11) );
  INVX2M U114 ( .A(\memory[3][2] ), .Y(n15) );
  INVX2M U115 ( .A(\memory[7][4] ), .Y(n93) );
  INVX2M U116 ( .A(\memory[3][4] ), .Y(n87) );
  INVX2M U117 ( .A(\memory[7][5] ), .Y(n8) );
  INVX2M U118 ( .A(\memory[3][5] ), .Y(n21) );
  INVX2M U119 ( .A(\memory[7][6] ), .Y(n89) );
  INVX2M U120 ( .A(\memory[3][6] ), .Y(n20) );
  INVX2M U121 ( .A(\memory[7][0] ), .Y(n3) );
  INVX2M U122 ( .A(\memory[3][0] ), .Y(n86) );
  INVX2M U123 ( .A(\memory[7][1] ), .Y(n5) );
  INVX2M U124 ( .A(\memory[3][1] ), .Y(n6) );
  INVX2M U125 ( .A(\memory[7][3] ), .Y(n10) );
  INVX2M U126 ( .A(\memory[3][3] ), .Y(n14) );
  INVX2M U127 ( .A(\memory[6][7] ), .Y(n9) );
  INVX2M U128 ( .A(\memory[2][7] ), .Y(n92) );
  INVX2M U129 ( .A(\memory[6][2] ), .Y(n13) );
  INVX2M U130 ( .A(\memory[2][2] ), .Y(n17) );
  INVX2M U131 ( .A(\memory[6][4] ), .Y(n95) );
  INVX2M U132 ( .A(\memory[2][4] ), .Y(n91) );
  INVX2M U133 ( .A(\memory[6][5] ), .Y(n7) );
  INVX2M U134 ( .A(\memory[2][5] ), .Y(n19) );
  INVX2M U135 ( .A(\memory[6][6] ), .Y(n88) );
  INVX2M U136 ( .A(\memory[2][6] ), .Y(n18) );
  INVX2M U137 ( .A(\memory[6][0] ), .Y(n4) );
  INVX2M U138 ( .A(\memory[2][0] ), .Y(n90) );
  INVX2M U139 ( .A(\memory[6][1] ), .Y(n2) );
  INVX2M U140 ( .A(\memory[2][1] ), .Y(n1) );
  INVX2M U141 ( .A(\memory[6][3] ), .Y(n12) );
  INVX2M U142 ( .A(\memory[2][3] ), .Y(n16) );
  NOR2X2M U143 ( .A(n113), .B(R_ADDR[1]), .Y(n126) );
  NAND2X2M U144 ( .A(R_ADDR[1]), .B(n113), .Y(n130) );
  OAI22X1M U145 ( .A0(n148), .A1(n112), .B0(n160), .B1(n149), .Y(RD_DATA[2])
         );
  AOI221XLM U146 ( .A0(n126), .A1(\memory[1][2] ), .B0(n161), .B1(
        \memory[0][2] ), .C0(n150), .Y(n149) );
  AOI221XLM U147 ( .A0(n126), .A1(\memory[5][2] ), .B0(n161), .B1(
        \memory[4][2] ), .C0(n151), .Y(n148) );
  OAI22X1M U148 ( .A0(n15), .A1(n162), .B0(n17), .B1(n130), .Y(n150) );
  OAI22X1M U149 ( .A0(n140), .A1(n112), .B0(n160), .B1(n141), .Y(RD_DATA[4])
         );
  AOI221XLM U150 ( .A0(n126), .A1(\memory[1][4] ), .B0(n161), .B1(
        \memory[0][4] ), .C0(n142), .Y(n141) );
  AOI221XLM U151 ( .A0(n126), .A1(\memory[5][4] ), .B0(n161), .B1(
        \memory[4][4] ), .C0(n143), .Y(n140) );
  OAI22X1M U152 ( .A0(n87), .A1(n163), .B0(n91), .B1(n130), .Y(n142) );
  OAI22X1M U153 ( .A0(n136), .A1(n112), .B0(n160), .B1(n137), .Y(RD_DATA[5])
         );
  AOI221XLM U154 ( .A0(n126), .A1(\memory[1][5] ), .B0(n161), .B1(
        \memory[0][5] ), .C0(n138), .Y(n137) );
  AOI221XLM U155 ( .A0(n126), .A1(\memory[5][5] ), .B0(n161), .B1(
        \memory[4][5] ), .C0(n139), .Y(n136) );
  OAI22X1M U156 ( .A0(n21), .A1(n163), .B0(n19), .B1(n130), .Y(n138) );
  OAI22X1M U157 ( .A0(n156), .A1(n112), .B0(n160), .B1(n157), .Y(RD_DATA[0])
         );
  AOI221XLM U158 ( .A0(n126), .A1(\memory[1][0] ), .B0(n161), .B1(
        \memory[0][0] ), .C0(n158), .Y(n157) );
  AOI221XLM U159 ( .A0(n126), .A1(\memory[5][0] ), .B0(n161), .B1(
        \memory[4][0] ), .C0(n159), .Y(n156) );
  OAI22X1M U160 ( .A0(n86), .A1(n162), .B0(n90), .B1(n130), .Y(n158) );
  OAI22X1M U161 ( .A0(n144), .A1(n112), .B0(n160), .B1(n145), .Y(RD_DATA[3])
         );
  AOI221XLM U162 ( .A0(n126), .A1(\memory[1][3] ), .B0(n161), .B1(
        \memory[0][3] ), .C0(n146), .Y(n145) );
  AOI221XLM U163 ( .A0(n126), .A1(\memory[5][3] ), .B0(n161), .B1(
        \memory[4][3] ), .C0(n147), .Y(n144) );
  OAI22X1M U164 ( .A0(n14), .A1(n162), .B0(n16), .B1(n130), .Y(n146) );
  OAI22X1M U165 ( .A0(n132), .A1(n112), .B0(n160), .B1(n133), .Y(RD_DATA[6])
         );
  AOI221XLM U166 ( .A0(n126), .A1(\memory[1][6] ), .B0(n161), .B1(
        \memory[0][6] ), .C0(n134), .Y(n133) );
  AOI221XLM U167 ( .A0(n126), .A1(\memory[5][6] ), .B0(n161), .B1(
        \memory[4][6] ), .C0(n135), .Y(n132) );
  OAI22X1M U168 ( .A0(n20), .A1(n163), .B0(n18), .B1(n130), .Y(n134) );
  OAI22X1M U169 ( .A0(n152), .A1(n112), .B0(n160), .B1(n153), .Y(RD_DATA[1])
         );
  AOI221XLM U170 ( .A0(n126), .A1(\memory[1][1] ), .B0(n161), .B1(
        \memory[0][1] ), .C0(n154), .Y(n153) );
  AOI221XLM U171 ( .A0(n126), .A1(\memory[5][1] ), .B0(n161), .B1(
        \memory[4][1] ), .C0(n155), .Y(n152) );
  OAI22X1M U172 ( .A0(n6), .A1(n162), .B0(n1), .B1(n130), .Y(n154) );
  OAI22X1M U173 ( .A0(n124), .A1(n112), .B0(n160), .B1(n125), .Y(RD_DATA[7])
         );
  AOI221XLM U174 ( .A0(n126), .A1(\memory[1][7] ), .B0(n161), .B1(
        \memory[0][7] ), .C0(n128), .Y(n125) );
  AOI221XLM U175 ( .A0(n126), .A1(\memory[5][7] ), .B0(n161), .B1(
        \memory[4][7] ), .C0(n131), .Y(n124) );
  OAI22X1M U176 ( .A0(n94), .A1(n163), .B0(n92), .B1(n130), .Y(n128) );
  INVX2M U177 ( .A(R_ADDR[0]), .Y(n113) );
  NAND2X2M U178 ( .A(R_ADDR[0]), .B(R_ADDR[1]), .Y(n129) );
  BUFX2M U179 ( .A(R_ADDR[2]), .Y(n160) );
  BUFX2M U180 ( .A(n127), .Y(n161) );
  NOR2X2M U181 ( .A(R_ADDR[0]), .B(R_ADDR[1]), .Y(n127) );
endmodule


module FIFO_WR ( W2R_PTR, W_INC, W_CLK, W_RST, W_PTR, W_ADDR, W_FULL );
  input [3:0] W2R_PTR;
  output [3:0] W_PTR;
  output [2:0] W_ADDR;
  input W_INC, W_CLK, W_RST;
  output W_FULL;
  wire   n12, n14, n15, n2, n13, n17, n5, n6, n7, n8, n9, n10, n11, n16, n18,
         n19;

  DFFRQX2M \W_PTR_BIN_reg[3]  ( .D(n12), .CK(W_CLK), .RN(W_RST), .Q(W_PTR[3])
         );
  DFFRQX2M \W_PTR_BIN_reg[1]  ( .D(n14), .CK(W_CLK), .RN(W_RST), .Q(W_ADDR[1])
         );
  DFFRX1M \W_PTR_BIN_reg[0]  ( .D(n15), .CK(W_CLK), .RN(W_RST), .Q(W_ADDR[0]), 
        .QN(n2) );
  DFFRX1M \W_PTR_BIN_reg[2]  ( .D(n13), .CK(W_CLK), .RN(W_RST), .Q(W_ADDR[2]), 
        .QN(n17) );
  INVX2M U1 ( .A(n6), .Y(W_FULL) );
  XNOR2X2M U2 ( .A(W_PTR[3]), .B(n17), .Y(W_PTR[2]) );
  XNOR2X2M U3 ( .A(W_ADDR[1]), .B(n17), .Y(W_PTR[1]) );
  XNOR2X2M U4 ( .A(n2), .B(W_ADDR[1]), .Y(W_PTR[0]) );
  XNOR2X2M U5 ( .A(n9), .B(n17), .Y(n13) );
  XNOR2X2M U6 ( .A(W_PTR[3]), .B(n10), .Y(n12) );
  NAND2BX2M U7 ( .AN(n17), .B(n9), .Y(n10) );
  NAND4X2M U8 ( .A(n11), .B(n16), .C(n18), .D(n19), .Y(n6) );
  XNOR2X2M U9 ( .A(n5), .B(W2R_PTR[3]), .Y(n19) );
  XNOR2X2M U10 ( .A(W2R_PTR[0]), .B(W_PTR[0]), .Y(n16) );
  XNOR2X2M U11 ( .A(W2R_PTR[1]), .B(W_PTR[1]), .Y(n18) );
  NOR2X2M U12 ( .A(n7), .B(n2), .Y(n8) );
  NAND2X2M U13 ( .A(W_INC), .B(n6), .Y(n7) );
  AND2X2M U14 ( .A(n8), .B(W_ADDR[1]), .Y(n9) );
  CLKXOR2X2M U15 ( .A(W_PTR[2]), .B(W2R_PTR[2]), .Y(n11) );
  INVX2M U16 ( .A(W_PTR[3]), .Y(n5) );
  CLKXOR2X2M U17 ( .A(W_ADDR[1]), .B(n8), .Y(n14) );
  CLKXOR2X2M U18 ( .A(n7), .B(n2), .Y(n15) );
endmodule


module FIFO_RD ( R2W_PTR, R_INC, R_CLK, R_RST, R_PTR, R_ADDR, R_EMPTY );
  input [3:0] R2W_PTR;
  output [3:0] R_PTR;
  output [2:0] R_ADDR;
  input R_INC, R_CLK, R_RST;
  output R_EMPTY;
  wire   n14, n15, n2, n13, n5, n12, n1, n9, n10, n11, n16, n17, n18, n19, n20,
         n21;

  DFFRQX2M \R_PTR_BIN_reg[1]  ( .D(n14), .CK(R_CLK), .RN(R_RST), .Q(R_ADDR[1])
         );
  DFFRX1M \R_PTR_BIN_reg[0]  ( .D(n15), .CK(R_CLK), .RN(R_RST), .Q(R_ADDR[0]), 
        .QN(n2) );
  DFFRX1M \R_PTR_BIN_reg[2]  ( .D(n13), .CK(R_CLK), .RN(R_RST), .Q(R_ADDR[2]), 
        .QN(n5) );
  DFFRX1M \R_PTR_BIN_reg[3]  ( .D(n12), .CK(R_CLK), .RN(R_RST), .Q(R_PTR[3]), 
        .QN(n1) );
  INVX2M U1 ( .A(n9), .Y(R_EMPTY) );
  XNOR2X2M U2 ( .A(R_PTR[2]), .B(R2W_PTR[2]), .Y(n18) );
  XNOR2X2M U3 ( .A(R_ADDR[1]), .B(n2), .Y(R_PTR[0]) );
  XNOR2X2M U4 ( .A(R_ADDR[1]), .B(n5), .Y(R_PTR[1]) );
  XNOR2X2M U5 ( .A(n1), .B(R_ADDR[2]), .Y(R_PTR[2]) );
  NAND4X2M U6 ( .A(n18), .B(n19), .C(n20), .D(n21), .Y(n9) );
  CLKXOR2X2M U7 ( .A(n1), .B(R2W_PTR[3]), .Y(n19) );
  XNOR2X2M U8 ( .A(R2W_PTR[0]), .B(R_PTR[0]), .Y(n20) );
  XNOR2X2M U9 ( .A(R2W_PTR[1]), .B(R_PTR[1]), .Y(n21) );
  NOR3BX2M U10 ( .AN(R_ADDR[1]), .B(n2), .C(n10), .Y(n16) );
  XNOR2X2M U11 ( .A(n16), .B(n5), .Y(n13) );
  NAND2X2M U12 ( .A(R_INC), .B(n9), .Y(n10) );
  CLKXOR2X2M U13 ( .A(R_ADDR[1]), .B(n11), .Y(n14) );
  NOR2X2M U14 ( .A(n2), .B(n10), .Y(n11) );
  CLKXOR2X2M U15 ( .A(n10), .B(n2), .Y(n15) );
  CLKXOR2X2M U16 ( .A(n17), .B(n1), .Y(n12) );
  NAND2X2M U17 ( .A(n16), .B(R_ADDR[2]), .Y(n17) );
endmodule


module DF_SYNC_0 ( PTR, CLK, RST, SYNC_PTR );
  input [3:0] PTR;
  output [3:0] SYNC_PTR;
  input CLK, RST;

  wire   [3:0] meta_flop;

  DFFRQX2M \SYNC_PTR_reg[0]  ( .D(meta_flop[0]), .CK(CLK), .RN(RST), .Q(
        SYNC_PTR[0]) );
  DFFRQX2M \SYNC_PTR_reg[1]  ( .D(meta_flop[1]), .CK(CLK), .RN(RST), .Q(
        SYNC_PTR[1]) );
  DFFRQX2M \SYNC_PTR_reg[2]  ( .D(meta_flop[2]), .CK(CLK), .RN(RST), .Q(
        SYNC_PTR[2]) );
  DFFRQX2M \SYNC_PTR_reg[3]  ( .D(meta_flop[3]), .CK(CLK), .RN(RST), .Q(
        SYNC_PTR[3]) );
  DFFRQX2M \meta_flop_reg[2]  ( .D(PTR[2]), .CK(CLK), .RN(RST), .Q(
        meta_flop[2]) );
  DFFRQX2M \meta_flop_reg[1]  ( .D(PTR[1]), .CK(CLK), .RN(RST), .Q(
        meta_flop[1]) );
  DFFRQX2M \meta_flop_reg[0]  ( .D(PTR[0]), .CK(CLK), .RN(RST), .Q(
        meta_flop[0]) );
  DFFRQX2M \meta_flop_reg[3]  ( .D(PTR[3]), .CK(CLK), .RN(RST), .Q(
        meta_flop[3]) );
endmodule


module DF_SYNC_1 ( PTR, CLK, RST, SYNC_PTR );
  input [3:0] PTR;
  output [3:0] SYNC_PTR;
  input CLK, RST;

  wire   [3:0] meta_flop;

  DFFRQX2M \SYNC_PTR_reg[1]  ( .D(meta_flop[1]), .CK(CLK), .RN(RST), .Q(
        SYNC_PTR[1]) );
  DFFRQX2M \SYNC_PTR_reg[0]  ( .D(meta_flop[0]), .CK(CLK), .RN(RST), .Q(
        SYNC_PTR[0]) );
  DFFRQX2M \SYNC_PTR_reg[3]  ( .D(meta_flop[3]), .CK(CLK), .RN(RST), .Q(
        SYNC_PTR[3]) );
  DFFRQX2M \SYNC_PTR_reg[2]  ( .D(meta_flop[2]), .CK(CLK), .RN(RST), .Q(
        SYNC_PTR[2]) );
  DFFRQX2M \meta_flop_reg[0]  ( .D(PTR[0]), .CK(CLK), .RN(RST), .Q(
        meta_flop[0]) );
  DFFRQX2M \meta_flop_reg[2]  ( .D(PTR[2]), .CK(CLK), .RN(RST), .Q(
        meta_flop[2]) );
  DFFRQX2M \meta_flop_reg[1]  ( .D(PTR[1]), .CK(CLK), .RN(RST), .Q(
        meta_flop[1]) );
  DFFRQX2M \meta_flop_reg[3]  ( .D(PTR[3]), .CK(CLK), .RN(RST), .Q(
        meta_flop[3]) );
endmodule


module ASYNC_FIFO_DEPTH8 ( WR_DATA, W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, 
        RD_DATA, FULL, EMPTY );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC;
  output FULL, EMPTY;

  wire   [2:0] W_ADDR;
  wire   [2:0] R_ADDR;
  wire   [3:0] W2R_PTR;
  wire   [3:0] W_PTR;
  wire   [3:0] R2W_PTR;
  wire   [3:0] R_PTR;

  FIFO_MEMORY_DEPTH8 U0_MEM ( .WR_DATA(WR_DATA), .W_ADDR(W_ADDR), .R_ADDR(
        R_ADDR), .W_INC(W_INC), .W_FULL(FULL), .W_CLK(W_CLK), .W_RST(W_RST), 
        .RD_DATA(RD_DATA) );
  FIFO_WR U1_WR ( .W2R_PTR(W2R_PTR), .W_INC(W_INC), .W_CLK(W_CLK), .W_RST(
        W_RST), .W_PTR(W_PTR), .W_ADDR(W_ADDR), .W_FULL(FULL) );
  FIFO_RD U1_RD ( .R2W_PTR(R2W_PTR), .R_INC(R_INC), .R_CLK(R_CLK), .R_RST(
        R_RST), .R_PTR(R_PTR), .R_ADDR(R_ADDR), .R_EMPTY(EMPTY) );
  DF_SYNC_0 U2_WR_SYNC ( .PTR(W_PTR), .CLK(W_CLK), .RST(W_RST), .SYNC_PTR(
        R2W_PTR) );
  DF_SYNC_1 U3_RD_SYNC ( .PTR(R_PTR), .CLK(R_CLK), .RST(R_RST), .SYNC_PTR(
        W2R_PTR) );
endmodule


module RegFile ( WrData, Address, WrEn, RdEn, CLK, RST, REG0, REG1, REG2, REG3, 
        RdData, RdData_Valid );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  output [7:0] RdData;
  input WrEn, RdEn, CLK, RST;
  output RdData_Valid;
  wire   n47, n93, \memory[5][5] , n91, n368, n90, n366, n89, n364, n88, n362,
         n95, n372, n94, n359, n92, n370, n103, \memory[6][7] , n102,
         \memory[6][6] , n101, \memory[6][5] , n100, \memory[6][4] , n87,
         \memory[4][7] , n86, \memory[4][6] , n85, \memory[4][5] , n84,
         \memory[4][4] , n83, \memory[4][3] , n82, \memory[4][2] , n81,
         \memory[4][1] , n80, \memory[4][0] , n99, \memory[6][3] , n98,
         \memory[6][2] , n97, \memory[6][1] , n96, \memory[6][0] , n135,
         \memory[10][7] , n134, \memory[10][6] , n133, \memory[10][5] , n132,
         \memory[10][4] , n131, \memory[10][3] , n130, \memory[10][2] , n129,
         \memory[10][1] , n128, \memory[10][0] , n143, \memory[11][7] , n142,
         \memory[11][6] , n141, \memory[11][5] , n140, \memory[11][4] , n138,
         \memory[11][2] , n137, \memory[11][1] , n136, \memory[11][0] , n139,
         \memory[11][3] , n109, \memory[7][5] , n111, n371, n110, n358, n108,
         n369, n107, n367, n106, n365, n105, n363, n104, n361, n119,
         \memory[8][7] , n118, \memory[8][6] , n117, \memory[8][5] , n116,
         \memory[8][4] , n115, \memory[8][3] , n114, \memory[8][2] , n113,
         \memory[8][1] , n112, \memory[8][0] , n127, \memory[9][7] , n126,
         \memory[9][6] , n125, \memory[9][5] , n124, \memory[9][4] , n123,
         \memory[9][3] , n122, \memory[9][2] , n121, \memory[9][1] , n120,
         \memory[9][0] , n78, n79, n167, \memory[14][7] , n166,
         \memory[14][6] , n165, \memory[14][5] , n164, \memory[14][4] , n162,
         \memory[14][2] , n161, \memory[14][1] , n160, \memory[14][0] , n163,
         \memory[14][3] , n151, \memory[12][7] , n150, \memory[12][6] , n149,
         \memory[12][5] , n148, \memory[12][4] , n147, \memory[12][3] , n146,
         \memory[12][2] , n145, \memory[12][1] , n144, \memory[12][0] , n159,
         n388, n158, n386, n157, n384, n156, n382, n155, n380, n154, n378,
         n153, n376, n152, n374, n175, n387, n174, n385, n173, n383, n172,
         n381, n171, n379, n170, n377, n169, n375, n168, n373, n77, n336, n64,
         n194, n73, n72, n65, n75, n74, n49, n50, n53, n55, n54, n59, n71,
         n224, n66, n67, n70, n69, n68, n58, n63, n60, n62, n48, n196, n52,
         n21, n51, n198, n61, n22, n57, n201, n56, n204, n76, n215, n406, n396,
         n397, n360, n402, n395, n407, n393, n398, n392, n403, n391, n405,
         n390, n404, n389, n19, n20, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n176, n177, n178, n179, n180, n181, n182, n183, n184, n185,
         n186, n187, n188, n189, n190, n191, n192, n193, n195, n197, n199,
         n200, n202, n203, n205, n206, n207, n208, n209, n210, n211, n212,
         n213, n214, n216, n217, n218, n219, n220, n221, n222, n223, n225,
         n226, n227, n228, n229, n230, n231, n232, n233, n234, n235, n236,
         n238, n239, n240, n241, n242, n243, n244, n245, n246, n247, n248,
         n249, n250, n251, n252, n253, n254, n255, n256, n257, n258, n259,
         n260, n261, n262, n263, n264, n265, n266, n267, n268, n269, n270,
         n271, n272, n273, n274, n275, n276, n277, n278, n279, n280, n281,
         n282, n283, n284, n285, n286, n287, n288, n289, n290, n291, n292,
         n293, n294, n295, n296, n297, n298, n299, n300, n301, n302, n303,
         n304, n305, n306, n307, n308, n309, n310, n311, n312, n313, n314,
         n315, n316, n317, n318, n319, n320, n321, n322, n323, n324, n325,
         n326, n327, n328, n329, n330, n331, n332, n333, n334, n335, n337,
         n338, n339, n340, n341, n342, n343, n344, n345, n346, n1, n2, n3, n4,
         n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17;

  DFFRQX2M RdData_Valid_reg ( .D(n47), .CK(CLK), .RN(n8), .Q(RdData_Valid) );
  DFFRQX2M \memory_reg[6][7]  ( .D(n103), .CK(CLK), .RN(n14), .Q(
        \memory[6][7] ) );
  DFFRQX2M \memory_reg[6][6]  ( .D(n102), .CK(CLK), .RN(n14), .Q(
        \memory[6][6] ) );
  DFFRQX2M \memory_reg[6][5]  ( .D(n101), .CK(CLK), .RN(n14), .Q(
        \memory[6][5] ) );
  DFFRQX2M \memory_reg[6][4]  ( .D(n100), .CK(CLK), .RN(n14), .Q(
        \memory[6][4] ) );
  DFFRQX2M \memory_reg[3][6]  ( .D(n78), .CK(CLK), .RN(n11), .Q(REG3[6]) );
  DFFRQX2M \memory_reg[3][7]  ( .D(n79), .CK(CLK), .RN(n11), .Q(REG3[7]) );
  DFFRQX2M \memory_reg[6][3]  ( .D(n99), .CK(CLK), .RN(n13), .Q(\memory[6][3] ) );
  DFFRQX2M \memory_reg[6][2]  ( .D(n98), .CK(CLK), .RN(n13), .Q(\memory[6][2] ) );
  DFFRQX2M \memory_reg[6][1]  ( .D(n97), .CK(CLK), .RN(n13), .Q(\memory[6][1] ) );
  DFFRQX2M \memory_reg[6][0]  ( .D(n96), .CK(CLK), .RN(n13), .Q(\memory[6][0] ) );
  DFFRQX2M \memory_reg[4][7]  ( .D(n87), .CK(CLK), .RN(n14), .Q(\memory[4][7] ) );
  DFFRQX2M \memory_reg[4][6]  ( .D(n86), .CK(CLK), .RN(n14), .Q(\memory[4][6] ) );
  DFFRQX2M \memory_reg[4][5]  ( .D(n85), .CK(CLK), .RN(n14), .Q(\memory[4][5] ) );
  DFFRQX2M \memory_reg[4][4]  ( .D(n84), .CK(CLK), .RN(n14), .Q(\memory[4][4] ) );
  DFFRQX2M \memory_reg[4][3]  ( .D(n83), .CK(CLK), .RN(n14), .Q(\memory[4][3] ) );
  DFFRQX2M \memory_reg[4][2]  ( .D(n82), .CK(CLK), .RN(n14), .Q(\memory[4][2] ) );
  DFFRQX2M \memory_reg[4][1]  ( .D(n81), .CK(CLK), .RN(n14), .Q(\memory[4][1] ) );
  DFFRQX2M \memory_reg[4][0]  ( .D(n80), .CK(CLK), .RN(n13), .Q(\memory[4][0] ) );
  DFFRQX2M \memory_reg[10][7]  ( .D(n135), .CK(CLK), .RN(n13), .Q(
        \memory[10][7] ) );
  DFFRQX2M \memory_reg[10][6]  ( .D(n134), .CK(CLK), .RN(n13), .Q(
        \memory[10][6] ) );
  DFFRQX2M \memory_reg[10][5]  ( .D(n133), .CK(CLK), .RN(n13), .Q(
        \memory[10][5] ) );
  DFFRQX2M \memory_reg[10][4]  ( .D(n132), .CK(CLK), .RN(n13), .Q(
        \memory[10][4] ) );
  DFFRQX2M \memory_reg[10][3]  ( .D(n131), .CK(CLK), .RN(n13), .Q(
        \memory[10][3] ) );
  DFFRQX2M \memory_reg[10][2]  ( .D(n130), .CK(CLK), .RN(n13), .Q(
        \memory[10][2] ) );
  DFFRQX2M \memory_reg[10][1]  ( .D(n129), .CK(CLK), .RN(n13), .Q(
        \memory[10][1] ) );
  DFFRQX2M \memory_reg[10][0]  ( .D(n128), .CK(CLK), .RN(n13), .Q(
        \memory[10][0] ) );
  DFFRQX2M \memory_reg[11][7]  ( .D(n143), .CK(CLK), .RN(n13), .Q(
        \memory[11][7] ) );
  DFFRQX2M \memory_reg[11][6]  ( .D(n142), .CK(CLK), .RN(n13), .Q(
        \memory[11][6] ) );
  DFFRQX2M \memory_reg[11][5]  ( .D(n141), .CK(CLK), .RN(n13), .Q(
        \memory[11][5] ) );
  DFFRQX2M \memory_reg[11][4]  ( .D(n140), .CK(CLK), .RN(n13), .Q(
        \memory[11][4] ) );
  DFFRQX2M \memory_reg[11][2]  ( .D(n138), .CK(CLK), .RN(n13), .Q(
        \memory[11][2] ) );
  DFFRQX2M \memory_reg[11][1]  ( .D(n137), .CK(CLK), .RN(n12), .Q(
        \memory[11][1] ) );
  DFFRQX2M \memory_reg[11][0]  ( .D(n136), .CK(CLK), .RN(n12), .Q(
        \memory[11][0] ) );
  DFFRQX2M \memory_reg[11][3]  ( .D(n139), .CK(CLK), .RN(n12), .Q(
        \memory[11][3] ) );
  DFFRQX2M \memory_reg[8][7]  ( .D(n119), .CK(CLK), .RN(n12), .Q(
        \memory[8][7] ) );
  DFFRQX2M \memory_reg[8][6]  ( .D(n118), .CK(CLK), .RN(n12), .Q(
        \memory[8][6] ) );
  DFFRQX2M \memory_reg[8][5]  ( .D(n117), .CK(CLK), .RN(n12), .Q(
        \memory[8][5] ) );
  DFFRQX2M \memory_reg[8][4]  ( .D(n116), .CK(CLK), .RN(n12), .Q(
        \memory[8][4] ) );
  DFFRQX2M \memory_reg[8][3]  ( .D(n115), .CK(CLK), .RN(n12), .Q(
        \memory[8][3] ) );
  DFFRQX2M \memory_reg[8][2]  ( .D(n114), .CK(CLK), .RN(n12), .Q(
        \memory[8][2] ) );
  DFFRQX2M \memory_reg[8][1]  ( .D(n113), .CK(CLK), .RN(n12), .Q(
        \memory[8][1] ) );
  DFFRQX2M \memory_reg[8][0]  ( .D(n112), .CK(CLK), .RN(n11), .Q(
        \memory[8][0] ) );
  DFFRQX2M \memory_reg[9][7]  ( .D(n127), .CK(CLK), .RN(n11), .Q(
        \memory[9][7] ) );
  DFFRQX2M \memory_reg[9][6]  ( .D(n126), .CK(CLK), .RN(n11), .Q(
        \memory[9][6] ) );
  DFFRQX2M \memory_reg[9][5]  ( .D(n125), .CK(CLK), .RN(n11), .Q(
        \memory[9][5] ) );
  DFFRQX2M \memory_reg[9][4]  ( .D(n124), .CK(CLK), .RN(n11), .Q(
        \memory[9][4] ) );
  DFFRQX2M \memory_reg[9][3]  ( .D(n123), .CK(CLK), .RN(n11), .Q(
        \memory[9][3] ) );
  DFFRQX2M \memory_reg[9][2]  ( .D(n122), .CK(CLK), .RN(n11), .Q(
        \memory[9][2] ) );
  DFFRQX2M \memory_reg[9][1]  ( .D(n121), .CK(CLK), .RN(n11), .Q(
        \memory[9][1] ) );
  DFFRQX2M \memory_reg[9][0]  ( .D(n120), .CK(CLK), .RN(n11), .Q(
        \memory[9][0] ) );
  DFFRQX2M \memory_reg[5][5]  ( .D(n93), .CK(CLK), .RN(RST), .Q(\memory[5][5] ) );
  DFFRQX2M \memory_reg[5][3]  ( .D(n91), .CK(CLK), .RN(n14), .Q(n368) );
  DFFRQX2M \memory_reg[5][2]  ( .D(n90), .CK(CLK), .RN(n14), .Q(n366) );
  DFFRQX2M \memory_reg[5][1]  ( .D(n89), .CK(CLK), .RN(n14), .Q(n364) );
  DFFRQX2M \memory_reg[5][0]  ( .D(n88), .CK(CLK), .RN(n14), .Q(n362) );
  DFFRQX2M \memory_reg[5][7]  ( .D(n95), .CK(CLK), .RN(n14), .Q(n372) );
  DFFRQX2M \memory_reg[5][6]  ( .D(n94), .CK(CLK), .RN(n14), .Q(n359) );
  DFFRQX2M \memory_reg[5][4]  ( .D(n92), .CK(CLK), .RN(n14), .Q(n370) );
  DFFRQX2M \memory_reg[7][5]  ( .D(n109), .CK(CLK), .RN(n12), .Q(
        \memory[7][5] ) );
  DFFRQX2M \memory_reg[7][7]  ( .D(n111), .CK(CLK), .RN(n12), .Q(n371) );
  DFFRQX2M \memory_reg[7][6]  ( .D(n110), .CK(CLK), .RN(n12), .Q(n358) );
  DFFRQX2M \memory_reg[7][4]  ( .D(n108), .CK(CLK), .RN(n12), .Q(n369) );
  DFFRQX2M \memory_reg[7][3]  ( .D(n107), .CK(CLK), .RN(n12), .Q(n367) );
  DFFRQX2M \memory_reg[7][2]  ( .D(n106), .CK(CLK), .RN(n12), .Q(n365) );
  DFFRQX2M \memory_reg[7][1]  ( .D(n105), .CK(CLK), .RN(n12), .Q(n363) );
  DFFRQX2M \memory_reg[7][0]  ( .D(n104), .CK(CLK), .RN(n12), .Q(n361) );
  DFFRQX2M \memory_reg[14][7]  ( .D(n167), .CK(CLK), .RN(n11), .Q(
        \memory[14][7] ) );
  DFFRQX2M \memory_reg[14][6]  ( .D(n166), .CK(CLK), .RN(n11), .Q(
        \memory[14][6] ) );
  DFFRQX2M \memory_reg[14][5]  ( .D(n165), .CK(CLK), .RN(n11), .Q(
        \memory[14][5] ) );
  DFFRQX2M \memory_reg[14][4]  ( .D(n164), .CK(CLK), .RN(n11), .Q(
        \memory[14][4] ) );
  DFFRQX2M \memory_reg[14][2]  ( .D(n162), .CK(CLK), .RN(n11), .Q(
        \memory[14][2] ) );
  DFFRQX2M \memory_reg[14][1]  ( .D(n161), .CK(CLK), .RN(n11), .Q(
        \memory[14][1] ) );
  DFFRQX2M \memory_reg[14][0]  ( .D(n160), .CK(CLK), .RN(n10), .Q(
        \memory[14][0] ) );
  DFFRQX2M \memory_reg[14][3]  ( .D(n163), .CK(CLK), .RN(n10), .Q(
        \memory[14][3] ) );
  DFFRQX2M \memory_reg[12][7]  ( .D(n151), .CK(CLK), .RN(n10), .Q(
        \memory[12][7] ) );
  DFFRQX2M \memory_reg[12][6]  ( .D(n150), .CK(CLK), .RN(n10), .Q(
        \memory[12][6] ) );
  DFFRQX2M \memory_reg[12][5]  ( .D(n149), .CK(CLK), .RN(n10), .Q(
        \memory[12][5] ) );
  DFFRQX2M \memory_reg[12][4]  ( .D(n148), .CK(CLK), .RN(n10), .Q(
        \memory[12][4] ) );
  DFFRQX2M \memory_reg[12][3]  ( .D(n147), .CK(CLK), .RN(n10), .Q(
        \memory[12][3] ) );
  DFFRQX2M \memory_reg[12][2]  ( .D(n146), .CK(CLK), .RN(n10), .Q(
        \memory[12][2] ) );
  DFFRQX2M \memory_reg[12][1]  ( .D(n145), .CK(CLK), .RN(n10), .Q(
        \memory[12][1] ) );
  DFFRQX2M \memory_reg[12][0]  ( .D(n144), .CK(CLK), .RN(n10), .Q(
        \memory[12][0] ) );
  DFFRQX2M \memory_reg[13][7]  ( .D(n159), .CK(CLK), .RN(n10), .Q(n388) );
  DFFRQX2M \memory_reg[13][6]  ( .D(n158), .CK(CLK), .RN(n10), .Q(n386) );
  DFFRQX2M \memory_reg[13][5]  ( .D(n157), .CK(CLK), .RN(n10), .Q(n384) );
  DFFRQX2M \memory_reg[13][4]  ( .D(n156), .CK(CLK), .RN(n10), .Q(n382) );
  DFFRQX2M \memory_reg[13][3]  ( .D(n155), .CK(CLK), .RN(n10), .Q(n380) );
  DFFRQX2M \memory_reg[13][2]  ( .D(n154), .CK(CLK), .RN(n10), .Q(n378) );
  DFFRQX2M \memory_reg[13][1]  ( .D(n153), .CK(CLK), .RN(n10), .Q(n376) );
  DFFRQX2M \memory_reg[13][0]  ( .D(n152), .CK(CLK), .RN(n10), .Q(n374) );
  DFFRQX2M \memory_reg[15][7]  ( .D(n175), .CK(CLK), .RN(n9), .Q(n387) );
  DFFRQX2M \memory_reg[15][6]  ( .D(n174), .CK(CLK), .RN(n9), .Q(n385) );
  DFFRQX2M \memory_reg[15][5]  ( .D(n173), .CK(CLK), .RN(n9), .Q(n383) );
  DFFRQX2M \memory_reg[15][4]  ( .D(n172), .CK(CLK), .RN(n9), .Q(n381) );
  DFFRQX2M \memory_reg[15][3]  ( .D(n171), .CK(CLK), .RN(n9), .Q(n379) );
  DFFRQX2M \memory_reg[15][2]  ( .D(n170), .CK(CLK), .RN(n9), .Q(n377) );
  DFFRQX2M \memory_reg[15][1]  ( .D(n169), .CK(CLK), .RN(n9), .Q(n375) );
  DFFRQX2M \memory_reg[15][0]  ( .D(n168), .CK(CLK), .RN(n9), .Q(n373) );
  DFFSX1M \memory_reg[3][5]  ( .D(n77), .CK(CLK), .SN(n8), .Q(REG3[5]), .QN(
        n336) );
  DFFSX1M \memory_reg[2][0]  ( .D(n64), .CK(CLK), .SN(n8), .Q(REG2[0]), .QN(
        n194) );
  DFFRQX2M \memory_reg[2][1]  ( .D(n65), .CK(CLK), .RN(n9), .Q(REG2[1]) );
  DFFRQX2M \memory_reg[3][1]  ( .D(n73), .CK(CLK), .RN(n9), .Q(REG3[1]) );
  DFFRQX2M \memory_reg[3][0]  ( .D(n72), .CK(CLK), .RN(n11), .Q(REG3[0]) );
  DFFRQX2M \memory_reg[3][3]  ( .D(n75), .CK(CLK), .RN(n9), .Q(REG3[3]) );
  DFFRQX2M \memory_reg[3][2]  ( .D(n74), .CK(CLK), .RN(n9), .Q(REG3[2]) );
  DFFRQX2M \memory_reg[0][1]  ( .D(n49), .CK(CLK), .RN(n9), .Q(REG0[1]) );
  DFFRQX2M \memory_reg[0][2]  ( .D(n50), .CK(CLK), .RN(n9), .Q(REG0[2]) );
  DFFRQX2M \memory_reg[0][5]  ( .D(n53), .CK(CLK), .RN(n9), .Q(REG0[5]) );
  DFFRQX2M \memory_reg[1][2]  ( .D(n58), .CK(CLK), .RN(n8), .Q(REG1[2]) );
  DFFRQX2M \memory_reg[0][7]  ( .D(n55), .CK(CLK), .RN(n9), .Q(REG0[7]) );
  DFFRQX2M \memory_reg[0][6]  ( .D(n54), .CK(CLK), .RN(n9), .Q(REG0[6]) );
  DFFSX1M \memory_reg[2][7]  ( .D(n71), .CK(CLK), .SN(n8), .Q(REG2[7]), .QN(
        n224) );
  DFFRQX2M \memory_reg[1][4]  ( .D(n60), .CK(CLK), .RN(n8), .Q(REG1[4]) );
  DFFRQX2M \memory_reg[1][6]  ( .D(n62), .CK(CLK), .RN(n8), .Q(REG1[6]) );
  DFFRQX2M \memory_reg[1][7]  ( .D(n63), .CK(CLK), .RN(n8), .Q(REG1[7]) );
  DFFRQX2M \memory_reg[2][3]  ( .D(n67), .CK(CLK), .RN(n9), .Q(REG2[3]) );
  DFFRQX2M \memory_reg[2][2]  ( .D(n66), .CK(CLK), .RN(n8), .Q(REG2[2]) );
  DFFRQX2M \memory_reg[2][6]  ( .D(n70), .CK(CLK), .RN(n8), .Q(REG2[6]) );
  DFFRQX2M \memory_reg[2][5]  ( .D(n69), .CK(CLK), .RN(n8), .Q(REG2[5]) );
  DFFRQX2M \memory_reg[2][4]  ( .D(n68), .CK(CLK), .RN(n8), .Q(REG2[4]) );
  DFFRQX1M \memory_reg[1][3]  ( .D(n59), .CK(CLK), .RN(RST), .Q(REG1[3]) );
  DFFRX1M \memory_reg[0][4]  ( .D(n52), .CK(CLK), .RN(n8), .Q(REG0[4]), .QN(
        n21) );
  DFFRX1M \memory_reg[0][3]  ( .D(n51), .CK(CLK), .RN(n7), .Q(REG0[3]), .QN(
        n198) );
  DFFRX1M \memory_reg[0][0]  ( .D(n48), .CK(CLK), .RN(n8), .Q(REG0[0]), .QN(
        n196) );
  DFFRX1M \memory_reg[1][5]  ( .D(n61), .CK(CLK), .RN(n7), .Q(REG1[5]), .QN(
        n22) );
  DFFRX1M \memory_reg[1][0]  ( .D(n56), .CK(CLK), .RN(n7), .Q(REG1[0]), .QN(
        n204) );
  DFFRX1M \memory_reg[1][1]  ( .D(n57), .CK(CLK), .RN(n7), .Q(REG1[1]), .QN(
        n201) );
  DFFRX1M \memory_reg[3][4]  ( .D(n76), .CK(CLK), .RN(n7), .Q(REG3[4]), .QN(
        n215) );
  DFFRX1M \RdData_reg[7]  ( .D(n406), .CK(CLK), .RN(n7), .Q(RdData[7]), .QN(
        n396) );
  DFFRX1M \RdData_reg[6]  ( .D(n397), .CK(CLK), .RN(n7), .Q(RdData[6]), .QN(
        n360) );
  DFFRX1M \RdData_reg[3]  ( .D(n398), .CK(CLK), .RN(n7), .Q(RdData[3]), .QN(
        n392) );
  DFFRX1M \RdData_reg[2]  ( .D(n403), .CK(CLK), .RN(n7), .Q(RdData[2]), .QN(
        n391) );
  DFFRX1M \RdData_reg[1]  ( .D(n405), .CK(CLK), .RN(n7), .Q(RdData[1]), .QN(
        n390) );
  DFFRX1M \RdData_reg[0]  ( .D(n404), .CK(CLK), .RN(n8), .Q(RdData[0]), .QN(
        n389) );
  DFFRX1M \RdData_reg[4]  ( .D(n407), .CK(CLK), .RN(n7), .Q(RdData[4]), .QN(
        n393) );
  DFFRX1M \RdData_reg[5]  ( .D(n402), .CK(CLK), .RN(n7), .Q(RdData[5]), .QN(
        n395) );
  NOR2BX2M U1 ( .AN(Address[3]), .B(Address[0]), .Y(n263) );
  NOR2X2M U2 ( .A(n241), .B(Address[3]), .Y(n246) );
  NOR3X2M U3 ( .A(n242), .B(Address[2]), .C(n240), .Y(n251) );
  NOR3X2M U4 ( .A(Address[1]), .B(Address[2]), .C(n242), .Y(n254) );
  NOR3X2M U5 ( .A(n242), .B(Address[1]), .C(n239), .Y(n247) );
  NOR2X2M U6 ( .A(Address[0]), .B(Address[3]), .Y(n249) );
  INVX2M U7 ( .A(n270), .Y(n6) );
  INVX2M U8 ( .A(n252), .Y(n234) );
  INVX2M U9 ( .A(n255), .Y(n233) );
  INVX2M U10 ( .A(n245), .Y(n231) );
  INVX2M U11 ( .A(n341), .Y(n226) );
  INVX2M U12 ( .A(n339), .Y(n227) );
  INVX2M U13 ( .A(n346), .Y(n228) );
  INVX2M U14 ( .A(n340), .Y(n223) );
  INVX2M U15 ( .A(n337), .Y(n225) );
  INVX2M U16 ( .A(n253), .Y(n229) );
  INVX2M U17 ( .A(n5), .Y(n230) );
  INVX2M U18 ( .A(n267), .Y(n236) );
  NOR3X2M U19 ( .A(n240), .B(n242), .C(n239), .Y(n338) );
  NAND2X2M U20 ( .A(n247), .B(n249), .Y(n248) );
  NAND2X2M U21 ( .A(n1), .B(n254), .Y(n344) );
  NAND2X2M U22 ( .A(n263), .B(n254), .Y(n345) );
  NAND2X2M U23 ( .A(n1), .B(n251), .Y(n342) );
  NAND2X2M U24 ( .A(n263), .B(n251), .Y(n343) );
  NAND2X2M U25 ( .A(n254), .B(n246), .Y(n253) );
  NAND2X2M U26 ( .A(n338), .B(n249), .Y(n244) );
  NAND2X2M U27 ( .A(n246), .B(n247), .Y(n245) );
  NAND2X2M U28 ( .A(n254), .B(n249), .Y(n255) );
  NAND2X2M U29 ( .A(n251), .B(n249), .Y(n252) );
  NAND2X2M U30 ( .A(n1), .B(n247), .Y(n340) );
  NAND2X2M U31 ( .A(n263), .B(n247), .Y(n341) );
  NAND2X2M U32 ( .A(n1), .B(n338), .Y(n337) );
  NAND2X2M U33 ( .A(n263), .B(n338), .Y(n339) );
  NAND2X2M U34 ( .A(n246), .B(n338), .Y(n346) );
  INVX2M U35 ( .A(Address[0]), .Y(n241) );
  INVX2M U36 ( .A(n271), .Y(n238) );
  INVX2M U37 ( .A(n266), .Y(n235) );
  INVX2M U38 ( .A(n256), .Y(n242) );
  BUFX2M U39 ( .A(n250), .Y(n5) );
  NAND2X2M U40 ( .A(n251), .B(n246), .Y(n250) );
  INVX2M U41 ( .A(WrEn), .Y(n243) );
  BUFX2M U42 ( .A(n270), .Y(n2) );
  NOR3X2M U43 ( .A(n239), .B(n240), .C(n257), .Y(n270) );
  INVX2M U44 ( .A(n249), .Y(n232) );
  BUFX2M U45 ( .A(n17), .Y(n8) );
  BUFX2M U46 ( .A(n17), .Y(n9) );
  BUFX2M U47 ( .A(n16), .Y(n10) );
  BUFX2M U48 ( .A(n16), .Y(n11) );
  BUFX2M U49 ( .A(n16), .Y(n12) );
  BUFX2M U50 ( .A(n15), .Y(n13) );
  BUFX2M U51 ( .A(n15), .Y(n14) );
  BUFX2M U52 ( .A(n17), .Y(n7) );
  NOR3X2M U53 ( .A(n240), .B(Address[2]), .C(n257), .Y(n267) );
  INVX2M U54 ( .A(Address[1]), .Y(n240) );
  NOR3X2M U55 ( .A(n240), .B(Address[2]), .C(n257), .Y(n3) );
  NOR3X2M U56 ( .A(Address[1]), .B(Address[2]), .C(n257), .Y(n266) );
  NOR3X2M U57 ( .A(Address[1]), .B(Address[2]), .C(n257), .Y(n4) );
  NOR3X2M U58 ( .A(n239), .B(Address[1]), .C(n257), .Y(n271) );
  NAND2X2M U59 ( .A(RdEn), .B(n243), .Y(n257) );
  INVX2M U60 ( .A(Address[2]), .Y(n239) );
  OAI22X1M U61 ( .A0(n234), .A1(n213), .B0(n218), .B1(n252), .Y(n68) );
  OAI22X1M U62 ( .A0(n234), .A1(n212), .B0(n217), .B1(n252), .Y(n69) );
  OAI22X1M U63 ( .A0(n234), .A1(n211), .B0(n216), .B1(n252), .Y(n70) );
  OAI22X1M U64 ( .A0(n234), .A1(n210), .B0(n219), .B1(n252), .Y(n67) );
  OAI22X1M U65 ( .A0(n234), .A1(n209), .B0(n220), .B1(n252), .Y(n66) );
  OAI22X1M U66 ( .A0(n233), .A1(n208), .B0(n216), .B1(n255), .Y(n54) );
  OAI22X1M U67 ( .A0(n233), .A1(n207), .B0(n214), .B1(n255), .Y(n55) );
  OAI22X1M U68 ( .A0(n233), .A1(n206), .B0(n217), .B1(n255), .Y(n53) );
  OAI22X1M U69 ( .A0(n233), .A1(n205), .B0(n220), .B1(n255), .Y(n50) );
  OAI22X1M U70 ( .A0(n233), .A1(n203), .B0(n221), .B1(n255), .Y(n49) );
  OAI22X1M U71 ( .A0(n234), .A1(n202), .B0(n221), .B1(n252), .Y(n65) );
  OAI22X1M U72 ( .A0(n231), .A1(n28), .B0(n245), .B1(n218), .Y(n92) );
  OAI22X1M U73 ( .A0(n231), .A1(n27), .B0(n245), .B1(n216), .Y(n94) );
  OAI22X1M U74 ( .A0(n231), .A1(n26), .B0(n245), .B1(n214), .Y(n95) );
  OAI22X1M U75 ( .A0(n231), .A1(n19), .B0(n245), .B1(n217), .Y(n93) );
  OAI22X1M U76 ( .A0(n231), .A1(n25), .B0(n222), .B1(n245), .Y(n88) );
  OAI22X1M U77 ( .A0(n231), .A1(n24), .B0(n221), .B1(n245), .Y(n89) );
  OAI22X1M U78 ( .A0(n231), .A1(n23), .B0(n220), .B1(n245), .Y(n90) );
  OAI22X1M U79 ( .A0(n231), .A1(n20), .B0(n219), .B1(n245), .Y(n91) );
  OAI22X1M U80 ( .A0(n226), .A1(n181), .B0(n222), .B1(n341), .Y(n144) );
  OAI22X1M U81 ( .A0(n226), .A1(n180), .B0(n221), .B1(n341), .Y(n145) );
  OAI22X1M U82 ( .A0(n226), .A1(n179), .B0(n220), .B1(n341), .Y(n146) );
  OAI22X1M U83 ( .A0(n226), .A1(n178), .B0(n219), .B1(n341), .Y(n147) );
  OAI22X1M U84 ( .A0(n226), .A1(n177), .B0(n218), .B1(n341), .Y(n148) );
  OAI22X1M U85 ( .A0(n226), .A1(n176), .B0(n217), .B1(n341), .Y(n149) );
  OAI22X1M U86 ( .A0(n226), .A1(n46), .B0(n216), .B1(n341), .Y(n150) );
  OAI22X1M U87 ( .A0(n226), .A1(n45), .B0(n214), .B1(n341), .Y(n151) );
  OAI22X1M U88 ( .A0(n227), .A1(n44), .B0(n219), .B1(n339), .Y(n163) );
  OAI22X1M U89 ( .A0(n227), .A1(n43), .B0(n222), .B1(n339), .Y(n160) );
  OAI22X1M U90 ( .A0(n227), .A1(n42), .B0(n221), .B1(n339), .Y(n161) );
  OAI22X1M U91 ( .A0(n227), .A1(n41), .B0(n220), .B1(n339), .Y(n162) );
  OAI22X1M U92 ( .A0(n227), .A1(n40), .B0(n218), .B1(n339), .Y(n164) );
  OAI22X1M U93 ( .A0(n227), .A1(n39), .B0(n217), .B1(n339), .Y(n165) );
  OAI22X1M U94 ( .A0(n227), .A1(n38), .B0(n216), .B1(n339), .Y(n166) );
  OAI22X1M U95 ( .A0(n227), .A1(n37), .B0(n214), .B1(n339), .Y(n167) );
  OAI22X1M U96 ( .A0(n228), .A1(n36), .B0(n222), .B1(n346), .Y(n104) );
  OAI22X1M U97 ( .A0(n228), .A1(n35), .B0(n221), .B1(n346), .Y(n105) );
  OAI22X1M U98 ( .A0(n228), .A1(n34), .B0(n220), .B1(n346), .Y(n106) );
  OAI22X1M U99 ( .A0(n228), .A1(n33), .B0(n219), .B1(n346), .Y(n107) );
  OAI22X1M U100 ( .A0(n228), .A1(n32), .B0(n218), .B1(n346), .Y(n108) );
  OAI22X1M U101 ( .A0(n228), .A1(n31), .B0(n216), .B1(n346), .Y(n110) );
  OAI22X1M U102 ( .A0(n228), .A1(n30), .B0(n214), .B1(n346), .Y(n111) );
  OAI22X1M U103 ( .A0(n228), .A1(n29), .B0(n217), .B1(n346), .Y(n109) );
  OAI22X1M U104 ( .A0(n225), .A1(n200), .B0(n222), .B1(n337), .Y(n168) );
  OAI22X1M U105 ( .A0(n225), .A1(n199), .B0(n221), .B1(n337), .Y(n169) );
  OAI22X1M U106 ( .A0(n225), .A1(n197), .B0(n220), .B1(n337), .Y(n170) );
  OAI22X1M U107 ( .A0(n225), .A1(n195), .B0(n219), .B1(n337), .Y(n171) );
  OAI22X1M U108 ( .A0(n225), .A1(n193), .B0(n218), .B1(n337), .Y(n172) );
  OAI22X1M U109 ( .A0(n225), .A1(n192), .B0(n217), .B1(n337), .Y(n173) );
  OAI22X1M U110 ( .A0(n225), .A1(n191), .B0(n216), .B1(n337), .Y(n174) );
  OAI22X1M U111 ( .A0(n225), .A1(n190), .B0(n214), .B1(n337), .Y(n175) );
  OAI22X1M U112 ( .A0(n223), .A1(n189), .B0(n222), .B1(n340), .Y(n152) );
  OAI22X1M U113 ( .A0(n223), .A1(n188), .B0(n221), .B1(n340), .Y(n153) );
  OAI22X1M U114 ( .A0(n223), .A1(n187), .B0(n220), .B1(n340), .Y(n154) );
  OAI22X1M U115 ( .A0(n223), .A1(n186), .B0(n219), .B1(n340), .Y(n155) );
  OAI22X1M U116 ( .A0(n223), .A1(n185), .B0(n218), .B1(n340), .Y(n156) );
  OAI22X1M U117 ( .A0(n223), .A1(n184), .B0(n217), .B1(n340), .Y(n157) );
  OAI22X1M U118 ( .A0(n223), .A1(n183), .B0(n216), .B1(n340), .Y(n158) );
  OAI22X1M U119 ( .A0(n223), .A1(n182), .B0(n214), .B1(n340), .Y(n159) );
  NOR2X2M U120 ( .A(n243), .B(RdEn), .Y(n256) );
  BUFX2M U121 ( .A(n261), .Y(n1) );
  NOR2BX2M U122 ( .AN(Address[3]), .B(n241), .Y(n261) );
  INVX2M U123 ( .A(WrData[0]), .Y(n222) );
  INVX2M U124 ( .A(WrData[1]), .Y(n221) );
  INVX2M U125 ( .A(WrData[5]), .Y(n217) );
  INVX2M U126 ( .A(WrData[2]), .Y(n220) );
  INVX2M U127 ( .A(WrData[3]), .Y(n219) );
  INVX2M U128 ( .A(WrData[4]), .Y(n218) );
  INVX2M U129 ( .A(WrData[6]), .Y(n216) );
  INVX2M U130 ( .A(WrData[7]), .Y(n214) );
  BUFX2M U131 ( .A(RST), .Y(n16) );
  BUFX2M U132 ( .A(RST), .Y(n15) );
  BUFX2M U133 ( .A(RST), .Y(n17) );
  OAI221X1M U134 ( .A0(n6), .A1(n29), .B0(n19), .B1(n238), .C0(n316), .Y(n311)
         );
  OA22X2M U135 ( .A0(n235), .A1(n22), .B0(n236), .B1(n336), .Y(n316) );
  OAI221X1M U136 ( .A0(n309), .A1(n232), .B0(n395), .B1(n242), .C0(n310), .Y(
        n402) );
  AOI221XLM U137 ( .A0(\memory[6][5] ), .A1(n2), .B0(n271), .B1(\memory[4][5] ), .C0(n317), .Y(n309) );
  AOI222X1M U138 ( .A0(n246), .A1(n311), .B0(n1), .B1(n312), .C0(n263), .C1(
        n313), .Y(n310) );
  OAI22X1M U139 ( .A0(n212), .A1(n236), .B0(n206), .B1(n235), .Y(n317) );
  OAI221X1M U140 ( .A0(n6), .A1(n36), .B0(n25), .B1(n238), .C0(n298), .Y(n293)
         );
  AOI2BB2XLM U141 ( .B0(n267), .B1(REG3[0]), .A0N(n235), .A1N(n204), .Y(n298)
         );
  OAI221X1M U142 ( .A0(n6), .A1(n35), .B0(n24), .B1(n238), .C0(n289), .Y(n284)
         );
  AOI2BB2XLM U143 ( .B0(n3), .B1(REG3[1]), .A0N(n235), .A1N(n201), .Y(n289) );
  OAI221X1M U144 ( .A0(n6), .A1(n34), .B0(n23), .B1(n238), .C0(n307), .Y(n302)
         );
  AOI22X1M U145 ( .A0(n266), .A1(REG1[2]), .B0(n267), .B1(REG3[2]), .Y(n307)
         );
  OAI221X1M U146 ( .A0(n6), .A1(n33), .B0(n20), .B1(n238), .C0(n325), .Y(n320)
         );
  AOI22X1M U147 ( .A0(n4), .A1(REG1[3]), .B0(n3), .B1(REG3[3]), .Y(n325) );
  OAI221X1M U148 ( .A0(n6), .A1(n32), .B0(n28), .B1(n238), .C0(n269), .Y(n260)
         );
  AOI2BB2XLM U149 ( .B0(n266), .B1(REG1[4]), .A0N(n236), .A1N(n215), .Y(n269)
         );
  OAI221X1M U150 ( .A0(n6), .A1(n31), .B0(n27), .B1(n238), .C0(n334), .Y(n329)
         );
  AOI22X1M U151 ( .A0(n266), .A1(REG1[6]), .B0(n267), .B1(REG3[6]), .Y(n334)
         );
  OAI221X1M U152 ( .A0(n6), .A1(n30), .B0(n26), .B1(n238), .C0(n280), .Y(n275)
         );
  AOI22X1M U153 ( .A0(n4), .A1(REG1[7]), .B0(n3), .B1(REG3[7]), .Y(n280) );
  OAI221X1M U154 ( .A0(n6), .A1(n43), .B0(n238), .B1(n181), .C0(n296), .Y(n295) );
  AOI22X1M U155 ( .A0(\memory[8][0] ), .A1(n4), .B0(\memory[10][0] ), .B1(n3), 
        .Y(n296) );
  OAI221X1M U156 ( .A0(n6), .A1(n42), .B0(n238), .B1(n180), .C0(n287), .Y(n286) );
  AOI22X1M U157 ( .A0(\memory[8][1] ), .A1(n4), .B0(\memory[10][1] ), .B1(n3), 
        .Y(n287) );
  OAI221X1M U158 ( .A0(n6), .A1(n41), .B0(n238), .B1(n179), .C0(n305), .Y(n304) );
  AOI22X1M U159 ( .A0(\memory[8][2] ), .A1(n4), .B0(\memory[10][2] ), .B1(n3), 
        .Y(n305) );
  OAI221X1M U160 ( .A0(n6), .A1(n44), .B0(n238), .B1(n178), .C0(n323), .Y(n322) );
  AOI22X1M U161 ( .A0(\memory[8][3] ), .A1(n4), .B0(\memory[10][3] ), .B1(n3), 
        .Y(n323) );
  OAI221X1M U162 ( .A0(n6), .A1(n40), .B0(n238), .B1(n177), .C0(n265), .Y(n264) );
  AOI22X1M U163 ( .A0(\memory[8][4] ), .A1(n4), .B0(\memory[10][4] ), .B1(n3), 
        .Y(n265) );
  OAI221X1M U164 ( .A0(n6), .A1(n39), .B0(n238), .B1(n176), .C0(n314), .Y(n313) );
  AOI22X1M U165 ( .A0(\memory[8][5] ), .A1(n4), .B0(\memory[10][5] ), .B1(n3), 
        .Y(n314) );
  OAI221X1M U166 ( .A0(n6), .A1(n38), .B0(n238), .B1(n46), .C0(n332), .Y(n331)
         );
  AOI22X1M U167 ( .A0(\memory[8][6] ), .A1(n4), .B0(\memory[10][6] ), .B1(n3), 
        .Y(n332) );
  OAI221X1M U168 ( .A0(n6), .A1(n37), .B0(n238), .B1(n45), .C0(n278), .Y(n277)
         );
  AOI22X1M U169 ( .A0(\memory[8][7] ), .A1(n4), .B0(\memory[10][7] ), .B1(n3), 
        .Y(n278) );
  OAI221X1M U170 ( .A0(n6), .A1(n200), .B0(n238), .B1(n189), .C0(n297), .Y(
        n294) );
  AOI22X1M U171 ( .A0(\memory[9][0] ), .A1(n266), .B0(\memory[11][0] ), .B1(
        n267), .Y(n297) );
  OAI221X1M U172 ( .A0(n6), .A1(n199), .B0(n238), .B1(n188), .C0(n288), .Y(
        n285) );
  AOI22X1M U173 ( .A0(\memory[9][1] ), .A1(n266), .B0(\memory[11][1] ), .B1(
        n267), .Y(n288) );
  OAI221X1M U174 ( .A0(n6), .A1(n197), .B0(n238), .B1(n187), .C0(n306), .Y(
        n303) );
  AOI22X1M U175 ( .A0(\memory[9][2] ), .A1(n266), .B0(\memory[11][2] ), .B1(
        n267), .Y(n306) );
  OAI221X1M U176 ( .A0(n6), .A1(n195), .B0(n238), .B1(n186), .C0(n324), .Y(
        n321) );
  AOI22X1M U177 ( .A0(\memory[9][3] ), .A1(n4), .B0(\memory[11][3] ), .B1(n3), 
        .Y(n324) );
  OAI221X1M U178 ( .A0(n6), .A1(n193), .B0(n238), .B1(n185), .C0(n268), .Y(
        n262) );
  AOI22X1M U179 ( .A0(\memory[9][4] ), .A1(n266), .B0(\memory[11][4] ), .B1(
        n267), .Y(n268) );
  OAI221X1M U180 ( .A0(n6), .A1(n192), .B0(n238), .B1(n184), .C0(n315), .Y(
        n312) );
  AOI22X1M U181 ( .A0(\memory[9][5] ), .A1(n4), .B0(\memory[11][5] ), .B1(n267), .Y(n315) );
  OAI221X1M U182 ( .A0(n6), .A1(n191), .B0(n238), .B1(n183), .C0(n333), .Y(
        n330) );
  AOI22X1M U183 ( .A0(\memory[9][6] ), .A1(n4), .B0(\memory[11][6] ), .B1(n3), 
        .Y(n333) );
  OAI221X1M U184 ( .A0(n6), .A1(n190), .B0(n238), .B1(n182), .C0(n279), .Y(
        n276) );
  AOI22X1M U185 ( .A0(\memory[9][7] ), .A1(n266), .B0(\memory[11][7] ), .B1(
        n267), .Y(n279) );
  OAI221X1M U186 ( .A0(n291), .A1(n232), .B0(n389), .B1(n242), .C0(n292), .Y(
        n404) );
  AOI221XLM U187 ( .A0(n2), .A1(\memory[6][0] ), .B0(n271), .B1(\memory[4][0] ), .C0(n299), .Y(n291) );
  AOI222X1M U188 ( .A0(n246), .A1(n293), .B0(n1), .B1(n294), .C0(n263), .C1(
        n295), .Y(n292) );
  OAI22X1M U189 ( .A0(n194), .A1(n236), .B0(n196), .B1(n235), .Y(n299) );
  OAI221X1M U190 ( .A0(n282), .A1(n232), .B0(n390), .B1(n242), .C0(n283), .Y(
        n405) );
  AOI221XLM U191 ( .A0(n2), .A1(\memory[6][1] ), .B0(n271), .B1(\memory[4][1] ), .C0(n290), .Y(n282) );
  AOI222X1M U192 ( .A0(n246), .A1(n284), .B0(n1), .B1(n285), .C0(n263), .C1(
        n286), .Y(n283) );
  OAI22X1M U193 ( .A0(n202), .A1(n236), .B0(n203), .B1(n235), .Y(n290) );
  OAI221X1M U194 ( .A0(n300), .A1(n232), .B0(n391), .B1(n242), .C0(n301), .Y(
        n403) );
  AOI221XLM U195 ( .A0(n2), .A1(\memory[6][2] ), .B0(n271), .B1(\memory[4][2] ), .C0(n308), .Y(n300) );
  AOI222X1M U196 ( .A0(n246), .A1(n302), .B0(n1), .B1(n303), .C0(n263), .C1(
        n304), .Y(n301) );
  OAI22X1M U197 ( .A0(n209), .A1(n236), .B0(n205), .B1(n235), .Y(n308) );
  OAI221X1M U198 ( .A0(n318), .A1(n232), .B0(n392), .B1(n242), .C0(n319), .Y(
        n398) );
  AOI221XLM U199 ( .A0(n2), .A1(\memory[6][3] ), .B0(n271), .B1(\memory[4][3] ), .C0(n326), .Y(n318) );
  AOI222X1M U200 ( .A0(n246), .A1(n320), .B0(n1), .B1(n321), .C0(n263), .C1(
        n322), .Y(n319) );
  OAI22X1M U201 ( .A0(n210), .A1(n236), .B0(n198), .B1(n235), .Y(n326) );
  OAI221X1M U202 ( .A0(n258), .A1(n232), .B0(n393), .B1(n242), .C0(n259), .Y(
        n407) );
  AOI221XLM U203 ( .A0(\memory[6][4] ), .A1(n2), .B0(n271), .B1(\memory[4][4] ), .C0(n272), .Y(n258) );
  AOI222X1M U204 ( .A0(n246), .A1(n260), .B0(n1), .B1(n262), .C0(n263), .C1(
        n264), .Y(n259) );
  OAI22X1M U205 ( .A0(n213), .A1(n236), .B0(n21), .B1(n235), .Y(n272) );
  OAI221X1M U206 ( .A0(n327), .A1(n232), .B0(n360), .B1(n242), .C0(n328), .Y(
        n397) );
  AOI221XLM U207 ( .A0(\memory[6][6] ), .A1(n2), .B0(n271), .B1(\memory[4][6] ), .C0(n335), .Y(n327) );
  AOI222X1M U208 ( .A0(n246), .A1(n329), .B0(n1), .B1(n330), .C0(n263), .C1(
        n331), .Y(n328) );
  OAI22X1M U209 ( .A0(n211), .A1(n236), .B0(n208), .B1(n235), .Y(n335) );
  OAI221X1M U210 ( .A0(n273), .A1(n232), .B0(n396), .B1(n242), .C0(n274), .Y(
        n406) );
  AOI221XLM U211 ( .A0(\memory[6][7] ), .A1(n2), .B0(n271), .B1(\memory[4][7] ), .C0(n281), .Y(n273) );
  AOI222X1M U212 ( .A0(n246), .A1(n275), .B0(n1), .B1(n276), .C0(n263), .C1(
        n277), .Y(n274) );
  OAI22X1M U213 ( .A0(n224), .A1(n236), .B0(n207), .B1(n235), .Y(n281) );
  OAI22X1M U214 ( .A0(n204), .A1(n229), .B0(n222), .B1(n253), .Y(n56) );
  OAI22X1M U215 ( .A0(n201), .A1(n229), .B0(n221), .B1(n253), .Y(n57) );
  OAI22X1M U216 ( .A0(n22), .A1(n229), .B0(n217), .B1(n253), .Y(n61) );
  OAI22X1M U217 ( .A0(n224), .A1(n234), .B0(n214), .B1(n252), .Y(n71) );
  OAI22X1M U218 ( .A0(n194), .A1(n234), .B0(n222), .B1(n252), .Y(n64) );
  OAI22X1M U219 ( .A0(n198), .A1(n233), .B0(n219), .B1(n255), .Y(n51) );
  OAI22X1M U220 ( .A0(n21), .A1(n233), .B0(n218), .B1(n255), .Y(n52) );
  OAI22X1M U221 ( .A0(n196), .A1(n233), .B0(n222), .B1(n255), .Y(n48) );
  OAI22X1M U222 ( .A0(n336), .A1(n230), .B0(n217), .B1(n5), .Y(n77) );
  OAI22X1M U223 ( .A0(n215), .A1(n230), .B0(n218), .B1(n5), .Y(n76) );
  OAI2BB2X1M U224 ( .B0(n244), .B1(n222), .A0N(n244), .A1N(\memory[6][0] ), 
        .Y(n96) );
  OAI2BB2X1M U225 ( .B0(n244), .B1(n221), .A0N(n244), .A1N(\memory[6][1] ), 
        .Y(n97) );
  OAI2BB2X1M U226 ( .B0(n244), .B1(n220), .A0N(n244), .A1N(\memory[6][2] ), 
        .Y(n98) );
  OAI2BB2X1M U227 ( .B0(n244), .B1(n219), .A0N(n244), .A1N(\memory[6][3] ), 
        .Y(n99) );
  OAI2BB2X1M U228 ( .B0(n244), .B1(n218), .A0N(n244), .A1N(\memory[6][4] ), 
        .Y(n100) );
  OAI2BB2X1M U229 ( .B0(n244), .B1(n217), .A0N(n244), .A1N(\memory[6][5] ), 
        .Y(n101) );
  OAI2BB2X1M U230 ( .B0(n244), .B1(n216), .A0N(n244), .A1N(\memory[6][6] ), 
        .Y(n102) );
  OAI2BB2X1M U231 ( .B0(n244), .B1(n214), .A0N(n244), .A1N(\memory[6][7] ), 
        .Y(n103) );
  OAI2BB2X1M U232 ( .B0(n222), .B1(n248), .A0N(n248), .A1N(\memory[4][0] ), 
        .Y(n80) );
  OAI2BB2X1M U233 ( .B0(n221), .B1(n248), .A0N(n248), .A1N(\memory[4][1] ), 
        .Y(n81) );
  OAI2BB2X1M U234 ( .B0(n220), .B1(n248), .A0N(n248), .A1N(\memory[4][2] ), 
        .Y(n82) );
  OAI2BB2X1M U235 ( .B0(n219), .B1(n248), .A0N(n248), .A1N(\memory[4][3] ), 
        .Y(n83) );
  OAI2BB2X1M U236 ( .B0(n218), .B1(n248), .A0N(n248), .A1N(\memory[4][4] ), 
        .Y(n84) );
  OAI2BB2X1M U237 ( .B0(n217), .B1(n248), .A0N(n248), .A1N(\memory[4][5] ), 
        .Y(n85) );
  OAI2BB2X1M U238 ( .B0(n216), .B1(n248), .A0N(n248), .A1N(\memory[4][6] ), 
        .Y(n86) );
  OAI2BB2X1M U239 ( .B0(n214), .B1(n248), .A0N(n248), .A1N(\memory[4][7] ), 
        .Y(n87) );
  OAI2BB2X1M U240 ( .B0(n216), .B1(n253), .A0N(n253), .A1N(REG1[6]), .Y(n62)
         );
  OAI2BB2X1M U241 ( .B0(n218), .B1(n253), .A0N(n253), .A1N(REG1[4]), .Y(n60)
         );
  OAI2BB2X1M U242 ( .B0(n214), .B1(n253), .A0N(n253), .A1N(REG1[7]), .Y(n63)
         );
  OAI2BB2X1M U243 ( .B0(n220), .B1(n253), .A0N(n253), .A1N(REG1[2]), .Y(n58)
         );
  OAI2BB2X1M U244 ( .B0(n219), .B1(n253), .A0N(n253), .A1N(REG1[3]), .Y(n59)
         );
  OAI2BB2X1M U245 ( .B0(n222), .B1(n345), .A0N(n345), .A1N(\memory[8][0] ), 
        .Y(n112) );
  OAI2BB2X1M U246 ( .B0(n221), .B1(n345), .A0N(n345), .A1N(\memory[8][1] ), 
        .Y(n113) );
  OAI2BB2X1M U247 ( .B0(n220), .B1(n345), .A0N(n345), .A1N(\memory[8][2] ), 
        .Y(n114) );
  OAI2BB2X1M U248 ( .B0(n219), .B1(n345), .A0N(n345), .A1N(\memory[8][3] ), 
        .Y(n115) );
  OAI2BB2X1M U249 ( .B0(n218), .B1(n345), .A0N(n345), .A1N(\memory[8][4] ), 
        .Y(n116) );
  OAI2BB2X1M U250 ( .B0(n217), .B1(n345), .A0N(n345), .A1N(\memory[8][5] ), 
        .Y(n117) );
  OAI2BB2X1M U251 ( .B0(n216), .B1(n345), .A0N(n345), .A1N(\memory[8][6] ), 
        .Y(n118) );
  OAI2BB2X1M U252 ( .B0(n214), .B1(n345), .A0N(n345), .A1N(\memory[8][7] ), 
        .Y(n119) );
  OAI2BB2X1M U253 ( .B0(n222), .B1(n343), .A0N(n343), .A1N(\memory[10][0] ), 
        .Y(n128) );
  OAI2BB2X1M U254 ( .B0(n221), .B1(n343), .A0N(n343), .A1N(\memory[10][1] ), 
        .Y(n129) );
  OAI2BB2X1M U255 ( .B0(n220), .B1(n343), .A0N(n343), .A1N(\memory[10][2] ), 
        .Y(n130) );
  OAI2BB2X1M U256 ( .B0(n219), .B1(n343), .A0N(n343), .A1N(\memory[10][3] ), 
        .Y(n131) );
  OAI2BB2X1M U257 ( .B0(n218), .B1(n343), .A0N(n343), .A1N(\memory[10][4] ), 
        .Y(n132) );
  OAI2BB2X1M U258 ( .B0(n217), .B1(n343), .A0N(n343), .A1N(\memory[10][5] ), 
        .Y(n133) );
  OAI2BB2X1M U259 ( .B0(n216), .B1(n343), .A0N(n343), .A1N(\memory[10][6] ), 
        .Y(n134) );
  OAI2BB2X1M U260 ( .B0(n214), .B1(n343), .A0N(n343), .A1N(\memory[10][7] ), 
        .Y(n135) );
  OAI2BB2X1M U261 ( .B0(n219), .B1(n342), .A0N(n342), .A1N(\memory[11][3] ), 
        .Y(n139) );
  OAI2BB2X1M U262 ( .B0(n222), .B1(n342), .A0N(n342), .A1N(\memory[11][0] ), 
        .Y(n136) );
  OAI2BB2X1M U263 ( .B0(n221), .B1(n342), .A0N(n342), .A1N(\memory[11][1] ), 
        .Y(n137) );
  OAI2BB2X1M U264 ( .B0(n220), .B1(n342), .A0N(n342), .A1N(\memory[11][2] ), 
        .Y(n138) );
  OAI2BB2X1M U265 ( .B0(n218), .B1(n342), .A0N(n342), .A1N(\memory[11][4] ), 
        .Y(n140) );
  OAI2BB2X1M U266 ( .B0(n217), .B1(n342), .A0N(n342), .A1N(\memory[11][5] ), 
        .Y(n141) );
  OAI2BB2X1M U267 ( .B0(n216), .B1(n342), .A0N(n342), .A1N(\memory[11][6] ), 
        .Y(n142) );
  OAI2BB2X1M U268 ( .B0(n214), .B1(n342), .A0N(n342), .A1N(\memory[11][7] ), 
        .Y(n143) );
  OAI2BB2X1M U269 ( .B0(n222), .B1(n344), .A0N(n344), .A1N(\memory[9][0] ), 
        .Y(n120) );
  OAI2BB2X1M U270 ( .B0(n221), .B1(n344), .A0N(n344), .A1N(\memory[9][1] ), 
        .Y(n121) );
  OAI2BB2X1M U271 ( .B0(n220), .B1(n344), .A0N(n344), .A1N(\memory[9][2] ), 
        .Y(n122) );
  OAI2BB2X1M U272 ( .B0(n219), .B1(n344), .A0N(n344), .A1N(\memory[9][3] ), 
        .Y(n123) );
  OAI2BB2X1M U273 ( .B0(n218), .B1(n344), .A0N(n344), .A1N(\memory[9][4] ), 
        .Y(n124) );
  OAI2BB2X1M U274 ( .B0(n217), .B1(n344), .A0N(n344), .A1N(\memory[9][5] ), 
        .Y(n125) );
  OAI2BB2X1M U275 ( .B0(n216), .B1(n344), .A0N(n344), .A1N(\memory[9][6] ), 
        .Y(n126) );
  OAI2BB2X1M U276 ( .B0(n214), .B1(n344), .A0N(n344), .A1N(\memory[9][7] ), 
        .Y(n127) );
  OAI2BB2X1M U277 ( .B0(n220), .B1(n5), .A0N(n5), .A1N(REG3[2]), .Y(n74) );
  OAI2BB2X1M U278 ( .B0(n219), .B1(n5), .A0N(n5), .A1N(REG3[3]), .Y(n75) );
  OAI2BB2X1M U279 ( .B0(n222), .B1(n5), .A0N(n5), .A1N(REG3[0]), .Y(n72) );
  OAI2BB2X1M U280 ( .B0(n221), .B1(n5), .A0N(n5), .A1N(REG3[1]), .Y(n73) );
  OAI2BB2X1M U281 ( .B0(n214), .B1(n5), .A0N(n5), .A1N(REG3[7]), .Y(n79) );
  OAI2BB2X1M U282 ( .B0(n216), .B1(n5), .A0N(n5), .A1N(REG3[6]), .Y(n78) );
  OAI2BB1X2M U283 ( .A0N(RdData_Valid), .A1N(n256), .B0(n257), .Y(n47) );
  INVX2M U284 ( .A(REG2[4]), .Y(n213) );
  INVX2M U285 ( .A(REG2[5]), .Y(n212) );
  INVX2M U286 ( .A(REG2[6]), .Y(n211) );
  INVX2M U287 ( .A(REG2[2]), .Y(n209) );
  INVX2M U288 ( .A(REG2[3]), .Y(n210) );
  INVX2M U289 ( .A(REG0[1]), .Y(n203) );
  INVX2M U290 ( .A(REG0[2]), .Y(n205) );
  INVX2M U291 ( .A(REG0[5]), .Y(n206) );
  INVX2M U292 ( .A(REG0[6]), .Y(n208) );
  INVX2M U293 ( .A(REG0[7]), .Y(n207) );
  INVX2M U294 ( .A(REG2[1]), .Y(n202) );
  INVX2M U295 ( .A(n362), .Y(n25) );
  INVX2M U296 ( .A(n364), .Y(n24) );
  INVX2M U297 ( .A(n366), .Y(n23) );
  INVX2M U298 ( .A(n368), .Y(n20) );
  INVX2M U299 ( .A(n370), .Y(n28) );
  INVX2M U300 ( .A(\memory[5][5] ), .Y(n19) );
  INVX2M U301 ( .A(n359), .Y(n27) );
  INVX2M U302 ( .A(n372), .Y(n26) );
  INVX2M U303 ( .A(\memory[12][0] ), .Y(n181) );
  INVX2M U304 ( .A(n374), .Y(n189) );
  INVX2M U305 ( .A(\memory[12][1] ), .Y(n180) );
  INVX2M U306 ( .A(n376), .Y(n188) );
  INVX2M U307 ( .A(\memory[12][2] ), .Y(n179) );
  INVX2M U308 ( .A(n378), .Y(n187) );
  INVX2M U309 ( .A(\memory[12][3] ), .Y(n178) );
  INVX2M U310 ( .A(n380), .Y(n186) );
  INVX2M U311 ( .A(\memory[12][4] ), .Y(n177) );
  INVX2M U312 ( .A(n382), .Y(n185) );
  INVX2M U313 ( .A(\memory[12][5] ), .Y(n176) );
  INVX2M U314 ( .A(n384), .Y(n184) );
  INVX2M U315 ( .A(\memory[12][6] ), .Y(n46) );
  INVX2M U316 ( .A(n386), .Y(n183) );
  INVX2M U317 ( .A(\memory[12][7] ), .Y(n45) );
  INVX2M U318 ( .A(n388), .Y(n182) );
  INVX2M U319 ( .A(\memory[14][0] ), .Y(n43) );
  INVX2M U320 ( .A(n373), .Y(n200) );
  INVX2M U321 ( .A(n361), .Y(n36) );
  INVX2M U322 ( .A(\memory[14][1] ), .Y(n42) );
  INVX2M U323 ( .A(n375), .Y(n199) );
  INVX2M U324 ( .A(n363), .Y(n35) );
  INVX2M U325 ( .A(\memory[14][2] ), .Y(n41) );
  INVX2M U326 ( .A(n377), .Y(n197) );
  INVX2M U327 ( .A(n365), .Y(n34) );
  INVX2M U328 ( .A(\memory[14][3] ), .Y(n44) );
  INVX2M U329 ( .A(n379), .Y(n195) );
  INVX2M U330 ( .A(n367), .Y(n33) );
  INVX2M U331 ( .A(\memory[14][4] ), .Y(n40) );
  INVX2M U332 ( .A(n381), .Y(n193) );
  INVX2M U333 ( .A(n369), .Y(n32) );
  INVX2M U334 ( .A(\memory[7][5] ), .Y(n29) );
  INVX2M U335 ( .A(\memory[14][5] ), .Y(n39) );
  INVX2M U336 ( .A(n383), .Y(n192) );
  INVX2M U337 ( .A(\memory[14][6] ), .Y(n38) );
  INVX2M U338 ( .A(n385), .Y(n191) );
  INVX2M U339 ( .A(n358), .Y(n31) );
  INVX2M U340 ( .A(\memory[14][7] ), .Y(n37) );
  INVX2M U341 ( .A(n387), .Y(n190) );
  INVX2M U342 ( .A(n371), .Y(n30) );
endmodule


module PULSE_GEN ( CLK, RST, signal_in, pulse_out );
  input CLK, RST, signal_in;
  output pulse_out;

  wire   [1:0] flops;

  DFFRQX2M \flops_reg[0]  ( .D(signal_in), .CK(CLK), .RN(RST), .Q(flops[0]) );
  DFFRQX2M \flops_reg[1]  ( .D(flops[0]), .CK(CLK), .RN(RST), .Q(flops[1]) );
  NOR2BX2M U1 ( .AN(flops[0]), .B(flops[1]), .Y(pulse_out) );
endmodule


module serializer ( P_DATA, CLK, RST, Data_Valid, ser_en, busy, ser_data, 
        ser_done );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, ser_en, busy;
  output ser_data, ser_done;
  wire   n27, n23, \register[5] , n21, n22, n24, n25, n26, n20, n36, N20, n54,
         n57, n55, n56, n53, N23, n46, n12, n13, n14, n15, n16, n17, n18, n19,
         n29, n30, n31, n32, n33, n34, n35, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n1, n2, n3;

  DFFRQX2M \register_reg[5]  ( .D(n23), .CK(CLK), .RN(RST), .Q(\register[5] )
         );
  DFFRX1M \register_reg[1]  ( .D(n27), .CK(CLK), .RN(RST), .QN(n12) );
  DFFRX1M \register_reg[7]  ( .D(n21), .CK(CLK), .RN(RST), .QN(n14) );
  DFFRX1M \register_reg[6]  ( .D(n22), .CK(CLK), .RN(RST), .QN(n15) );
  DFFRX1M \register_reg[4]  ( .D(n24), .CK(CLK), .RN(RST), .QN(n16) );
  DFFRX1M \register_reg[3]  ( .D(n25), .CK(CLK), .RN(RST), .QN(n17) );
  DFFRX1M \register_reg[2]  ( .D(n26), .CK(CLK), .RN(RST), .QN(n18) );
  DFFRX1M \counter_reg[0]  ( .D(N20), .CK(CLK), .RN(RST), .Q(n29), .QN(n54) );
  DFFRX1M \counter_reg[1]  ( .D(n57), .CK(CLK), .RN(RST), .Q(n30), .QN(n55) );
  DFFRX1M \counter_reg[2]  ( .D(n56), .CK(CLK), .RN(RST), .Q(n31), .QN(n53) );
  DFFRX1M \register_reg[0]  ( .D(n20), .CK(CLK), .RN(RST), .Q(ser_data), .QN(
        n36) );
  DFFRX1M \counter_reg[3]  ( .D(N23), .CK(CLK), .RN(RST), .Q(n1), .QN(n46) );
  BUFX2M U1 ( .A(n39), .Y(n3) );
  NAND2BX2M U2 ( .AN(n3), .B(ser_en), .Y(n33) );
  OR2X2M U3 ( .A(n3), .B(ser_en), .Y(n37) );
  OAI221X1M U4 ( .A0(n37), .A1(n13), .B0(n33), .B1(n15), .C0(n43), .Y(n23) );
  NAND2X2M U5 ( .A(P_DATA[5]), .B(n3), .Y(n43) );
  OAI221X1M U6 ( .A0(n37), .A1(n18), .B0(n33), .B1(n17), .C0(n40), .Y(n26) );
  NAND2X2M U7 ( .A(P_DATA[2]), .B(n3), .Y(n40) );
  OAI221X1M U8 ( .A0(n37), .A1(n17), .B0(n33), .B1(n16), .C0(n41), .Y(n25) );
  NAND2X2M U9 ( .A(P_DATA[3]), .B(n3), .Y(n41) );
  OAI221X1M U10 ( .A0(n37), .A1(n16), .B0(n33), .B1(n13), .C0(n42), .Y(n24) );
  NAND2X2M U11 ( .A(P_DATA[4]), .B(n3), .Y(n42) );
  OAI221X1M U12 ( .A0(n37), .A1(n15), .B0(n33), .B1(n14), .C0(n44), .Y(n22) );
  NAND2X2M U13 ( .A(P_DATA[6]), .B(n3), .Y(n44) );
  OAI221X1M U14 ( .A0(n37), .A1(n12), .B0(n33), .B1(n18), .C0(n38), .Y(n27) );
  NAND2X2M U15 ( .A(P_DATA[1]), .B(n3), .Y(n38) );
  NOR2X2M U16 ( .A(n29), .B(n33), .Y(N20) );
  NOR2BX2M U17 ( .AN(Data_Valid), .B(busy), .Y(n39) );
  OAI2BB2X1M U18 ( .B0(n37), .B1(n14), .A0N(P_DATA[7]), .A1N(n3), .Y(n21) );
  INVX2M U19 ( .A(n32), .Y(ser_done) );
  OAI32X1M U20 ( .A0(n34), .A1(n33), .A2(n31), .B0(n53), .B1(n35), .Y(n56) );
  NAND2X2M U21 ( .A(n29), .B(n30), .Y(n34) );
  OAI32X1M U22 ( .A0(n30), .A1(n54), .A2(n33), .B0(n55), .B1(n19), .Y(n57) );
  INVX2M U23 ( .A(N20), .Y(n19) );
  OAI221X1M U24 ( .A0(n37), .A1(n36), .B0(n33), .B1(n12), .C0(n45), .Y(n20) );
  NAND2X2M U25 ( .A(P_DATA[0]), .B(n3), .Y(n45) );
  OAI2BB2X1M U26 ( .B0(n33), .B1(n32), .A0N(n1), .A1N(n2), .Y(N23) );
  OAI21X2M U27 ( .A0(n31), .A1(n33), .B0(n35), .Y(n2) );
  AOI2B1X1M U28 ( .A1N(n33), .A0(n55), .B0(N20), .Y(n35) );
  NAND4X2M U29 ( .A(n46), .B(n31), .C(n29), .D(n30), .Y(n32) );
  INVX2M U30 ( .A(\register[5] ), .Y(n13) );
endmodule


module TX_FSM ( data_valid, par_en, ser_done, CLK, RST, mux_sel, busy, ser_en
 );
  output [1:0] mux_sel;
  input data_valid, par_en, ser_done, CLK, RST;
  output busy, ser_en;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16;
  wire   [4:0] present_state;
  wire   [4:0] next_state;

  DFFSQX1M \present_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .SN(RST), .Q(
        present_state[0]) );
  DFFRX1M \present_state_reg[3]  ( .D(next_state[3]), .CK(CLK), .RN(RST), .Q(
        present_state[3]), .QN(n2) );
  DFFRX1M \present_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        present_state[2]), .QN(n3) );
  DFFRX1M \present_state_reg[4]  ( .D(next_state[4]), .CK(CLK), .RN(RST), .Q(
        present_state[4]) );
  DFFRX1M \present_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        present_state[1]), .QN(n4) );
  INVX2M U3 ( .A(ser_done), .Y(n5) );
  NAND2X2M U4 ( .A(n6), .B(n7), .Y(mux_sel[1]) );
  AND2X2M U5 ( .A(n9), .B(n8), .Y(mux_sel[0]) );
  OAI21X2M U6 ( .A0(ser_done), .A1(n8), .B0(n9), .Y(next_state[2]) );
  OAI21X2M U7 ( .A0(data_valid), .A1(n10), .B0(n11), .Y(next_state[0]) );
  NAND4X2M U8 ( .A(n12), .B(n10), .C(n8), .D(n9), .Y(n11) );
  NOR2BX2M U9 ( .AN(data_valid), .B(n10), .Y(next_state[1]) );
  INVX2M U10 ( .A(n6), .Y(ser_en) );
  NAND4BX1M U11 ( .AN(present_state[0]), .B(n13), .C(present_state[2]), .D(n4), 
        .Y(n8) );
  NOR3X2M U12 ( .A(present_state[1]), .B(present_state[4]), .C(
        present_state[0]), .Y(n14) );
  NOR2X2M U13 ( .A(present_state[2]), .B(present_state[0]), .Y(n16) );
  NOR2X2M U14 ( .A(present_state[4]), .B(present_state[3]), .Y(n13) );
  NAND3X2M U15 ( .A(n16), .B(n13), .C(present_state[1]), .Y(n9) );
  NAND3X2M U16 ( .A(n14), .B(n2), .C(present_state[2]), .Y(n6) );
  NAND3X2M U17 ( .A(n14), .B(n3), .C(present_state[3]), .Y(n7) );
  NAND4BX1M U18 ( .AN(present_state[4]), .B(n16), .C(present_state[3]), .D(n4), 
        .Y(n12) );
  NAND4X2M U19 ( .A(n12), .B(n15), .C(n8), .D(n9), .Y(busy) );
  NAND4X2M U20 ( .A(present_state[4]), .B(n16), .C(n4), .D(n2), .Y(n15) );
  NAND4X2M U21 ( .A(present_state[0]), .B(n13), .C(n4), .D(n3), .Y(n10) );
  OAI31X1M U22 ( .A0(n5), .A1(par_en), .A2(n6), .B0(n7), .Y(next_state[4]) );
  NOR3BX2M U23 ( .AN(par_en), .B(n6), .C(n5), .Y(next_state[3]) );
endmodule


module parity_calc ( data, CLK, RST, data_valid, par_type, par_bit );
  input [7:0] data;
  input CLK, RST, data_valid, par_type;
  output par_bit;
  wire   n7, n1, n2, n3, n4, n5, n6;

  DFFRQX2M par_bit_reg ( .D(n7), .CK(CLK), .RN(RST), .Q(par_bit) );
  XNOR2X2M U1 ( .A(data[4]), .B(data[2]), .Y(n5) );
  XOR3XLM U2 ( .A(data[6]), .B(data[5]), .C(n6), .Y(n3) );
  CLKXOR2X2M U3 ( .A(par_type), .B(data[7]), .Y(n6) );
  OAI2BB2X1M U4 ( .B0(n2), .B1(n1), .A0N(par_bit), .A1N(n1), .Y(n7) );
  INVX2M U5 ( .A(data_valid), .Y(n1) );
  XOR3XLM U6 ( .A(n3), .B(data[3]), .C(n4), .Y(n2) );
  XOR3XLM U7 ( .A(data[1]), .B(data[0]), .C(n5), .Y(n4) );
endmodule


module mux_4x1 ( mux_sel, ser_data, par_bit, CLK, RST, TX_OUT );
  input [1:0] mux_sel;
  input ser_data, par_bit, CLK, RST;
  output TX_OUT;
  wire   n1, n2, n3;

  OAI21X4M U1 ( .A0(n2), .A1(n1), .B0(n3), .Y(TX_OUT) );
  NOR2BX2M U2 ( .AN(mux_sel[1]), .B(par_bit), .Y(n2) );
  NAND3X2M U3 ( .A(mux_sel[1]), .B(n1), .C(ser_data), .Y(n3) );
  INVX2M U4 ( .A(mux_sel[0]), .Y(n1) );
endmodule


module UART_TX ( P_DATA, Data_Valid, PAR_TYP, PAR_EN, CLK, RST, TX_OUT, busy
 );
  input [7:0] P_DATA;
  input Data_Valid, PAR_TYP, PAR_EN, CLK, RST;
  output TX_OUT, busy;
  wire   ser_en, ser_done, ser_data, par_bit, N0, n1, n2, n3;
  wire   [1:0] mux_sel;

  serializer u0 ( .P_DATA(P_DATA), .CLK(CLK), .RST(n2), .Data_Valid(Data_Valid), .ser_en(ser_en), .busy(N0), .ser_data(ser_data), .ser_done(ser_done) );
  TX_FSM u1 ( .data_valid(Data_Valid), .par_en(PAR_EN), .ser_done(ser_done), 
        .CLK(CLK), .RST(n2), .mux_sel(mux_sel), .busy(busy), .ser_en(ser_en)
         );
  parity_calc u2 ( .data(P_DATA), .CLK(CLK), .RST(n2), .data_valid(Data_Valid), 
        .par_type(PAR_TYP), .par_bit(par_bit) );
  mux_4x1 u3 ( .mux_sel(mux_sel), .ser_data(ser_data), .par_bit(par_bit), 
        .CLK(CLK), .RST(n2), .TX_OUT(TX_OUT) );
  INVX2M U1 ( .A(n3), .Y(n2) );
  INVX2M U2 ( .A(RST), .Y(n3) );
  AND3X2M U3 ( .A(n1), .B(busy), .C(mux_sel[1]), .Y(N0) );
  INVX2M U4 ( .A(mux_sel[0]), .Y(n1) );
endmodule


module deserializer ( deser_en, sampled_bit, CLK, RST, edge_cnt, prescale, 
        P_DATA );
  input [4:0] edge_cnt;
  input [5:0] prescale;
  output [7:0] P_DATA;
  input deser_en, sampled_bit, CLK, RST;
  wire   n33, n64, n32, n3, n31, n49, n34, n56, n35, n60, n36, n62, n37, n61,
         n38, n57, n39, n59, n40, n58, n41, n63, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n42, n43,
         n44, n45, n46, n47, n48, n50, n51, n52, n53, n54, n55, n65, n66, n67,
         n68, n69, n70, n71, n72, n73;

  DFFRX1M \counter_reg[0]  ( .D(n33), .CK(CLK), .RN(RST), .Q(n13), .QN(n64) );
  DFFRX1M \P_DATA_reg[7]  ( .D(n34), .CK(CLK), .RN(RST), .Q(P_DATA[7]), .QN(
        n56) );
  DFFRX1M \P_DATA_reg[6]  ( .D(n35), .CK(CLK), .RN(RST), .Q(P_DATA[6]), .QN(
        n60) );
  DFFRX1M \P_DATA_reg[5]  ( .D(n36), .CK(CLK), .RN(RST), .Q(P_DATA[5]), .QN(
        n62) );
  DFFRX1M \P_DATA_reg[4]  ( .D(n37), .CK(CLK), .RN(RST), .Q(P_DATA[4]), .QN(
        n61) );
  DFFRX1M \P_DATA_reg[3]  ( .D(n38), .CK(CLK), .RN(RST), .Q(P_DATA[3]), .QN(
        n57) );
  DFFRX1M \P_DATA_reg[2]  ( .D(n39), .CK(CLK), .RN(RST), .Q(P_DATA[2]), .QN(
        n59) );
  DFFRX1M \P_DATA_reg[1]  ( .D(n40), .CK(CLK), .RN(RST), .Q(P_DATA[1]), .QN(
        n58) );
  DFFRX1M \P_DATA_reg[0]  ( .D(n41), .CK(CLK), .RN(RST), .Q(P_DATA[0]), .QN(
        n63) );
  DFFRX1M \counter_reg[1]  ( .D(n32), .CK(CLK), .RN(RST), .Q(n3), .QN(n14) );
  DFFRX1M \counter_reg[2]  ( .D(n31), .CK(CLK), .RN(RST), .Q(n49), .QN(n15) );
  OAI221X1M U1 ( .A0(n48), .A1(n25), .B0(n16), .B1(n14), .C0(n27), .Y(n32) );
  NAND2X2M U2 ( .A(n16), .B(n15), .Y(n24) );
  OAI22X1M U3 ( .A0(n24), .A1(n29), .B0(n50), .B1(n15), .Y(n31) );
  NOR2X2M U4 ( .A(n48), .B(n29), .Y(n50) );
  NAND2BX2M U5 ( .AN(n24), .B(sampled_bit), .Y(n22) );
  NAND2BX2M U6 ( .AN(n44), .B(sampled_bit), .Y(n42) );
  INVX2M U7 ( .A(n48), .Y(n16) );
  CLKXOR2X2M U8 ( .A(n66), .B(n18), .Y(n54) );
  NAND2X2M U9 ( .A(n13), .B(n14), .Y(n25) );
  OAI32X1M U10 ( .A0(n18), .A1(prescale[2]), .A2(n66), .B0(n67), .B1(n20), .Y(
        n65) );
  INVX2M U11 ( .A(n68), .Y(n20) );
  AOI2BB2XLM U12 ( .B0(prescale[4]), .B1(edge_cnt[4]), .A0N(prescale[4]), 
        .A1N(prescale[5]), .Y(n67) );
  OAI222X1M U13 ( .A0(n68), .A1(n69), .B0(edge_cnt[2]), .B1(n70), .C0(
        prescale[0]), .C1(n71), .Y(n55) );
  NOR2X2M U14 ( .A(prescale[5]), .B(n72), .Y(n69) );
  CLKXOR2X2M U15 ( .A(prescale[4]), .B(edge_cnt[4]), .Y(n72) );
  NAND4X2M U16 ( .A(deser_en), .B(n51), .C(n52), .D(n53), .Y(n48) );
  CLKXOR2X2M U17 ( .A(edge_cnt[3]), .B(n73), .Y(n51) );
  AOI222X1M U18 ( .A0(prescale[5]), .A1(n17), .B0(n71), .B1(n19), .C0(
        prescale[0]), .C1(edge_cnt[0]), .Y(n52) );
  AOI211X2M U19 ( .A0(n54), .A1(prescale[2]), .B0(n55), .C0(n65), .Y(n53) );
  NAND2X2M U20 ( .A(n49), .B(n16), .Y(n44) );
  OAI22X1M U21 ( .A0(n21), .A1(n22), .B0(n63), .B1(n23), .Y(n41) );
  NOR2X2M U22 ( .A(n24), .B(n21), .Y(n23) );
  OAI22X1M U23 ( .A0(n22), .A1(n25), .B0(n58), .B1(n26), .Y(n40) );
  NOR2X2M U24 ( .A(n24), .B(n25), .Y(n26) );
  OAI22X1M U25 ( .A0(n22), .A1(n27), .B0(n59), .B1(n28), .Y(n39) );
  NOR2X2M U26 ( .A(n24), .B(n27), .Y(n28) );
  OAI22X1M U27 ( .A0(n22), .A1(n29), .B0(n57), .B1(n30), .Y(n38) );
  NOR2X2M U28 ( .A(n24), .B(n29), .Y(n30) );
  OAI22X1M U29 ( .A0(n21), .A1(n42), .B0(n61), .B1(n43), .Y(n37) );
  NOR2X2M U30 ( .A(n21), .B(n44), .Y(n43) );
  OAI22X1M U31 ( .A0(n25), .A1(n42), .B0(n62), .B1(n45), .Y(n36) );
  NOR2X2M U32 ( .A(n25), .B(n44), .Y(n45) );
  OAI22X1M U33 ( .A0(n27), .A1(n42), .B0(n60), .B1(n46), .Y(n35) );
  NOR2X2M U34 ( .A(n27), .B(n44), .Y(n46) );
  OAI22X1M U35 ( .A0(n29), .A1(n42), .B0(n56), .B1(n47), .Y(n34) );
  NOR2X2M U36 ( .A(n29), .B(n44), .Y(n47) );
  INVX2M U37 ( .A(edge_cnt[2]), .Y(n18) );
  INVX2M U38 ( .A(edge_cnt[4]), .Y(n17) );
  INVX2M U39 ( .A(edge_cnt[0]), .Y(n19) );
  CLKXOR2X2M U40 ( .A(prescale[1]), .B(edge_cnt[1]), .Y(n71) );
  CLKXOR2X2M U41 ( .A(n48), .B(n64), .Y(n33) );
  NAND2X2M U42 ( .A(n3), .B(n13), .Y(n29) );
  NAND2X2M U43 ( .A(n64), .B(n14), .Y(n21) );
  NAND2X2M U44 ( .A(n3), .B(n64), .Y(n27) );
  NOR2X2M U45 ( .A(prescale[0]), .B(prescale[1]), .Y(n66) );
  NOR2X2M U46 ( .A(n70), .B(prescale[3]), .Y(n68) );
  AOI21X2M U47 ( .A0(prescale[3]), .A1(n70), .B0(n68), .Y(n73) );
  NAND2BX2M U48 ( .AN(prescale[2]), .B(n66), .Y(n70) );
endmodule


module data_sampling ( prescale, edge_cnt, RX_IN, dat_samp_en, CLK, RST, 
        sampled_bit );
  input [5:0] prescale;
  input [4:0] edge_cnt;
  input RX_IN, dat_samp_en, CLK, RST;
  output sampled_bit;
  wire   n35, n33, n70, n69, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n34, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45,
         n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59,
         n60, n61, n62, n63, n64, n65;
  wire   [1:0] one_counter;
  wire   [1:0] zero_counter;

  DFFRX1M \zero_counter_reg[1]  ( .D(n33), .CK(CLK), .RN(RST), .Q(
        zero_counter[1]), .QN(n6) );
  DFFRX1M \one_counter_reg[1]  ( .D(n35), .CK(CLK), .RN(RST), .Q(
        one_counter[1]), .QN(n5) );
  DFFRX1M \zero_counter_reg[0]  ( .D(n70), .CK(CLK), .RN(RST), .Q(
        zero_counter[0]), .QN(n7) );
  DFFRX1M \one_counter_reg[0]  ( .D(n69), .CK(CLK), .RN(RST), .Q(
        one_counter[0]), .QN(n8) );
  OAI22X1M U1 ( .A0(zero_counter[1]), .A1(n5), .B0(n8), .B1(n17), .Y(
        sampled_bit) );
  OA21X2M U2 ( .A0(n23), .A1(n16), .B0(n24), .Y(n19) );
  INVX2M U3 ( .A(RX_IN), .Y(n16) );
  OA21X2M U4 ( .A0(RX_IN), .A1(n23), .B0(n24), .Y(n20) );
  OAI2BB1X2M U5 ( .A0N(dat_samp_en), .A1N(n23), .B0(n18), .Y(n24) );
  NAND2BX2M U6 ( .AN(n22), .B(dat_samp_en), .Y(n18) );
  OAI21X2M U7 ( .A0(n34), .A1(n9), .B0(n39), .Y(n42) );
  OAI21X2M U8 ( .A0(n41), .A1(n14), .B0(n38), .Y(n40) );
  NAND2X2M U9 ( .A(n41), .B(n14), .Y(n38) );
  NAND2X2M U10 ( .A(n34), .B(n9), .Y(n39) );
  INVX2M U11 ( .A(n64), .Y(n11) );
  INVX2M U12 ( .A(n47), .Y(n10) );
  OAI32X1M U13 ( .A0(n18), .A1(zero_counter[0]), .A2(RX_IN), .B0(n19), .B1(n7), 
        .Y(n70) );
  OAI32X1M U14 ( .A0(n22), .A1(RX_IN), .A2(n25), .B0(n19), .B1(n6), .Y(n33) );
  AOI32X1M U15 ( .A0(dat_samp_en), .A1(n6), .A2(zero_counter[0]), .B0(
        zero_counter[1]), .B1(n7), .Y(n25) );
  OAI32X1M U16 ( .A0(n16), .A1(n21), .A2(n22), .B0(n20), .B1(n5), .Y(n35) );
  AOI32X1M U17 ( .A0(one_counter[0]), .A1(n5), .A2(dat_samp_en), .B0(
        one_counter[1]), .B1(n8), .Y(n21) );
  OAI32X1M U18 ( .A0(n16), .A1(one_counter[0]), .A2(n18), .B0(n20), .B1(n8), 
        .Y(n69) );
  OAI21X2M U19 ( .A0(one_counter[1]), .A1(n6), .B0(n7), .Y(n17) );
  OAI32X1M U20 ( .A0(n13), .A1(prescale[3]), .A2(edge_cnt[3]), .B0(n37), .B1(
        n12), .Y(n36) );
  INVX2M U21 ( .A(n38), .Y(n13) );
  CLKXOR2X2M U22 ( .A(n38), .B(edge_cnt[3]), .Y(n37) );
  OAI221X1M U23 ( .A0(prescale[5]), .A1(n43), .B0(edge_cnt[4]), .B1(n44), .C0(
        n45), .Y(n22) );
  AOI21X2M U24 ( .A0(n46), .A1(n47), .B0(n58), .Y(n43) );
  AOI32X1M U25 ( .A0(n46), .A1(n47), .A2(edge_cnt[4]), .B0(n48), .B1(
        prescale[5]), .Y(n45) );
  OA21X2M U26 ( .A0(n47), .A1(n46), .B0(edge_cnt[4]), .Y(n58) );
  AOI211X2M U27 ( .A0(n30), .A1(edge_cnt[0]), .B0(n31), .C0(n32), .Y(n29) );
  OAI2B2X1M U28 ( .A1N(prescale[0]), .A0(n30), .B0(prescale[0]), .B1(
        edge_cnt[0]), .Y(n31) );
  AOI21X2M U29 ( .A0(n34), .A1(edge_cnt[3]), .B0(n36), .Y(n32) );
  CLKXOR2X2M U30 ( .A(edge_cnt[1]), .B(n15), .Y(n30) );
  OAI2B11X2M U31 ( .A1N(edge_cnt[2]), .A0(n64), .B0(n65), .C0(n57), .Y(n63) );
  OAI22X1M U32 ( .A0(edge_cnt[1]), .A1(prescale[2]), .B0(edge_cnt[0]), .B1(n15), .Y(n65) );
  OAI21X2M U33 ( .A0(prescale[2]), .A1(edge_cnt[1]), .B0(n56), .Y(n54) );
  OAI2BB1X2M U34 ( .A0N(n15), .A1N(edge_cnt[0]), .B0(n57), .Y(n56) );
  NAND2X2M U35 ( .A(prescale[2]), .B(edge_cnt[1]), .Y(n57) );
  OAI2BB1X2M U36 ( .A0N(n50), .A1N(n51), .B0(n52), .Y(n44) );
  OAI21X2M U37 ( .A0(n51), .A1(n50), .B0(edge_cnt[3]), .Y(n52) );
  OAI21X2M U38 ( .A0(n11), .A1(n54), .B0(n55), .Y(n50) );
  NOR2BX2M U39 ( .AN(n53), .B(n49), .Y(n51) );
  OAI2BB1X2M U40 ( .A0N(n54), .A1N(n11), .B0(edge_cnt[2]), .Y(n55) );
  AOI21X2M U41 ( .A0(edge_cnt[4]), .A1(n44), .B0(n49), .Y(n48) );
  NAND2X2M U42 ( .A(n59), .B(n60), .Y(n46) );
  OAI21X2M U43 ( .A0(n61), .A1(n10), .B0(edge_cnt[3]), .Y(n60) );
  OAI211X2M U44 ( .A0(edge_cnt[2]), .A1(n11), .B0(n62), .C0(n63), .Y(n59) );
  OR3X2M U45 ( .A(n10), .B(edge_cnt[3]), .C(n61), .Y(n62) );
  AND4X2M U46 ( .A(n26), .B(n27), .C(n28), .D(n29), .Y(n23) );
  CLKXOR2X2M U47 ( .A(n39), .B(prescale[5]), .Y(n28) );
  XNOR2X2M U48 ( .A(edge_cnt[2]), .B(n40), .Y(n27) );
  XNOR2X2M U49 ( .A(edge_cnt[4]), .B(n42), .Y(n26) );
  NOR3X2M U50 ( .A(prescale[3]), .B(prescale[4]), .C(prescale[2]), .Y(n49) );
  XNOR2X2M U51 ( .A(n12), .B(prescale[2]), .Y(n64) );
  NOR2X2M U52 ( .A(n38), .B(prescale[3]), .Y(n34) );
  AOI21X2M U53 ( .A0(prescale[2]), .A1(prescale[3]), .B0(prescale[4]), .Y(n61)
         );
  NAND3X2M U54 ( .A(prescale[2]), .B(prescale[4]), .C(prescale[3]), .Y(n47) );
  NOR2X2M U55 ( .A(prescale[1]), .B(prescale[0]), .Y(n41) );
  OAI21X2M U56 ( .A0(prescale[3]), .A1(prescale[2]), .B0(prescale[4]), .Y(n53)
         );
  INVX2M U57 ( .A(prescale[2]), .Y(n14) );
  INVX2M U58 ( .A(prescale[4]), .Y(n9) );
  INVX2M U59 ( .A(prescale[1]), .Y(n15) );
  INVX2M U60 ( .A(prescale[3]), .Y(n12) );
endmodule


module edge_bit_counter ( prescale, enable, CLK, RST, bit_cnt, edge_cnt );
  input [5:0] prescale;
  output [3:0] bit_cnt;
  output [4:0] edge_cnt;
  input enable, CLK, RST;
  wire   n28, n4, n31, n3, n26, n5, n30, n10, n29, n89, n22, n15, n24, n12,
         n23, n8, n25, n6, n18, n19, n34, n35, n36, n37, n38, n39, n40, n41,
         n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69,
         n70;

  DFFRX1M \bit_cnt_reg[2]  ( .D(n28), .CK(CLK), .RN(RST), .Q(bit_cnt[2]), .QN(
        n4) );
  DFFRX1M \edge_cnt_reg[0]  ( .D(n26), .CK(CLK), .RN(RST), .Q(edge_cnt[0]), 
        .QN(n5) );
  DFFRX1M \bit_cnt_reg[3]  ( .D(n31), .CK(CLK), .RN(RST), .Q(bit_cnt[3]), .QN(
        n3) );
  DFFRX1M \bit_cnt_reg[0]  ( .D(n30), .CK(CLK), .RN(RST), .Q(bit_cnt[0]), .QN(
        n10) );
  DFFRX1M \bit_cnt_reg[1]  ( .D(n29), .CK(CLK), .RN(RST), .Q(bit_cnt[1]), .QN(
        n89) );
  DFFRX1M \edge_cnt_reg[1]  ( .D(n22), .CK(CLK), .RN(RST), .Q(edge_cnt[1]), 
        .QN(n15) );
  DFFRX1M \edge_cnt_reg[3]  ( .D(n24), .CK(CLK), .RN(RST), .Q(edge_cnt[3]), 
        .QN(n12) );
  DFFRX1M \edge_cnt_reg[2]  ( .D(n23), .CK(CLK), .RN(RST), .Q(edge_cnt[2]), 
        .QN(n8) );
  DFFRX1M \edge_cnt_reg[4]  ( .D(n25), .CK(CLK), .RN(RST), .Q(edge_cnt[4]), 
        .QN(n6) );
  INVX2M U1 ( .A(n46), .Y(n19) );
  INVX2M U2 ( .A(n43), .Y(n18) );
  NAND2X2M U3 ( .A(n46), .B(n48), .Y(n43) );
  NAND2X2M U4 ( .A(n42), .B(n40), .Y(n46) );
  AOI21X2M U5 ( .A0(n50), .A1(n48), .B0(n19), .Y(n52) );
  NAND2X2M U6 ( .A(edge_cnt[0]), .B(edge_cnt[1]), .Y(n53) );
  AOI21X2M U7 ( .A0(n39), .A1(n38), .B0(n36), .Y(n61) );
  NAND2X2M U8 ( .A(n67), .B(n38), .Y(n68) );
  INVX2M U9 ( .A(n60), .Y(n37) );
  AOI222X1M U10 ( .A0(n64), .A1(n53), .B0(n12), .B1(n65), .C0(n8), .C1(n66), 
        .Y(n56) );
  OAI2BB1X2M U11 ( .A0N(n68), .A1N(prescale[3]), .B0(n37), .Y(n65) );
  OAI21X2M U12 ( .A0(n67), .A1(n38), .B0(n68), .Y(n66) );
  OAI2B11X2M U13 ( .A1N(n67), .A0(edge_cnt[2]), .B0(n69), .C0(n68), .Y(n64) );
  OAI211X2M U14 ( .A0(n56), .A1(n57), .B0(n58), .C0(n59), .Y(n48) );
  AOI33X2M U15 ( .A0(n6), .A1(n37), .A2(prescale[4]), .B0(n35), .B1(n34), .B2(
        n60), .Y(n59) );
  OAI31X1M U16 ( .A0(n37), .A1(prescale[4]), .A2(n6), .B0(prescale[5]), .Y(n58) );
  OAI32X1M U17 ( .A0(n61), .A1(n12), .A2(n60), .B0(n6), .B1(n62), .Y(n57) );
  OAI32X1M U18 ( .A0(n43), .A1(n5), .A2(edge_cnt[1]), .B0(n15), .B1(n55), .Y(
        n22) );
  OAI32X1M U19 ( .A0(n50), .A1(edge_cnt[3]), .A2(n43), .B0(n12), .B1(n52), .Y(
        n24) );
  OAI32X1M U20 ( .A0(bit_cnt[0]), .A1(n19), .A2(n18), .B0(n10), .B1(n43), .Y(
        n30) );
  OAI32X1M U21 ( .A0(n40), .A1(n4), .A2(n41), .B0(n3), .B1(n42), .Y(n31) );
  OAI211X2M U22 ( .A0(n89), .A1(n10), .B0(enable), .C0(n4), .Y(n42) );
  OAI22X1M U23 ( .A0(n5), .A1(n46), .B0(n43), .B1(edge_cnt[0]), .Y(n26) );
  AOI21X2M U24 ( .A0(n48), .A1(n5), .B0(n19), .Y(n55) );
  NAND2X2M U25 ( .A(n3), .B(enable), .Y(n40) );
  NAND3X2M U26 ( .A(prescale[1]), .B(n15), .C(n70), .Y(n69) );
  AOI2BB2XLM U27 ( .B0(edge_cnt[2]), .B1(n38), .A0N(n5), .A1N(prescale[0]), 
        .Y(n70) );
  OAI21X2M U28 ( .A0(n89), .A1(n44), .B0(n45), .Y(n29) );
  NAND4X2M U29 ( .A(n89), .B(n43), .C(n46), .D(bit_cnt[0]), .Y(n45) );
  AOI21X2M U30 ( .A0(n10), .A1(n46), .B0(n18), .Y(n44) );
  NOR2X2M U31 ( .A(n40), .B(n47), .Y(n28) );
  XNOR2X2M U32 ( .A(n4), .B(n41), .Y(n47) );
  OR3X2M U33 ( .A(n89), .B(n10), .C(n48), .Y(n41) );
  OAI32X1M U34 ( .A0(n49), .A1(n43), .A2(n50), .B0(n6), .B1(n51), .Y(n25) );
  NAND2X2M U35 ( .A(n6), .B(edge_cnt[3]), .Y(n49) );
  OA21X2M U36 ( .A0(n43), .A1(edge_cnt[3]), .B0(n52), .Y(n51) );
  OAI32X1M U37 ( .A0(n53), .A1(edge_cnt[2]), .A2(n43), .B0(n8), .B1(n54), .Y(
        n23) );
  OA21X2M U38 ( .A0(n43), .A1(edge_cnt[1]), .B0(n55), .Y(n54) );
  OR2X2M U39 ( .A(n53), .B(n8), .Y(n50) );
  NOR2X2M U40 ( .A(n68), .B(prescale[3]), .Y(n60) );
  NOR2X2M U41 ( .A(prescale[1]), .B(prescale[0]), .Y(n67) );
  INVX2M U42 ( .A(prescale[2]), .Y(n38) );
  AOI21X2M U43 ( .A0(n60), .A1(prescale[4]), .B0(n63), .Y(n62) );
  AOI31X2M U44 ( .A0(n38), .A1(n36), .A2(n39), .B0(prescale[4]), .Y(n63) );
  INVX2M U45 ( .A(prescale[3]), .Y(n36) );
  INVX2M U46 ( .A(prescale[1]), .Y(n39) );
  INVX2M U47 ( .A(prescale[4]), .Y(n35) );
  INVX2M U48 ( .A(prescale[5]), .Y(n34) );
endmodule


module RX_FSM ( PAR_EN, RX_IN, prescale, edge_cnt, bit_cnt, strt_glitch, 
        par_err, stp_err, CLK, RST, enable, dat_samp_en, deser_en, data_valid, 
        par_chk_en, strt_chk_en, stp_chk_en );
  input [5:0] prescale;
  input [4:0] edge_cnt;
  input [3:0] bit_cnt;
  input PAR_EN, RX_IN, strt_glitch, par_err, stp_err, CLK, RST;
  output enable, dat_samp_en, deser_en, data_valid, par_chk_en, strt_chk_en,
         stp_chk_en;
  wire   enable, n16, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46,
         n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60,
         n61, n62, n63, n64, n65, n66;
  wire   [4:0] next_state;
  wire   [4:0] present_state;
  assign dat_samp_en = enable;

  DFFSQX2M \present_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .SN(RST), .Q(
        present_state[0]) );
  DFFRQX2M data_valid_reg ( .D(n16), .CK(CLK), .RN(RST), .Q(data_valid) );
  DFFRX1M \present_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        present_state[1]), .QN(n8) );
  DFFRX1M \present_state_reg[4]  ( .D(next_state[4]), .CK(CLK), .RN(RST), .Q(
        present_state[4]) );
  DFFRX1M \present_state_reg[3]  ( .D(next_state[3]), .CK(CLK), .RN(RST), .Q(
        present_state[3]), .QN(n6) );
  DFFRX1M \present_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        present_state[2]), .QN(n7) );
  NOR3BX2M U1 ( .AN(n19), .B(n40), .C(n22), .Y(n48) );
  AO21XLM U2 ( .A0(n41), .A1(deser_en), .B0(strt_chk_en), .Y(next_state[2]) );
  NOR3X2M U3 ( .A(n23), .B(n40), .C(n24), .Y(n37) );
  NAND4X2M U4 ( .A(n42), .B(n23), .C(n22), .D(n45), .Y(enable) );
  OAI31X1M U5 ( .A0(n9), .A1(n42), .A2(n41), .B0(n43), .Y(next_state[3]) );
  OAI21BX1M U6 ( .A0(n40), .A1(n24), .B0N(n23), .Y(n43) );
  AOI21X2M U7 ( .A0(n34), .A1(n12), .B0(n11), .Y(n58) );
  NOR4BX1M U8 ( .AN(n19), .B(n20), .C(n21), .D(n22), .Y(stp_chk_en) );
  INVX2M U9 ( .A(n36), .Y(n15) );
  INVX2M U10 ( .A(n42), .Y(deser_en) );
  INVX2M U11 ( .A(n30), .Y(n13) );
  INVX2M U12 ( .A(n28), .Y(n14) );
  OAI221X1M U13 ( .A0(enable), .A1(n49), .B0(n45), .B1(n18), .C0(n50), .Y(
        next_state[0]) );
  INVX2M U14 ( .A(strt_glitch), .Y(n18) );
  AOI211X2M U15 ( .A0(par_err), .A1(n37), .B0(n16), .C0(n51), .Y(n50) );
  OA21X2M U16 ( .A0(n49), .A1(n48), .B0(RX_IN), .Y(n51) );
  OAI32X1M U17 ( .A0(n45), .A1(strt_glitch), .A2(n44), .B0(RX_IN), .B1(n47), 
        .Y(next_state[1]) );
  AOI21X2M U18 ( .A0(stp_err), .A1(n48), .B0(n49), .Y(n47) );
  NOR3BX2M U19 ( .AN(n44), .B(n45), .C(strt_glitch), .Y(strt_chk_en) );
  XNOR2X2M U20 ( .A(prescale[1]), .B(edge_cnt[1]), .Y(n36) );
  NOR4X1M U21 ( .A(n40), .B(bit_cnt[0]), .C(bit_cnt[1]), .D(bit_cnt[2]), .Y(
        n46) );
  NAND4X2M U22 ( .A(n53), .B(n35), .C(n54), .D(n55), .Y(n40) );
  CLKXOR2X2M U23 ( .A(n60), .B(edge_cnt[2]), .Y(n54) );
  CLKXOR2X2M U24 ( .A(n62), .B(edge_cnt[3]), .Y(n53) );
  AOI211X2M U25 ( .A0(n15), .A1(n56), .B0(n57), .C0(n58), .Y(n55) );
  OAI2B2X1M U26 ( .A1N(n34), .A0(n59), .B0(prescale[0]), .B1(n15), .Y(n57) );
  AOI211X2M U27 ( .A0(n12), .A1(n11), .B0(n13), .C0(n36), .Y(n59) );
  NOR2BX2M U28 ( .AN(n48), .B(stp_err), .Y(n16) );
  NOR2BX2M U29 ( .AN(n46), .B(bit_cnt[3]), .Y(n44) );
  CLKXOR2X2M U30 ( .A(edge_cnt[4]), .B(prescale[4]), .Y(n34) );
  NAND4BX1M U31 ( .AN(bit_cnt[1]), .B(bit_cnt[3]), .C(bit_cnt[0]), .D(n17), 
        .Y(n24) );
  OAI211X2M U32 ( .A0(n31), .A1(n11), .B0(n32), .C0(n33), .Y(n20) );
  AOI32X1M U33 ( .A0(n12), .A1(n11), .A2(n30), .B0(n31), .B1(prescale[4]), .Y(
        n32) );
  AOI211X2M U34 ( .A0(n34), .A1(n13), .B0(n35), .C0(n36), .Y(n33) );
  NOR2BX2M U35 ( .AN(edge_cnt[4]), .B(n13), .Y(n31) );
  NAND4X2M U36 ( .A(present_state[3]), .B(n65), .C(n8), .D(n7), .Y(n23) );
  OAI2B1X2M U37 ( .A1N(n37), .A0(par_err), .B0(n38), .Y(next_state[4]) );
  AOI31X2M U38 ( .A0(deser_en), .A1(n9), .A2(n10), .B0(n39), .Y(n38) );
  AOI2B1X1M U39 ( .A1N(n40), .A0(n19), .B0(n22), .Y(n39) );
  INVX2M U40 ( .A(n41), .Y(n10) );
  NOR2X2M U41 ( .A(present_state[4]), .B(present_state[0]), .Y(n65) );
  NAND4X2M U42 ( .A(present_state[2]), .B(n65), .C(n8), .D(n6), .Y(n42) );
  NAND4X2M U43 ( .A(present_state[1]), .B(n65), .C(n7), .D(n6), .Y(n45) );
  NAND2X2M U44 ( .A(n64), .B(n24), .Y(n19) );
  NAND4BX1M U45 ( .AN(bit_cnt[0]), .B(bit_cnt[1]), .C(bit_cnt[3]), .D(n17), 
        .Y(n64) );
  OAI21BX1M U46 ( .A0(n34), .A1(n13), .B0N(prescale[0]), .Y(n56) );
  NAND2X2M U47 ( .A(bit_cnt[3]), .B(n46), .Y(n41) );
  NAND4BX1M U48 ( .AN(present_state[0]), .B(present_state[4]), .C(n66), .D(n8), 
        .Y(n22) );
  NOR2X2M U49 ( .A(present_state[3]), .B(present_state[2]), .Y(n66) );
  NOR4X1M U50 ( .A(n20), .B(n21), .C(n23), .D(n24), .Y(par_chk_en) );
  CLKXOR2X2M U51 ( .A(prescale[0]), .B(edge_cnt[0]), .Y(n35) );
  INVX2M U52 ( .A(bit_cnt[2]), .Y(n17) );
  NAND2X2M U53 ( .A(n25), .B(n26), .Y(n21) );
  CLKXOR2X2M U54 ( .A(edge_cnt[2]), .B(n27), .Y(n26) );
  XNOR2X2M U55 ( .A(edge_cnt[3]), .B(n29), .Y(n25) );
  AOI21X2M U56 ( .A0(prescale[2]), .A1(prescale[1]), .B0(n28), .Y(n27) );
  AND4X2M U57 ( .A(present_state[0]), .B(n8), .C(n52), .D(n7), .Y(n49) );
  NOR2X2M U58 ( .A(present_state[4]), .B(present_state[3]), .Y(n52) );
  OAI32X1M U59 ( .A0(n14), .A1(prescale[0]), .A2(n30), .B0(prescale[3]), .B1(
        n63), .Y(n62) );
  NOR2X2M U60 ( .A(prescale[0]), .B(n13), .Y(n63) );
  OAI32X1M U61 ( .A0(n28), .A1(prescale[1]), .A2(prescale[0]), .B0(prescale[2]), .B1(n61), .Y(n60) );
  NOR2X2M U62 ( .A(prescale[0]), .B(n14), .Y(n61) );
  NOR2X2M U63 ( .A(n14), .B(prescale[3]), .Y(n30) );
  NOR2X2M U64 ( .A(prescale[1]), .B(prescale[2]), .Y(n28) );
  INVX2M U65 ( .A(prescale[5]), .Y(n11) );
  INVX2M U66 ( .A(prescale[4]), .Y(n12) );
  AO21XLM U67 ( .A0(n14), .A1(prescale[3]), .B0(n30), .Y(n29) );
  INVX2M U68 ( .A(PAR_EN), .Y(n9) );
endmodule


module start_check ( strt_chk_en, sampled_bit, CLK, RST, strt_glitch );
  input strt_chk_en, sampled_bit, CLK, RST;
  output strt_glitch;
  wire   N0;

  DFFRX1M strt_glitch_reg ( .D(N0), .CK(CLK), .RN(RST), .Q(strt_glitch) );
  AND2X2M U1 ( .A(strt_chk_en), .B(sampled_bit), .Y(N0) );
endmodule


module stop_check ( stp_chk_en, sampled_bit, CLK, RST, stp_err );
  input stp_chk_en, sampled_bit, CLK, RST;
  output stp_err;
  wire   N0;

  DFFRQX2M stp_err_reg ( .D(N0), .CK(CLK), .RN(RST), .Q(stp_err) );
  NOR2BX2M U1 ( .AN(stp_chk_en), .B(sampled_bit), .Y(N0) );
endmodule


module parity_check ( P_DATA, PAR_TYP, par_chk_en, sampled_bit, CLK, RST, 
        par_err );
  input [7:0] P_DATA;
  input PAR_TYP, par_chk_en, sampled_bit, CLK, RST;
  output par_err;
  wire   par_err_c, n1, n2, n3, n4, n5, n6;

  DFFRQX2M par_err_reg ( .D(par_err_c), .CK(CLK), .RN(RST), .Q(par_err) );
  XOR3XLM U1 ( .A(P_DATA[6]), .B(P_DATA[5]), .C(n5), .Y(n3) );
  XNOR2X2M U2 ( .A(sampled_bit), .B(P_DATA[7]), .Y(n5) );
  NOR2BX2M U3 ( .AN(par_chk_en), .B(n1), .Y(par_err_c) );
  XOR3XLM U4 ( .A(n2), .B(n3), .C(n4), .Y(n1) );
  XNOR2X2M U5 ( .A(P_DATA[2]), .B(P_DATA[1]), .Y(n4) );
  XOR3XLM U6 ( .A(P_DATA[0]), .B(PAR_TYP), .C(n6), .Y(n2) );
  XNOR2X2M U7 ( .A(P_DATA[4]), .B(P_DATA[3]), .Y(n6) );
endmodule


module UART_RX ( RX_IN, prescale, PAR_EN, PAR_TYP, CLK, RST, P_DATA, 
        data_valid, parity_error, framing_error );
  input [5:0] prescale;
  output [7:0] P_DATA;
  input RX_IN, PAR_EN, PAR_TYP, CLK, RST;
  output data_valid, parity_error, framing_error;
  wire   sampled_bit, deser_en, dat_samp_en, enable, par_chk_en, strt_chk_en,
         strt_glitch, stp_chk_en, n1, n2;
  wire   [4:0] edge_cnt;
  wire   [3:0] bit_cnt;

  deserializer u_deserializer ( .deser_en(deser_en), .sampled_bit(sampled_bit), 
        .CLK(CLK), .RST(n1), .edge_cnt(edge_cnt), .prescale(prescale), 
        .P_DATA(P_DATA) );
  data_sampling u_data_sampling ( .prescale(prescale), .edge_cnt(edge_cnt), 
        .RX_IN(RX_IN), .dat_samp_en(dat_samp_en), .CLK(CLK), .RST(n1), 
        .sampled_bit(sampled_bit) );
  edge_bit_counter u_counter ( .prescale(prescale), .enable(enable), .CLK(CLK), 
        .RST(n1), .bit_cnt(bit_cnt), .edge_cnt(edge_cnt) );
  RX_FSM u_FSM ( .PAR_EN(PAR_EN), .RX_IN(RX_IN), .prescale(prescale), 
        .edge_cnt(edge_cnt), .bit_cnt(bit_cnt), .strt_glitch(strt_glitch), 
        .par_err(parity_error), .stp_err(framing_error), .CLK(CLK), .RST(n1), 
        .enable(enable), .dat_samp_en(dat_samp_en), .deser_en(deser_en), 
        .data_valid(data_valid), .par_chk_en(par_chk_en), .strt_chk_en(
        strt_chk_en), .stp_chk_en(stp_chk_en) );
  start_check u_start_check ( .strt_chk_en(strt_chk_en), .sampled_bit(
        sampled_bit), .CLK(CLK), .RST(n1), .strt_glitch(strt_glitch) );
  stop_check u_stop_check ( .stp_chk_en(stp_chk_en), .sampled_bit(sampled_bit), 
        .CLK(CLK), .RST(n1), .stp_err(framing_error) );
  parity_check u_parity_check ( .P_DATA(P_DATA), .PAR_TYP(PAR_TYP), 
        .par_chk_en(par_chk_en), .sampled_bit(sampled_bit), .CLK(CLK), .RST(n1), .par_err(parity_error) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module UART ( RST, PAR_TYP, PAR_EN, TX_P_DATA, TX_Data_Valid, TX_CLK, TX_OUT, 
        TX_Busy, RX_IN, prescale, RX_CLK, RX_Data_Valid, RX_P_DATA, 
        parity_error, framing_error );
  input [7:0] TX_P_DATA;
  input [5:0] prescale;
  output [7:0] RX_P_DATA;
  input RST, PAR_TYP, PAR_EN, TX_Data_Valid, TX_CLK, RX_IN, RX_CLK;
  output TX_OUT, TX_Busy, RX_Data_Valid, parity_error, framing_error;


  UART_TX TX ( .P_DATA(TX_P_DATA), .Data_Valid(TX_Data_Valid), .PAR_TYP(
        PAR_TYP), .PAR_EN(PAR_EN), .CLK(TX_CLK), .RST(RST), .TX_OUT(TX_OUT), 
        .busy(TX_Busy) );
  UART_RX RX ( .RX_IN(RX_IN), .prescale(prescale), .PAR_EN(PAR_EN), .PAR_TYP(
        PAR_TYP), .CLK(RX_CLK), .RST(RST), .P_DATA(RX_P_DATA), .data_valid(
        RX_Data_Valid), .parity_error(parity_error), .framing_error(
        framing_error) );
endmodule


module DATA_SYNC ( unsync_bus, bus_enable, CLK, RST, sync_bus, enable_pulse );
  input [7:0] unsync_bus;
  output [7:0] sync_bus;
  input bus_enable, CLK, RST;
  output enable_pulse;
  wire   pulse_gen_f, n9, n6, n8, n7, n5, n2, n4, n3, n10, n11;
  wire   [1:0] flops;

  DFFRQX2M pulse_gen_f_reg ( .D(flops[1]), .CK(CLK), .RN(RST), .Q(pulse_gen_f)
         );
  DFFRQX2M \flops_reg[1]  ( .D(flops[0]), .CK(CLK), .RN(RST), .Q(flops[1]) );
  DFFRQX2M \sync_bus_reg[7]  ( .D(n9), .CK(CLK), .RN(RST), .Q(sync_bus[7]) );
  DFFRQX2M \sync_bus_reg[4]  ( .D(n6), .CK(CLK), .RN(RST), .Q(sync_bus[4]) );
  DFFRQX2M \sync_bus_reg[6]  ( .D(n8), .CK(CLK), .RN(RST), .Q(sync_bus[6]) );
  DFFRQX2M \sync_bus_reg[5]  ( .D(n7), .CK(CLK), .RN(RST), .Q(sync_bus[5]) );
  DFFRQX2M \sync_bus_reg[3]  ( .D(n5), .CK(CLK), .RN(RST), .Q(sync_bus[3]) );
  DFFRQX2M \sync_bus_reg[0]  ( .D(n2), .CK(CLK), .RN(RST), .Q(sync_bus[0]) );
  DFFRQX2M \sync_bus_reg[2]  ( .D(n4), .CK(CLK), .RN(RST), .Q(sync_bus[2]) );
  DFFRQX2M \sync_bus_reg[1]  ( .D(n3), .CK(CLK), .RN(RST), .Q(sync_bus[1]) );
  DFFRQX2M enable_pulse_reg ( .D(n10), .CK(CLK), .RN(RST), .Q(enable_pulse) );
  DFFRX1M \flops_reg[0]  ( .D(bus_enable), .CK(CLK), .RN(RST), .Q(flops[0]) );
  INVX2M U1 ( .A(n11), .Y(n10) );
  NAND2BX2M U2 ( .AN(pulse_gen_f), .B(flops[1]), .Y(n11) );
  AO22X1M U3 ( .A0(sync_bus[1]), .A1(n11), .B0(unsync_bus[1]), .B1(n10), .Y(n3) );
  AO22X1M U4 ( .A0(sync_bus[2]), .A1(n11), .B0(unsync_bus[2]), .B1(n10), .Y(n4) );
  AO22X1M U5 ( .A0(sync_bus[0]), .A1(n11), .B0(unsync_bus[0]), .B1(n10), .Y(n2) );
  AO22X1M U6 ( .A0(sync_bus[3]), .A1(n11), .B0(unsync_bus[3]), .B1(n10), .Y(n5) );
  AO22X1M U7 ( .A0(sync_bus[5]), .A1(n11), .B0(unsync_bus[5]), .B1(n10), .Y(n7) );
  AO22X1M U8 ( .A0(sync_bus[6]), .A1(n11), .B0(unsync_bus[6]), .B1(n10), .Y(n8) );
  AO22X1M U9 ( .A0(sync_bus[4]), .A1(n11), .B0(unsync_bus[4]), .B1(n10), .Y(n6) );
  AO22X1M U10 ( .A0(sync_bus[7]), .A1(n11), .B0(unsync_bus[7]), .B1(n10), .Y(
        n9) );
endmodule


module SYS_CTRL ( RX_P_DATA, RX_Data_Valid, RdData, RdData_Valid, ALU_OUT, 
        OUT_Valid, FIFO_FULL, CLK, RST, FIFO_WR_DATA, WrData, WrEN, ALU_FUN, 
        Address, ALU_EN, CLK_EN, RdEN, CLK_DIV_EN, WR_INC );
  input [7:0] RX_P_DATA;
  input [7:0] RdData;
  input [15:0] ALU_OUT;
  output [7:0] FIFO_WR_DATA;
  output [7:0] WrData;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  input RX_Data_Valid, RdData_Valid, OUT_Valid, FIFO_FULL, CLK, RST;
  output WrEN, ALU_EN, CLK_EN, RdEN, CLK_DIV_EN, WR_INC;
  wire   ALU_EN, n68, n70, n69, WR_INC_c, n71, n72, n73, n75, n74, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48,
         n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62,
         n63, n64, n65, n66, n67, n76, n77, n78, n79, n80;
  wire   [3:1] addr_reg;
  wire   [3:0] ALU_FUN_reg;
  wire   [3:0] next_state;
  wire   [3:0] present_state;
  assign CLK_DIV_EN = 1'b1;
  assign CLK_EN = ALU_EN;

  DFFRQX2M \addr_reg_reg[3]  ( .D(n68), .CK(CLK), .RN(RST), .Q(addr_reg[3]) );
  DFFRQX2M \addr_reg_reg[1]  ( .D(n70), .CK(CLK), .RN(RST), .Q(addr_reg[1]) );
  DFFRQX2M \addr_reg_reg[2]  ( .D(n69), .CK(CLK), .RN(RST), .Q(addr_reg[2]) );
  DFFRQX2M WR_INC_reg ( .D(WR_INC_c), .CK(CLK), .RN(RST), .Q(WR_INC) );
  DFFRQX2M \ALU_FUN_reg_reg[3]  ( .D(n72), .CK(CLK), .RN(RST), .Q(
        ALU_FUN_reg[3]) );
  DFFRQX2M \ALU_FUN_reg_reg[2]  ( .D(n73), .CK(CLK), .RN(RST), .Q(
        ALU_FUN_reg[2]) );
  DFFRQX2M \ALU_FUN_reg_reg[0]  ( .D(n75), .CK(CLK), .RN(RST), .Q(
        ALU_FUN_reg[0]) );
  DFFRQX2M \ALU_FUN_reg_reg[1]  ( .D(n74), .CK(CLK), .RN(RST), .Q(
        ALU_FUN_reg[1]) );
  DFFRQX2M \present_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        present_state[0]) );
  DFFRQX2M \present_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        present_state[2]) );
  DFFRX1M \present_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        present_state[1]), .QN(n14) );
  DFFRX1M \present_state_reg[3]  ( .D(next_state[3]), .CK(CLK), .RN(RST), .Q(
        present_state[3]), .QN(n15) );
  DFFRX1M \addr_reg_reg[0]  ( .D(n71), .CK(CLK), .RN(RST), .QN(n4) );
  OAI2B2X1M U2 ( .A1N(ALU_FUN_reg[1]), .A0(n78), .B0(n21), .B1(n10), .Y(
        ALU_FUN[1]) );
  OAI2B2X1M U3 ( .A1N(ALU_FUN_reg[0]), .A0(n78), .B0(n22), .B1(n10), .Y(
        ALU_FUN[0]) );
  OAI2B2X1M U4 ( .A1N(ALU_FUN_reg[2]), .A0(n78), .B0(n20), .B1(n10), .Y(
        ALU_FUN[2]) );
  OAI2B2X1M U5 ( .A1N(ALU_FUN_reg[3]), .A0(n78), .B0(n28), .B1(n51), .Y(
        ALU_FUN[3]) );
  OAI2B2X1M U6 ( .A1N(addr_reg[2]), .A0(n79), .B0(n20), .B1(n11), .Y(
        Address[2]) );
  OAI2B2X1M U7 ( .A1N(addr_reg[1]), .A0(n79), .B0(n11), .B1(n21), .Y(
        Address[1]) );
  OAI2B2X1M U8 ( .A1N(addr_reg[3]), .A0(n79), .B0(n51), .B1(n12), .Y(
        Address[3]) );
  NAND2X2M U9 ( .A(n78), .B(n10), .Y(ALU_EN) );
  NOR2X2M U10 ( .A(n8), .B(n9), .Y(n78) );
  INVX2M U11 ( .A(n45), .Y(n10) );
  INVX2M U12 ( .A(n33), .Y(n11) );
  INVX2M U13 ( .A(WrEN), .Y(n5) );
  INVX2M U14 ( .A(n48), .Y(n7) );
  AOI2B1X1M U15 ( .A1N(n40), .A0(n26), .B0(FIFO_FULL), .Y(WR_INC_c) );
  NAND2X2M U16 ( .A(n25), .B(n26), .Y(next_state[3]) );
  NOR2X2M U17 ( .A(n23), .B(n28), .Y(n45) );
  INVX2M U18 ( .A(n41), .Y(n8) );
  INVX2M U19 ( .A(n76), .Y(n9) );
  INVX2M U20 ( .A(n57), .Y(n12) );
  NOR2X2M U21 ( .A(n12), .B(n23), .Y(n33) );
  OAI222X1M U22 ( .A0(n22), .A1(n11), .B0(n23), .B1(n29), .C0(n79), .C1(n4), 
        .Y(Address[0]) );
  NOR2X2M U23 ( .A(n23), .B(n58), .Y(WrEN) );
  NAND2X2M U24 ( .A(n56), .B(n52), .Y(n29) );
  AND2X2M U25 ( .A(n29), .B(n42), .Y(n58) );
  OAI211X2M U26 ( .A0(n39), .A1(n38), .B0(n6), .C0(n43), .Y(next_state[0]) );
  INVX2M U27 ( .A(n34), .Y(n6) );
  AOI211X2M U28 ( .A0(n44), .A1(n23), .B0(n45), .C0(n46), .Y(n43) );
  NAND2X2M U29 ( .A(n12), .B(n29), .Y(n44) );
  NOR3X2M U30 ( .A(n51), .B(n39), .C(n16), .Y(n48) );
  OAI211X2M U31 ( .A0(n14), .A1(n49), .B0(n36), .C0(n25), .Y(n34) );
  NAND2X2M U32 ( .A(n52), .B(n15), .Y(n49) );
  NOR2X2M U33 ( .A(n24), .B(n76), .Y(n40) );
  NOR2X2M U34 ( .A(n22), .B(n5), .Y(WrData[0]) );
  NOR2X2M U35 ( .A(n21), .B(n5), .Y(WrData[1]) );
  NOR2X2M U36 ( .A(n18), .B(n5), .Y(WrData[5]) );
  NOR2X2M U37 ( .A(n20), .B(n5), .Y(WrData[2]) );
  NOR2X2M U38 ( .A(n58), .B(n51), .Y(WrData[3]) );
  NOR2X2M U39 ( .A(n19), .B(n5), .Y(WrData[4]) );
  NOR2X2M U40 ( .A(n17), .B(n5), .Y(WrData[6]) );
  NOR2X2M U41 ( .A(n16), .B(n5), .Y(WrData[7]) );
  AOI21X2M U42 ( .A0(n24), .A1(n8), .B0(n9), .Y(n25) );
  NOR2X2M U43 ( .A(n24), .B(n41), .Y(n60) );
  NOR4X1M U44 ( .A(n47), .B(n18), .C(n7), .D(n21), .Y(n46) );
  NAND4X2M U45 ( .A(n22), .B(n20), .C(n19), .D(n17), .Y(n47) );
  NAND2X2M U46 ( .A(n55), .B(n56), .Y(n39) );
  OAI2BB2X1M U47 ( .B0(n57), .B1(n4), .A0N(Address[0]), .A1N(n57), .Y(n71) );
  AND2X2M U48 ( .A(n27), .B(n10), .Y(n26) );
  NOR2BX2M U49 ( .AN(present_state[2]), .B(n13), .Y(n52) );
  NOR2X2M U50 ( .A(present_state[3]), .B(present_state[1]), .Y(n56) );
  NAND3X2M U51 ( .A(present_state[2]), .B(n13), .C(n56), .Y(n28) );
  NAND3X2M U52 ( .A(present_state[1]), .B(n52), .C(present_state[3]), .Y(n41)
         );
  NAND3X2M U53 ( .A(n52), .B(n14), .C(present_state[3]), .Y(n76) );
  INVX2M U54 ( .A(present_state[0]), .Y(n13) );
  INVX2M U55 ( .A(RX_Data_Valid), .Y(n23) );
  NOR3X2M U56 ( .A(present_state[2]), .B(present_state[3]), .C(n13), .Y(n57)
         );
  NOR3X2M U57 ( .A(present_state[0]), .B(present_state[3]), .C(n14), .Y(n80)
         );
  OAI211X2M U58 ( .A0(n52), .A1(n55), .B0(n15), .C0(present_state[1]), .Y(n42)
         );
  NAND2X2M U59 ( .A(RX_P_DATA[3]), .B(RX_Data_Valid), .Y(n51) );
  INVX2M U60 ( .A(RX_P_DATA[1]), .Y(n21) );
  NAND2X2M U61 ( .A(n80), .B(present_state[2]), .Y(n27) );
  INVX2M U62 ( .A(RX_P_DATA[0]), .Y(n22) );
  INVX2M U63 ( .A(RX_P_DATA[2]), .Y(n20) );
  AOI21BX2M U64 ( .A0(n80), .A1(RX_Data_Valid), .B0N(n27), .Y(n79) );
  NAND2X2M U65 ( .A(n27), .B(n77), .Y(RdEN) );
  NAND4X2M U66 ( .A(present_state[3]), .B(present_state[2]), .C(n13), .D(n14), 
        .Y(n77) );
  NOR2X2M U67 ( .A(present_state[2]), .B(present_state[0]), .Y(n55) );
  NAND4X2M U68 ( .A(RX_P_DATA[2]), .B(n48), .C(RX_P_DATA[6]), .D(n50), .Y(n36)
         );
  NOR4X1M U69 ( .A(RX_P_DATA[5]), .B(RX_P_DATA[4]), .C(RX_P_DATA[1]), .D(
        RX_P_DATA[0]), .Y(n50) );
  OAI2BB1X2M U70 ( .A0N(RdData[4]), .A1N(RdEN), .B0(n63), .Y(FIFO_WR_DATA[4])
         );
  AOI22X1M U71 ( .A0(ALU_OUT[4]), .A1(n40), .B0(ALU_OUT[12]), .B1(n60), .Y(n63) );
  OAI2BB1X2M U72 ( .A0N(RdData[5]), .A1N(RdEN), .B0(n62), .Y(FIFO_WR_DATA[5])
         );
  AOI22X1M U73 ( .A0(ALU_OUT[5]), .A1(n40), .B0(ALU_OUT[13]), .B1(n60), .Y(n62) );
  OAI2BB1X2M U74 ( .A0N(RdData[6]), .A1N(RdEN), .B0(n61), .Y(FIFO_WR_DATA[6])
         );
  AOI22X1M U75 ( .A0(ALU_OUT[6]), .A1(n40), .B0(ALU_OUT[14]), .B1(n60), .Y(n61) );
  OAI2BB1X2M U76 ( .A0N(RdData[1]), .A1N(RdEN), .B0(n66), .Y(FIFO_WR_DATA[1])
         );
  AOI22X1M U77 ( .A0(ALU_OUT[1]), .A1(n40), .B0(ALU_OUT[9]), .B1(n60), .Y(n66)
         );
  OAI2BB1X2M U78 ( .A0N(RdData[2]), .A1N(RdEN), .B0(n65), .Y(FIFO_WR_DATA[2])
         );
  AOI22X1M U79 ( .A0(ALU_OUT[2]), .A1(n40), .B0(ALU_OUT[10]), .B1(n60), .Y(n65) );
  OAI2BB1X2M U80 ( .A0N(RdData[3]), .A1N(RdEN), .B0(n64), .Y(FIFO_WR_DATA[3])
         );
  AOI22X1M U81 ( .A0(ALU_OUT[3]), .A1(n40), .B0(ALU_OUT[11]), .B1(n60), .Y(n64) );
  OAI2BB1X2M U82 ( .A0N(RdData[7]), .A1N(RdEN), .B0(n59), .Y(FIFO_WR_DATA[7])
         );
  AOI22X1M U83 ( .A0(ALU_OUT[7]), .A1(n40), .B0(ALU_OUT[15]), .B1(n60), .Y(n59) );
  OAI2BB1X2M U84 ( .A0N(RdData[0]), .A1N(RdEN), .B0(n67), .Y(FIFO_WR_DATA[0])
         );
  AOI22X1M U85 ( .A0(ALU_OUT[0]), .A1(n40), .B0(ALU_OUT[8]), .B1(n60), .Y(n67)
         );
  NAND4X2M U86 ( .A(n27), .B(n28), .C(n29), .D(n30), .Y(next_state[2]) );
  AOI221XLM U87 ( .A0(n31), .A1(n32), .B0(n33), .B1(present_state[1]), .C0(n34), .Y(n30) );
  NOR3X2M U88 ( .A(n19), .B(n17), .C(n22), .Y(n31) );
  NOR4X1M U89 ( .A(RX_P_DATA[5]), .B(RX_P_DATA[1]), .C(n7), .D(n20), .Y(n32)
         );
  NAND4BX1M U90 ( .AN(n35), .B(n36), .C(n11), .D(n37), .Y(next_state[1]) );
  AOI2BB1X2M U91 ( .A0N(n38), .A1N(n39), .B0(n40), .Y(n37) );
  OAI222X1M U92 ( .A0(n41), .A1(OUT_Valid), .B0(n42), .B1(RX_Data_Valid), .C0(
        n12), .C1(n14), .Y(n35) );
  AO21XLM U93 ( .A0(n28), .A1(ALU_FUN_reg[0]), .B0(ALU_FUN[0]), .Y(n75) );
  AO21XLM U94 ( .A0(n28), .A1(ALU_FUN_reg[1]), .B0(ALU_FUN[1]), .Y(n74) );
  AO21XLM U95 ( .A0(n28), .A1(ALU_FUN_reg[2]), .B0(ALU_FUN[2]), .Y(n73) );
  AO21XLM U96 ( .A0(n12), .A1(addr_reg[2]), .B0(Address[2]), .Y(n69) );
  AO21XLM U97 ( .A0(n28), .A1(ALU_FUN_reg[3]), .B0(ALU_FUN[3]), .Y(n72) );
  AO21XLM U98 ( .A0(n12), .A1(addr_reg[1]), .B0(Address[1]), .Y(n70) );
  AO21XLM U99 ( .A0(n12), .A1(addr_reg[3]), .B0(Address[3]), .Y(n68) );
  INVX2M U100 ( .A(RX_P_DATA[5]), .Y(n18) );
  INVX2M U101 ( .A(RX_P_DATA[4]), .Y(n19) );
  INVX2M U102 ( .A(RX_P_DATA[6]), .Y(n17) );
  INVX2M U103 ( .A(RX_P_DATA[7]), .Y(n16) );
  NAND2X2M U104 ( .A(n53), .B(n54), .Y(n38) );
  NOR4X1M U105 ( .A(RX_P_DATA[6]), .B(RX_P_DATA[2]), .C(n51), .D(n16), .Y(n54)
         );
  NOR4X1M U106 ( .A(n22), .B(n19), .C(n21), .D(n18), .Y(n53) );
  INVX2M U107 ( .A(OUT_Valid), .Y(n24) );
endmodule


module RST_SYNC_0 ( RST, CLK, SYNC_RST );
  input RST, CLK;
  output SYNC_RST;
  wire   \flops[0] ;

  DFFRQX2M \flops_reg[1]  ( .D(\flops[0] ), .CK(CLK), .RN(RST), .Q(SYNC_RST)
         );
  DFFRQX2M \flops_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\flops[0] ) );
endmodule


module RST_SYNC_1 ( RST, CLK, SYNC_RST );
  input RST, CLK;
  output SYNC_RST;
  wire   \flops[0] ;

  DFFRQX2M \flops_reg[1]  ( .D(\flops[0] ), .CK(CLK), .RN(RST), .Q(SYNC_RST)
         );
  DFFRQX2M \flops_reg[0]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\flops[0] ) );
endmodule


module CLK_DIV_0_DW01_inc_0 ( A, SUM );
  input [6:0] A;
  output [6:0] SUM;
  wire   n1, n3, n4, n5, n6, n7;

  NOR3BX2M U1 ( .AN(A[4]), .B(n1), .C(n5), .Y(n4) );
  NAND3X2M U2 ( .A(A[1]), .B(A[0]), .C(A[2]), .Y(n5) );
  INVX2M U3 ( .A(A[3]), .Y(n1) );
  CLKXOR2X2M U4 ( .A(A[5]), .B(n4), .Y(SUM[5]) );
  XNOR2X2M U5 ( .A(A[3]), .B(n5), .Y(SUM[3]) );
  CLKXOR2X2M U6 ( .A(A[4]), .B(n6), .Y(SUM[4]) );
  NOR2X2M U7 ( .A(n5), .B(n1), .Y(n6) );
  XNOR2X2M U8 ( .A(A[1]), .B(SUM[0]), .Y(SUM[1]) );
  CLKXOR2X2M U9 ( .A(A[6]), .B(n3), .Y(SUM[6]) );
  AND2X2M U10 ( .A(n4), .B(A[5]), .Y(n3) );
  XNOR2X2M U11 ( .A(A[2]), .B(n7), .Y(SUM[2]) );
  NAND2X2M U12 ( .A(A[1]), .B(A[0]), .Y(n7) );
  INVX2M U13 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module CLK_DIV_0 ( i_ref_clk, i_rst, i_clk_en, i_div_ratio, o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst, i_clk_en;
  output o_div_clk;
  wire   N22, N21, N20, N19, N18, N17, N16, div_clk, n17, odd_edge_tog, n18,
         n19, n23, n24, n21, n25, n22, n20, n1, n2, n3, n4, n5, n6, n7, n8, n9,
         n10, n11, n12, n13, n14, n15, n16, n27, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47,
         n48, n26, n49;
  wire   [6:0] count;

  CLK_DIV_0_DW01_inc_0 add_49 ( .A(count), .SUM({N22, N21, N20, N19, N18, N17, 
        N16}) );
  MX2X6M U29 ( .A(i_ref_clk), .B(div_clk), .S0(n5), .Y(o_div_clk) );
  DFFSQX2M odd_edge_tog_reg ( .D(n17), .CK(i_ref_clk), .SN(i_rst), .Q(
        odd_edge_tog) );
  DFFRQX2M div_clk_reg ( .D(n18), .CK(i_ref_clk), .RN(i_rst), .Q(div_clk) );
  DFFRQX2M \count_reg[6]  ( .D(n19), .CK(i_ref_clk), .RN(i_rst), .Q(count[6])
         );
  DFFRQX2M \count_reg[4]  ( .D(n21), .CK(i_ref_clk), .RN(i_rst), .Q(count[4])
         );
  DFFRQX2M \count_reg[2]  ( .D(n23), .CK(i_ref_clk), .RN(i_rst), .Q(count[2])
         );
  DFFRQX2M \count_reg[1]  ( .D(n24), .CK(i_ref_clk), .RN(i_rst), .Q(count[1])
         );
  DFFRQX2M \count_reg[3]  ( .D(n22), .CK(i_ref_clk), .RN(i_rst), .Q(count[3])
         );
  DFFRQX2M \count_reg[0]  ( .D(n25), .CK(i_ref_clk), .RN(i_rst), .Q(count[0])
         );
  DFFRQX2M \count_reg[5]  ( .D(n20), .CK(i_ref_clk), .RN(i_rst), .Q(count[5])
         );
  OAI31X1M U1 ( .A0(n12), .A1(n13), .A2(n14), .B0(n15), .Y(n10) );
  NOR2X2M U2 ( .A(n49), .B(n10), .Y(n9) );
  INVX2M U3 ( .A(n30), .Y(n3) );
  INVX2M U4 ( .A(n28), .Y(n4) );
  INVX2M U5 ( .A(n47), .Y(n6) );
  INVX2M U6 ( .A(n45), .Y(n7) );
  INVX2M U7 ( .A(n13), .Y(n1) );
  INVX2M U8 ( .A(n49), .Y(n5) );
  XOR3XLM U9 ( .A(i_div_ratio[7]), .B(count[6]), .C(n48), .Y(n16) );
  NAND2BX2M U10 ( .AN(i_div_ratio[6]), .B(n28), .Y(n48) );
  CLKXOR2X2M U11 ( .A(div_clk), .B(n11), .Y(n18) );
  NOR2BX2M U12 ( .AN(n10), .B(n49), .Y(n11) );
  CLKXOR2X2M U13 ( .A(count[5]), .B(i_div_ratio[6]), .Y(n28) );
  CLKXOR2X2M U14 ( .A(n6), .B(n4), .Y(n14) );
  NAND3BX2M U15 ( .AN(i_div_ratio[0]), .B(n3), .C(n16), .Y(n12) );
  XNOR2X2M U16 ( .A(count[0]), .B(i_div_ratio[1]), .Y(n30) );
  XNOR2X2M U17 ( .A(count[1]), .B(i_div_ratio[2]), .Y(n32) );
  NAND4X2M U18 ( .A(n37), .B(n38), .C(n39), .D(n40), .Y(n13) );
  CLKXOR2X2M U19 ( .A(count[4]), .B(n46), .Y(n37) );
  CLKXOR2X2M U20 ( .A(count[3]), .B(n44), .Y(n38) );
  XNOR2X2M U21 ( .A(i_div_ratio[1]), .B(n32), .Y(n39) );
  INVX2M U22 ( .A(count[2]), .Y(n2) );
  CLKXOR2X2M U23 ( .A(n2), .B(n41), .Y(n40) );
  NAND2X2M U24 ( .A(n42), .B(n43), .Y(n41) );
  OAI21X2M U25 ( .A0(i_div_ratio[1]), .A1(i_div_ratio[2]), .B0(i_div_ratio[3]), 
        .Y(n43) );
  AO22X1M U26 ( .A0(n49), .A1(count[5]), .B0(N21), .B1(n9), .Y(n20) );
  AO22X1M U27 ( .A0(n49), .A1(count[3]), .B0(N19), .B1(n9), .Y(n22) );
  AO22X1M U28 ( .A0(n49), .A1(count[0]), .B0(N16), .B1(n9), .Y(n25) );
  AO22X1M U30 ( .A0(n49), .A1(count[4]), .B0(N20), .B1(n9), .Y(n21) );
  AO22X1M U31 ( .A0(n49), .A1(count[1]), .B0(N17), .B1(n9), .Y(n24) );
  AO22X1M U32 ( .A0(n49), .A1(count[6]), .B0(N22), .B1(n9), .Y(n19) );
  OAI2BB2X1M U33 ( .B0(n5), .B1(n2), .A0N(N18), .A1N(n9), .Y(n23) );
  CLKXOR2X2M U34 ( .A(odd_edge_tog), .B(n26), .Y(n17) );
  NOR2X2M U35 ( .A(n15), .B(n49), .Y(n26) );
  NOR3X2M U36 ( .A(n34), .B(n35), .C(n36), .Y(n33) );
  CLKXOR2X2M U37 ( .A(i_div_ratio[3]), .B(count[2]), .Y(n34) );
  CLKXOR2X2M U38 ( .A(i_div_ratio[4]), .B(count[3]), .Y(n36) );
  CLKXOR2X2M U39 ( .A(i_div_ratio[5]), .B(count[4]), .Y(n35) );
  AOI21X2M U40 ( .A0(i_div_ratio[4]), .A1(n42), .B0(n45), .Y(n44) );
  AOI21X2M U41 ( .A0(i_div_ratio[5]), .A1(n7), .B0(n47), .Y(n46) );
  NOR2X2M U42 ( .A(n42), .B(i_div_ratio[4]), .Y(n45) );
  NOR2X2M U43 ( .A(n7), .B(i_div_ratio[5]), .Y(n47) );
  NAND3X2M U44 ( .A(n16), .B(i_div_ratio[0]), .C(n27), .Y(n15) );
  AOI222X1M U45 ( .A0(n28), .A1(n6), .B0(n3), .B1(n29), .C0(n30), .C1(n31), 
        .Y(n27) );
  OAI211X2M U46 ( .A0(n6), .A1(n28), .B0(n1), .C0(odd_edge_tog), .Y(n29) );
  NAND4BX1M U47 ( .AN(odd_edge_tog), .B(n32), .C(n4), .D(n33), .Y(n31) );
  BUFX2M U48 ( .A(n8), .Y(n49) );
  OAI31X1M U49 ( .A0(n6), .A1(i_div_ratio[7]), .A2(i_div_ratio[6]), .B0(
        i_clk_en), .Y(n8) );
  OR3X2M U50 ( .A(i_div_ratio[2]), .B(i_div_ratio[3]), .C(i_div_ratio[1]), .Y(
        n42) );
endmodule


module CLK_DIV_1_DW01_inc_0 ( A, SUM );
  input [6:0] A;
  output [6:0] SUM;
  wire   n1, n3, n4, n5, n6, n7;

  CLKXOR2X2M U1 ( .A(A[6]), .B(n3), .Y(SUM[6]) );
  AND2X2M U2 ( .A(n4), .B(A[5]), .Y(n3) );
  XNOR2X2M U3 ( .A(A[1]), .B(SUM[0]), .Y(SUM[1]) );
  XNOR2X2M U4 ( .A(A[3]), .B(n5), .Y(SUM[3]) );
  CLKXOR2X2M U5 ( .A(A[5]), .B(n4), .Y(SUM[5]) );
  CLKXOR2X2M U6 ( .A(A[4]), .B(n6), .Y(SUM[4]) );
  NOR2X2M U7 ( .A(n5), .B(n1), .Y(n6) );
  XNOR2X2M U8 ( .A(A[2]), .B(n7), .Y(SUM[2]) );
  NAND2X2M U9 ( .A(A[1]), .B(A[0]), .Y(n7) );
  NOR3BX2M U10 ( .AN(A[4]), .B(n1), .C(n5), .Y(n4) );
  NAND3X2M U11 ( .A(A[1]), .B(A[0]), .C(A[2]), .Y(n5) );
  INVX2M U12 ( .A(A[0]), .Y(SUM[0]) );
  INVX2M U13 ( .A(A[3]), .Y(n1) );
endmodule


module CLK_DIV_1 ( i_ref_clk, i_rst, i_clk_en, i_div_ratio, o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst, i_clk_en;
  output o_div_clk;
  wire   N22, N21, N20, N19, N18, N17, N16, div_clk, n17, n1, n18, n23, n21,
         n19, n25, n20, n22, n24, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n16,
         n49;
  wire   [6:0] count;

  CLK_DIV_1_DW01_inc_0 add_49 ( .A(count), .SUM({N22, N21, N20, N19, N18, N17, 
        N16}) );
  MX2X6M U125 ( .A(i_ref_clk), .B(div_clk), .S0(n4), .Y(o_div_clk) );
  DFFRQX2M div_clk_reg ( .D(n18), .CK(i_ref_clk), .RN(i_rst), .Q(div_clk) );
  DFFSQX2M odd_edge_tog_reg ( .D(n17), .CK(i_ref_clk), .SN(i_rst), .Q(n1) );
  DFFRQX2M \count_reg[4]  ( .D(n21), .CK(i_ref_clk), .RN(i_rst), .Q(count[4])
         );
  DFFRQX2M \count_reg[2]  ( .D(n23), .CK(i_ref_clk), .RN(i_rst), .Q(count[2])
         );
  DFFRQX2M \count_reg[6]  ( .D(n19), .CK(i_ref_clk), .RN(i_rst), .Q(count[6])
         );
  DFFRQX2M \count_reg[0]  ( .D(n25), .CK(i_ref_clk), .RN(i_rst), .Q(count[0])
         );
  DFFRQX2M \count_reg[5]  ( .D(n20), .CK(i_ref_clk), .RN(i_rst), .Q(count[5])
         );
  DFFRQX2M \count_reg[3]  ( .D(n22), .CK(i_ref_clk), .RN(i_rst), .Q(count[3])
         );
  DFFRQX2M \count_reg[1]  ( .D(n24), .CK(i_ref_clk), .RN(i_rst), .Q(count[1])
         );
  XNOR2X2M U1 ( .A(n26), .B(n36), .Y(n42) );
  XNOR2X2M U2 ( .A(n44), .B(n37), .Y(n43) );
  NOR2BX2M U3 ( .AN(n9), .B(n49), .Y(n8) );
  CLKXOR2X2M U4 ( .A(i_div_ratio[1]), .B(n35), .Y(n39) );
  INVX2M U5 ( .A(n29), .Y(n3) );
  NOR2X2M U6 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n46) );
  OAI21X2M U7 ( .A0(n46), .A1(n6), .B0(n44), .Y(n45) );
  NAND2X2M U8 ( .A(n46), .B(n6), .Y(n44) );
  NAND2X2M U9 ( .A(n48), .B(n5), .Y(n26) );
  OAI21X2M U10 ( .A0(n48), .A1(n5), .B0(n26), .Y(n47) );
  INVX2M U11 ( .A(n49), .Y(n4) );
  NOR4X1M U12 ( .A(n1), .B(n35), .C(n36), .D(n37), .Y(n34) );
  OAI2BB2X1M U13 ( .B0(n4), .B1(n2), .A0N(N22), .A1N(n8), .Y(n19) );
  OAI211X2M U14 ( .A0(count[6]), .A1(n15), .B0(i_div_ratio[0]), .C0(n27), .Y(
        n11) );
  AOI22X1M U15 ( .A0(n3), .A1(n28), .B0(n29), .B1(n30), .Y(n27) );
  NAND4X2M U16 ( .A(n31), .B(n32), .C(n33), .D(n34), .Y(n30) );
  OAI2B11X2M U17 ( .A1N(n15), .A0(n2), .B0(n14), .C0(n1), .Y(n28) );
  CLKXOR2X2M U18 ( .A(count[1]), .B(i_div_ratio[2]), .Y(n35) );
  CLKXOR2X2M U19 ( .A(count[5]), .B(i_div_ratio[6]), .Y(n36) );
  CLKXOR2X2M U20 ( .A(count[3]), .B(i_div_ratio[4]), .Y(n37) );
  AND4X2M U21 ( .A(n38), .B(n39), .C(n40), .D(n41), .Y(n14) );
  XNOR2X2M U22 ( .A(count[4]), .B(n47), .Y(n38) );
  XNOR2X2M U23 ( .A(count[2]), .B(n45), .Y(n40) );
  NOR2X2M U24 ( .A(n42), .B(n43), .Y(n41) );
  AND2X2M U25 ( .A(n11), .B(n12), .Y(n9) );
  NAND4BX1M U26 ( .AN(i_div_ratio[0]), .B(n13), .C(n14), .D(n3), .Y(n12) );
  CLKXOR2X2M U27 ( .A(n15), .B(count[6]), .Y(n13) );
  AO22X1M U28 ( .A0(n49), .A1(count[1]), .B0(N17), .B1(n8), .Y(n24) );
  AO22X1M U29 ( .A0(n49), .A1(count[3]), .B0(N19), .B1(n8), .Y(n22) );
  AO22X1M U30 ( .A0(n49), .A1(count[5]), .B0(N21), .B1(n8), .Y(n20) );
  AO22X1M U31 ( .A0(n49), .A1(count[0]), .B0(N16), .B1(n8), .Y(n25) );
  AO22X1M U32 ( .A0(n49), .A1(count[4]), .B0(N20), .B1(n8), .Y(n21) );
  AO22X1M U33 ( .A0(n49), .A1(count[2]), .B0(N18), .B1(n8), .Y(n23) );
  CLKXOR2X2M U34 ( .A(div_clk), .B(n10), .Y(n18) );
  NOR2X2M U35 ( .A(n9), .B(n49), .Y(n10) );
  XNOR2X2M U36 ( .A(count[0]), .B(i_div_ratio[1]), .Y(n29) );
  CLKXOR2X2M U37 ( .A(n1), .B(n16), .Y(n17) );
  NOR2X2M U38 ( .A(n11), .B(n49), .Y(n16) );
  INVX2M U39 ( .A(count[6]), .Y(n2) );
  CLKXOR2X2M U40 ( .A(count[2]), .B(n6), .Y(n31) );
  CLKXOR2X2M U41 ( .A(count[4]), .B(n5), .Y(n33) );
  CLKXOR2X2M U42 ( .A(i_div_ratio[7]), .B(n2), .Y(n32) );
  OAI21X2M U43 ( .A0(i_div_ratio[6]), .A1(n26), .B0(i_div_ratio[7]), .Y(n15)
         );
  NOR2X2M U44 ( .A(n44), .B(i_div_ratio[4]), .Y(n48) );
  INVX2M U45 ( .A(i_div_ratio[3]), .Y(n6) );
  BUFX2M U46 ( .A(n7), .Y(n49) );
  OAI31X1M U47 ( .A0(n26), .A1(i_div_ratio[7]), .A2(i_div_ratio[6]), .B0(
        i_clk_en), .Y(n7) );
  INVX2M U48 ( .A(i_div_ratio[5]), .Y(n5) );
endmodule


module CLKDIV_MUX ( prescale, CLK_DIV );
  input [5:0] prescale;
  output [7:0] CLK_DIV;
  wire   n1, n2, n3, n4, n5, n6;
  assign CLK_DIV[4] = 1'b0;
  assign CLK_DIV[5] = 1'b0;
  assign CLK_DIV[6] = 1'b0;
  assign CLK_DIV[7] = 1'b0;

  NOR4X1M U2 ( .A(prescale[4]), .B(prescale[2]), .C(n1), .D(n2), .Y(CLK_DIV[2]) );
  INVX2M U3 ( .A(n4), .Y(n1) );
  NOR3X2M U4 ( .A(prescale[5]), .B(prescale[1]), .C(prescale[0]), .Y(n4) );
  OAI211X2M U5 ( .A0(n3), .A1(n2), .B0(n4), .C0(n5), .Y(CLK_DIV[0]) );
  CLKXOR2X2M U6 ( .A(n6), .B(prescale[4]), .Y(n5) );
  NAND2X2M U7 ( .A(n2), .B(n3), .Y(n6) );
  AND4X2M U8 ( .A(prescale[4]), .B(n2), .C(n3), .D(n4), .Y(CLK_DIV[1]) );
  INVX2M U9 ( .A(prescale[2]), .Y(n3) );
  INVX2M U10 ( .A(prescale[3]), .Y(n2) );
  NOR4X1M U11 ( .A(prescale[4]), .B(prescale[3]), .C(n1), .D(n3), .Y(
        CLK_DIV[3]) );
endmodule


module SYS_TOP ( RST_N, UART_CLK, REF_CLK, UART_RX_IN, UART_TX_O, parity_error, 
        framing_error );
  input RST_N, UART_CLK, REF_CLK, UART_RX_IN;
  output UART_TX_O, parity_error, framing_error;
  wire   ALU_EN, ALU_CLK, OUT_Valid, CLK_EN, WR_INC, TX_CLK, RD_INC, FIFO_FULL,
         FIFO_EMPTY, WrEN, RdEN, RdData_Valid, TX_Busy, RX_CLK, RX_Data_Valid,
         RX_Data_Valid_SYNC, REF_RST_SYNC, UART_RST_SYNC, n1, n2, n3, n4, n5;
  wire   [7:0] OP_A;
  wire   [7:0] OP_B;
  wire   [3:0] ALU_FUN;
  wire   [15:0] ALU_OUT;
  wire   [7:0] FIFO_WR_DATA;
  wire   [7:0] TX_P_DATA;
  wire   [7:0] WrData;
  wire   [3:0] Address;
  wire   [7:0] UART_CONFIG;
  wire   [7:0] RdData;
  wire   [5:0] REG3;
  wire   [7:0] RX_P_DATA;
  wire   [7:0] RX_P_DATA_SYNC;
  wire   [3:0] CLK_DIV_RATIO;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5;

  ALU u_ALU ( .A(OP_A), .B(OP_B), .ALU_FUN(ALU_FUN), .EN(ALU_EN), .CLK(ALU_CLK), .RST(n4), .ALU_OUT(ALU_OUT), .OUT_VALID(OUT_Valid) );
  CLK_GATE u_CLK_GATE ( .CLK_EN(CLK_EN), .CLK(REF_CLK), .GATED_CLK(ALU_CLK) );
  ASYNC_FIFO_DEPTH8 u_FIFO ( .WR_DATA(FIFO_WR_DATA), .W_CLK(REF_CLK), .W_RST(
        n4), .W_INC(WR_INC), .R_CLK(TX_CLK), .R_RST(n2), .R_INC(RD_INC), 
        .RD_DATA(TX_P_DATA), .FULL(FIFO_FULL), .EMPTY(FIFO_EMPTY) );
  RegFile u_RegFile ( .WrData(WrData), .Address(Address), .WrEn(WrEN), .RdEn(
        RdEN), .CLK(REF_CLK), .RST(n4), .REG0(OP_A), .REG1(OP_B), .REG2(
        UART_CONFIG), .REG3({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        REG3}), .RdData(RdData), .RdData_Valid(RdData_Valid) );
  PULSE_GEN u_PULSE_GEN ( .CLK(TX_CLK), .RST(n2), .signal_in(TX_Busy), 
        .pulse_out(RD_INC) );
  UART u_UART ( .RST(n2), .PAR_TYP(UART_CONFIG[1]), .PAR_EN(UART_CONFIG[0]), 
        .TX_P_DATA(TX_P_DATA), .TX_Data_Valid(n1), .TX_CLK(TX_CLK), .TX_OUT(
        UART_TX_O), .TX_Busy(TX_Busy), .RX_IN(UART_RX_IN), .prescale(
        UART_CONFIG[7:2]), .RX_CLK(RX_CLK), .RX_Data_Valid(RX_Data_Valid), 
        .RX_P_DATA(RX_P_DATA), .parity_error(parity_error), .framing_error(
        framing_error) );
  DATA_SYNC u_DATA_SYNC ( .unsync_bus(RX_P_DATA), .bus_enable(RX_Data_Valid), 
        .CLK(REF_CLK), .RST(n4), .sync_bus(RX_P_DATA_SYNC), .enable_pulse(
        RX_Data_Valid_SYNC) );
  SYS_CTRL u_SYS_CTRL ( .RX_P_DATA(RX_P_DATA_SYNC), .RX_Data_Valid(
        RX_Data_Valid_SYNC), .RdData(RdData), .RdData_Valid(RdData_Valid), 
        .ALU_OUT(ALU_OUT), .OUT_Valid(OUT_Valid), .FIFO_FULL(FIFO_FULL), .CLK(
        REF_CLK), .RST(n4), .FIFO_WR_DATA(FIFO_WR_DATA), .WrData(WrData), 
        .WrEN(WrEN), .ALU_FUN(ALU_FUN), .Address(Address), .ALU_EN(ALU_EN), 
        .CLK_EN(CLK_EN), .RdEN(RdEN), .WR_INC(WR_INC) );
  RST_SYNC_0 u_REF_RST_SYNC ( .RST(RST_N), .CLK(REF_CLK), .SYNC_RST(
        REF_RST_SYNC) );
  RST_SYNC_1 u_UART_RST_SYNC ( .RST(RST_N), .CLK(UART_CLK), .SYNC_RST(
        UART_RST_SYNC) );
  CLK_DIV_0 u_TX_CLK_DIV ( .i_ref_clk(UART_CLK), .i_rst(n2), .i_clk_en(1'b1), 
        .i_div_ratio({1'b0, 1'b0, 1'b1, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), 
        .o_div_clk(TX_CLK) );
  CLK_DIV_1 u_RX_CLK_DIV ( .i_ref_clk(UART_CLK), .i_rst(n2), .i_clk_en(1'b1), 
        .i_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, CLK_DIV_RATIO}), .o_div_clk(
        RX_CLK) );
  CLKDIV_MUX u_CLKDIV_MUX ( .prescale(REG3), .CLK_DIV({SYNOPSYS_UNCONNECTED__2, 
        SYNOPSYS_UNCONNECTED__3, SYNOPSYS_UNCONNECTED__4, 
        SYNOPSYS_UNCONNECTED__5, CLK_DIV_RATIO}) );
  INVX2M U4 ( .A(n3), .Y(n2) );
  INVX2M U5 ( .A(FIFO_EMPTY), .Y(n1) );
  INVX4M U6 ( .A(n5), .Y(n4) );
  INVX2M U7 ( .A(REF_RST_SYNC), .Y(n5) );
  INVX2M U8 ( .A(UART_RST_SYNC), .Y(n3) );
endmodule

