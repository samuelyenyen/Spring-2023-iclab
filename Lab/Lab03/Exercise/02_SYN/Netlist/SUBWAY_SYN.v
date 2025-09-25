/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : R-2020.09
// Date      : Mon Mar 13 09:38:03 2023
/////////////////////////////////////////////////////////////


module SUBWAY ( clk, rst_n, in_valid, init, in0, in1, in2, in3, out_valid, out
 );
  input [1:0] init;
  input [1:0] in0;
  input [1:0] in1;
  input [1:0] in2;
  input [1:0] in3;
  output [1:0] out;
  input clk, rst_n, in_valid;
  output out_valid;
  wire   curr_state_0_, N66, N67, N68, N69, N70, N71, N84, N85, N86, N87,
         in_valid_r, N89, process_start_flag, N129, n146, n147, n148, n149,
         n150, n151, n152, n153, n154, n155, n156, n157, n158, n159, n160,
         n161, n162, n163, n164, n165, n166, n167, n168, n169, n170, n171,
         n172, n173, n174, n175, n176, n177, n178, n179, n180, n181, n182,
         n183, n184, n185, n186, n187, n188, n189, n190, n191, n192, n193,
         n194, n195, n196, n197, n198, n199, n200, n201, n202, n203, n204,
         n205, n206, n207, n208, n209, n210, n211, n212, n213, n214, n215,
         n216, n217, n218, n219, n220, n221, n222, n223, n224, n225, n226,
         n228, n229, n230, n231, n232, n233, n234, n235, n236, n237, n238,
         n239, n240, n241, n242, n243, n244, n245, n246, n247, n248, n249,
         n250, n251, n252, n253, n254, n255, n256, n257, n258, n259, n260,
         n261, n262, n263, n264, n265, n266, n267, n268, n269, n270, n271,
         n272, n273, n274, n275, n276, n277, n278, n279, n280, n281, n282,
         n283, n284, n285, n286, n287, n288, n289, n290, n291, n292, n293,
         n294, n295, n296, n297, n298, n299, n300, n301, n302, n303, n304,
         n305, n306, n307, n308, n309, n310, n311, n312, n313, n314, n315,
         n316, n317, n318, n319, n320, n321, n322, n323, n324, n325, n326,
         n327, n328, n329, n330, n331, n332, n333, n334, n335, n336, n337,
         n338, n339, n340, n341, n342, n343, n344, n345, n346, n347, n348,
         n349, n350, n351, n352, n353, n354, n355, n356, n357, n358, n359,
         n360, n361, n362, n363, n364, n365, n366, n367, n368, n369, n370,
         n371, n372, n373, n374, n375, n376, n377, n378, n379, n380, n381,
         n382, n383, n384, n385, n386, n387;
  wire   [5:0] output_counter;
  wire   [3:0] process_counter;
  wire   [41:0] movement_array_roads;
  wire   [0:20] movement_array_obstacles;
  wire   [11:0] my_FIFO;
  wire   [1:0] curr_row_num;
  wire   [1:0] end_row_num;

  DFFRHQXL output_counter_reg_0_ ( .D(N66), .CK(clk), .RN(rst_n), .Q(
        output_counter[0]) );
  DFFRHQXL output_counter_reg_1_ ( .D(N67), .CK(clk), .RN(rst_n), .Q(
        output_counter[1]) );
  DFFRHQXL output_counter_reg_2_ ( .D(N68), .CK(clk), .RN(rst_n), .Q(
        output_counter[2]) );
  DFFRHQXL output_counter_reg_3_ ( .D(N69), .CK(clk), .RN(rst_n), .Q(
        output_counter[3]) );
  DFFRHQXL output_counter_reg_4_ ( .D(N70), .CK(clk), .RN(rst_n), .Q(
        output_counter[4]) );
  DFFRHQXL output_counter_reg_5_ ( .D(N71), .CK(clk), .RN(rst_n), .Q(
        output_counter[5]) );
  DFFHQX1 process_counter_reg_0_ ( .D(N84), .CK(clk), .Q(process_counter[0])
         );
  DFFHQX1 process_counter_reg_1_ ( .D(N85), .CK(clk), .Q(process_counter[1])
         );
  DFFHQX1 process_counter_reg_2_ ( .D(N86), .CK(clk), .Q(process_counter[2])
         );
  DFFHQX1 process_counter_reg_3_ ( .D(N87), .CK(clk), .Q(process_counter[3])
         );
  DFFHQX1 in_valid_r_reg ( .D(N89), .CK(clk), .Q(in_valid_r) );
  DFFHQX1 my_FIFO_reg_0__0_ ( .D(n216), .CK(clk), .Q(my_FIFO[11]) );
  DFFHQX1 my_FIFO_reg_0__1_ ( .D(n217), .CK(clk), .Q(my_FIFO[10]) );
  DFFHQX1 my_FIFO_reg_0__2_ ( .D(n218), .CK(clk), .Q(my_FIFO[9]) );
  DFFHQX1 my_FIFO_reg_1__0_ ( .D(n219), .CK(clk), .Q(my_FIFO[8]) );
  DFFHQX1 my_FIFO_reg_1__1_ ( .D(n220), .CK(clk), .Q(my_FIFO[7]) );
  DFFHQX1 my_FIFO_reg_1__2_ ( .D(n221), .CK(clk), .Q(my_FIFO[6]) );
  DFFHQX1 my_FIFO_reg_2__0_ ( .D(n222), .CK(clk), .Q(my_FIFO[5]) );
  DFFHQX1 my_FIFO_reg_2__1_ ( .D(n223), .CK(clk), .Q(my_FIFO[4]) );
  DFFHQX1 my_FIFO_reg_2__2_ ( .D(n224), .CK(clk), .Q(my_FIFO[3]) );
  DFFHQX1 my_FIFO_reg_3__0_ ( .D(n225), .CK(clk), .Q(my_FIFO[2]) );
  DFFHQX1 my_FIFO_reg_3__1_ ( .D(n226), .CK(clk), .Q(my_FIFO[1]) );
  DFFHQX1 my_FIFO_reg_3__2_ ( .D(n215), .CK(clk), .Q(my_FIFO[0]) );
  DFFHQX1 process_start_flag_reg ( .D(N129), .CK(clk), .Q(process_start_flag)
         );
  DFFHQX1 curr_row_num_reg_0_ ( .D(n214), .CK(clk), .Q(curr_row_num[0]) );
  DFFHQX1 curr_row_num_reg_1_ ( .D(n211), .CK(clk), .Q(curr_row_num[1]) );
  DFFHQX1 end_row_num_reg_0_ ( .D(n213), .CK(clk), .Q(end_row_num[0]) );
  DFFHQX1 end_row_num_reg_1_ ( .D(n212), .CK(clk), .Q(end_row_num[1]) );
  DFFHQX1 movement_array_obstacles_reg_20_ ( .D(n168), .CK(clk), .Q(
        movement_array_obstacles[20]) );
  DFFHQX1 movement_array_obstacles_reg_19_ ( .D(n167), .CK(clk), .Q(
        movement_array_obstacles[19]) );
  DFFHQX1 movement_array_obstacles_reg_18_ ( .D(n166), .CK(clk), .Q(
        movement_array_obstacles[18]) );
  DFFHQX1 movement_array_obstacles_reg_17_ ( .D(n165), .CK(clk), .Q(
        movement_array_obstacles[17]) );
  DFFHQX1 movement_array_obstacles_reg_16_ ( .D(n164), .CK(clk), .Q(
        movement_array_obstacles[16]) );
  DFFHQX1 movement_array_obstacles_reg_15_ ( .D(n163), .CK(clk), .Q(
        movement_array_obstacles[15]) );
  DFFHQX1 movement_array_obstacles_reg_14_ ( .D(n162), .CK(clk), .Q(
        movement_array_obstacles[14]) );
  DFFHQX1 movement_array_obstacles_reg_13_ ( .D(n161), .CK(clk), .Q(
        movement_array_obstacles[13]) );
  DFFHQX1 movement_array_obstacles_reg_12_ ( .D(n160), .CK(clk), .Q(
        movement_array_obstacles[12]) );
  DFFHQX1 movement_array_obstacles_reg_11_ ( .D(n159), .CK(clk), .Q(
        movement_array_obstacles[11]) );
  DFFHQX1 movement_array_obstacles_reg_10_ ( .D(n158), .CK(clk), .Q(
        movement_array_obstacles[10]) );
  DFFHQX1 movement_array_obstacles_reg_9_ ( .D(n157), .CK(clk), .Q(
        movement_array_obstacles[9]) );
  DFFHQX1 movement_array_obstacles_reg_8_ ( .D(n156), .CK(clk), .Q(
        movement_array_obstacles[8]) );
  DFFHQX1 movement_array_obstacles_reg_7_ ( .D(n155), .CK(clk), .Q(
        movement_array_obstacles[7]) );
  DFFHQX1 movement_array_obstacles_reg_6_ ( .D(n154), .CK(clk), .Q(
        movement_array_obstacles[6]) );
  DFFHQX1 movement_array_obstacles_reg_5_ ( .D(n153), .CK(clk), .Q(
        movement_array_obstacles[5]) );
  DFFHQX1 movement_array_obstacles_reg_4_ ( .D(n152), .CK(clk), .Q(
        movement_array_obstacles[4]) );
  DFFHQX1 movement_array_obstacles_reg_3_ ( .D(n151), .CK(clk), .Q(
        movement_array_obstacles[3]) );
  DFFHQX1 movement_array_obstacles_reg_2_ ( .D(n150), .CK(clk), .Q(
        movement_array_obstacles[2]) );
  DFFHQX1 movement_array_obstacles_reg_1_ ( .D(n149), .CK(clk), .Q(
        movement_array_obstacles[1]) );
  DFFHQX1 movement_array_obstacles_reg_0_ ( .D(n148), .CK(clk), .Q(
        movement_array_obstacles[0]) );
  DFFHQX1 movement_array_roads_reg_20__1_ ( .D(n209), .CK(clk), .Q(
        movement_array_roads[1]) );
  DFFHQX1 movement_array_roads_reg_19__1_ ( .D(n207), .CK(clk), .Q(
        movement_array_roads[3]) );
  DFFHQX1 movement_array_roads_reg_18__1_ ( .D(n205), .CK(clk), .Q(
        movement_array_roads[5]) );
  DFFHQX1 movement_array_roads_reg_17__1_ ( .D(n203), .CK(clk), .Q(
        movement_array_roads[7]) );
  DFFHQX1 movement_array_roads_reg_16__1_ ( .D(n201), .CK(clk), .Q(
        movement_array_roads[9]) );
  DFFHQX1 movement_array_roads_reg_15__1_ ( .D(n199), .CK(clk), .Q(
        movement_array_roads[11]) );
  DFFHQX1 movement_array_roads_reg_14__1_ ( .D(n197), .CK(clk), .Q(
        movement_array_roads[13]) );
  DFFHQX1 movement_array_roads_reg_13__1_ ( .D(n195), .CK(clk), .Q(
        movement_array_roads[15]) );
  DFFHQX1 movement_array_roads_reg_12__1_ ( .D(n193), .CK(clk), .Q(
        movement_array_roads[17]) );
  DFFHQX1 movement_array_roads_reg_11__1_ ( .D(n191), .CK(clk), .Q(
        movement_array_roads[19]) );
  DFFHQX1 movement_array_roads_reg_10__1_ ( .D(n189), .CK(clk), .Q(
        movement_array_roads[21]) );
  DFFHQX1 movement_array_roads_reg_9__1_ ( .D(n187), .CK(clk), .Q(
        movement_array_roads[23]) );
  DFFHQX1 movement_array_roads_reg_8__1_ ( .D(n185), .CK(clk), .Q(
        movement_array_roads[25]) );
  DFFHQX1 movement_array_roads_reg_7__1_ ( .D(n183), .CK(clk), .Q(
        movement_array_roads[27]) );
  DFFHQX1 movement_array_roads_reg_6__1_ ( .D(n181), .CK(clk), .Q(
        movement_array_roads[29]) );
  DFFHQX1 movement_array_roads_reg_5__1_ ( .D(n179), .CK(clk), .Q(
        movement_array_roads[31]) );
  DFFHQX1 movement_array_roads_reg_4__1_ ( .D(n177), .CK(clk), .Q(
        movement_array_roads[33]) );
  DFFHQX1 movement_array_roads_reg_3__1_ ( .D(n175), .CK(clk), .Q(
        movement_array_roads[35]) );
  DFFHQX1 movement_array_roads_reg_2__1_ ( .D(n173), .CK(clk), .Q(
        movement_array_roads[37]) );
  DFFHQX1 movement_array_roads_reg_1__1_ ( .D(n171), .CK(clk), .Q(
        movement_array_roads[39]) );
  DFFHQX1 movement_array_roads_reg_0__1_ ( .D(n169), .CK(clk), .Q(
        movement_array_roads[41]) );
  DFFHQX1 movement_array_roads_reg_20__0_ ( .D(n210), .CK(clk), .Q(
        movement_array_roads[0]) );
  DFFHQX1 movement_array_roads_reg_19__0_ ( .D(n208), .CK(clk), .Q(
        movement_array_roads[2]) );
  DFFHQX1 movement_array_roads_reg_18__0_ ( .D(n206), .CK(clk), .Q(
        movement_array_roads[4]) );
  DFFHQX1 movement_array_roads_reg_17__0_ ( .D(n204), .CK(clk), .Q(
        movement_array_roads[6]) );
  DFFHQX1 movement_array_roads_reg_16__0_ ( .D(n202), .CK(clk), .Q(
        movement_array_roads[8]) );
  DFFHQX1 movement_array_roads_reg_15__0_ ( .D(n200), .CK(clk), .Q(
        movement_array_roads[10]) );
  DFFHQX1 movement_array_roads_reg_14__0_ ( .D(n198), .CK(clk), .Q(
        movement_array_roads[12]) );
  DFFHQX1 movement_array_roads_reg_13__0_ ( .D(n196), .CK(clk), .Q(
        movement_array_roads[14]) );
  DFFHQX1 movement_array_roads_reg_12__0_ ( .D(n194), .CK(clk), .Q(
        movement_array_roads[16]) );
  DFFHQX1 movement_array_roads_reg_11__0_ ( .D(n192), .CK(clk), .Q(
        movement_array_roads[18]) );
  DFFHQX1 movement_array_roads_reg_10__0_ ( .D(n190), .CK(clk), .Q(
        movement_array_roads[20]) );
  DFFHQX1 movement_array_roads_reg_9__0_ ( .D(n188), .CK(clk), .Q(
        movement_array_roads[22]) );
  DFFHQX1 movement_array_roads_reg_8__0_ ( .D(n186), .CK(clk), .Q(
        movement_array_roads[24]) );
  DFFHQX1 movement_array_roads_reg_7__0_ ( .D(n184), .CK(clk), .Q(
        movement_array_roads[26]) );
  DFFHQX1 movement_array_roads_reg_6__0_ ( .D(n182), .CK(clk), .Q(
        movement_array_roads[28]) );
  DFFHQX1 movement_array_roads_reg_5__0_ ( .D(n180), .CK(clk), .Q(
        movement_array_roads[30]) );
  DFFHQX1 movement_array_roads_reg_4__0_ ( .D(n178), .CK(clk), .Q(
        movement_array_roads[32]) );
  DFFHQX1 movement_array_roads_reg_3__0_ ( .D(n176), .CK(clk), .Q(
        movement_array_roads[34]) );
  DFFHQX1 movement_array_roads_reg_2__0_ ( .D(n174), .CK(clk), .Q(
        movement_array_roads[36]) );
  DFFHQX1 movement_array_roads_reg_1__0_ ( .D(n172), .CK(clk), .Q(
        movement_array_roads[38]) );
  DFFHQX1 movement_array_roads_reg_0__0_ ( .D(n170), .CK(clk), .Q(
        movement_array_roads[40]) );
  DFFSX1 curr_state_reg_0_ ( .D(n384), .CK(clk), .SN(rst_n), .Q(n385), .QN(
        curr_state_0_) );
  DFFSX1 curr_state_reg_1_ ( .D(n387), .CK(clk), .SN(rst_n), .Q(n386), .QN(
        out_valid) );
  DFFRHQXL out_reg_0_ ( .D(n147), .CK(clk), .RN(rst_n), .Q(out[0]) );
  DFFRHQXL out_reg_1_ ( .D(n146), .CK(clk), .RN(rst_n), .Q(out[1]) );
  NOR2XL U243 ( .A(in1[0]), .B(in1[1]), .Y(n250) );
  NOR2XL U244 ( .A(in2[0]), .B(in2[1]), .Y(n251) );
  NOR2XL U245 ( .A(curr_row_num[0]), .B(n352), .Y(n353) );
  NOR2XL U246 ( .A(n293), .B(curr_row_num[1]), .Y(n295) );
  NOR2XL U247 ( .A(n356), .B(n292), .Y(n359) );
  NOR2XL U248 ( .A(out_valid), .B(n291), .Y(n246) );
  NOR2XL U249 ( .A(n356), .B(n348), .Y(n350) );
  NOR2XL U250 ( .A(n356), .B(n290), .Y(n288) );
  NOR2XL U251 ( .A(process_counter[1]), .B(process_counter[0]), .Y(n245) );
  NOR2XL U252 ( .A(n356), .B(n291), .Y(N89) );
  NOR2X1 U253 ( .A(n274), .B(n273), .Y(N87) );
  AOI32XL U254 ( .A0(n298), .A1(n359), .A2(process_counter[0]), .B0(n297), 
        .B1(n359), .Y(n307) );
  AOI31XL U255 ( .A0(n358), .A1(n357), .A2(n359), .B0(n356), .Y(n381) );
  NOR2X1 U256 ( .A(output_counter[0]), .B(n387), .Y(N66) );
  NOR2X1 U257 ( .A(n356), .B(process_counter[0]), .Y(N84) );
  NOR2X1 U258 ( .A(n246), .B(n228), .Y(n356) );
  NOR2X1 U259 ( .A(n239), .B(output_counter[5]), .Y(n241) );
  NOR2X1 U260 ( .A(n237), .B(output_counter[4]), .Y(n238) );
  NOR2X1 U261 ( .A(n243), .B(output_counter[3]), .Y(n236) );
  NOR2X1 U262 ( .A(n242), .B(output_counter[2]), .Y(n244) );
  NOR2X1 U263 ( .A(output_counter[1]), .B(output_counter[0]), .Y(n235) );
  NOR2X1 U264 ( .A(in3[0]), .B(in3[1]), .Y(n252) );
  OAI33XL U265 ( .A0(curr_state_0_), .A1(n240), .A2(n386), .B0(n385), .B1(
        in_valid), .B2(out_valid), .Y(n228) );
  NAND2XL U266 ( .A(n298), .B(n228), .Y(n233) );
  NAND4BXL U267 ( .AN(n271), .B(process_counter[0]), .C(
        movement_array_obstacles[0]), .D(n228), .Y(n232) );
  NOR2BX1 U268 ( .AN(n359), .B(n381), .Y(n383) );
  INVXL U269 ( .A(n257), .Y(n259) );
  OAI32XL U270 ( .A0(curr_row_num[0]), .A1(in1[0]), .A2(in1[1]), .B0(n248), 
        .B1(n351), .Y(n257) );
  INVXL U271 ( .A(n249), .Y(n248) );
  OAI32XL U272 ( .A0(curr_row_num[0]), .A1(in3[0]), .A2(in3[1]), .B0(n247), 
        .B1(n351), .Y(n258) );
  INVXL U273 ( .A(n251), .Y(n247) );
  NOR2X1 U274 ( .A(n253), .B(n260), .Y(n262) );
  NAND2XL U275 ( .A(n246), .B(n297), .Y(n265) );
  NAND2XL U276 ( .A(n267), .B(n265), .Y(n266) );
  OAI21XL U277 ( .A0(n291), .A1(in_valid_r), .B0(process_start_flag), .Y(n292)
         );
  NAND2XL U278 ( .A(n267), .B(n357), .Y(n273) );
  NOR2X1 U279 ( .A(in0[0]), .B(in0[1]), .Y(n249) );
  NAND2BXL U280 ( .AN(in_valid_r), .B(N89), .Y(n299) );
  NOR2X1 U281 ( .A(process_counter[3]), .B(n269), .Y(n298) );
  INVXL U282 ( .A(n297), .Y(n357) );
  INVXL U283 ( .A(n307), .Y(n348) );
  AOI31XL U284 ( .A0(end_row_num[0]), .A1(n296), .A2(n351), .B0(n295), .Y(n306) );
  INVXL U285 ( .A(n299), .Y(n303) );
  AOI32XL U286 ( .A0(n308), .A1(n299), .A2(n306), .B0(n307), .B1(n299), .Y(
        n304) );
  NOR4XL U287 ( .A(process_counter[1]), .B(process_counter[2]), .C(
        process_counter[0]), .D(n275), .Y(n297) );
  AOI2BB1XL U288 ( .A0N(process_counter[2]), .A1N(process_counter[1]), .B0(
        n276), .Y(n290) );
  NAND2XL U289 ( .A(n275), .B(N84), .Y(n276) );
  INVXL U290 ( .A(in_valid), .Y(n291) );
  INVXL U291 ( .A(n268), .Y(n270) );
  AND2XL U292 ( .A(n239), .B(output_counter[5]), .Y(n240) );
  AND2XL U293 ( .A(n237), .B(output_counter[4]), .Y(n239) );
  AND2XL U294 ( .A(n243), .B(output_counter[3]), .Y(n237) );
  AND2XL U295 ( .A(n242), .B(output_counter[2]), .Y(n243) );
  AND2XL U296 ( .A(output_counter[1]), .B(output_counter[0]), .Y(n242) );
  OAI211XL U297 ( .A0(n230), .A1(n233), .B0(n232), .C0(n229), .Y(n147) );
  NAND2XL U298 ( .A(n246), .B(out[0]), .Y(n229) );
  OAI211XL U299 ( .A0(n234), .A1(n233), .B0(n232), .C0(n231), .Y(n146) );
  NAND2XL U300 ( .A(n246), .B(out[1]), .Y(n231) );
  OAI2BB1XL U301 ( .A0N(n350), .A1N(movement_array_roads[40]), .B0(n347), .Y(
        n170) );
  NAND2XL U302 ( .A(movement_array_roads[38]), .B(n348), .Y(n347) );
  OAI2BB1XL U303 ( .A0N(n350), .A1N(movement_array_roads[38]), .B0(n345), .Y(
        n172) );
  NAND2XL U304 ( .A(movement_array_roads[36]), .B(n348), .Y(n345) );
  OAI2BB1XL U305 ( .A0N(n350), .A1N(movement_array_roads[36]), .B0(n343), .Y(
        n174) );
  NAND2XL U306 ( .A(movement_array_roads[34]), .B(n348), .Y(n343) );
  OAI2BB1XL U307 ( .A0N(n350), .A1N(movement_array_roads[34]), .B0(n341), .Y(
        n176) );
  NAND2XL U308 ( .A(movement_array_roads[32]), .B(n348), .Y(n341) );
  OAI2BB1XL U309 ( .A0N(n350), .A1N(movement_array_roads[32]), .B0(n339), .Y(
        n178) );
  NAND2XL U310 ( .A(movement_array_roads[30]), .B(n348), .Y(n339) );
  OAI2BB1XL U311 ( .A0N(n350), .A1N(movement_array_roads[30]), .B0(n337), .Y(
        n180) );
  NAND2XL U312 ( .A(movement_array_roads[28]), .B(n348), .Y(n337) );
  OAI2BB1XL U313 ( .A0N(n350), .A1N(movement_array_roads[28]), .B0(n335), .Y(
        n182) );
  NAND2XL U314 ( .A(movement_array_roads[26]), .B(n348), .Y(n335) );
  OAI2BB1XL U315 ( .A0N(n350), .A1N(movement_array_roads[26]), .B0(n333), .Y(
        n184) );
  NAND2XL U316 ( .A(movement_array_roads[24]), .B(n348), .Y(n333) );
  OAI2BB1XL U317 ( .A0N(n350), .A1N(movement_array_roads[24]), .B0(n331), .Y(
        n186) );
  NAND2XL U318 ( .A(movement_array_roads[22]), .B(n348), .Y(n331) );
  OAI2BB1XL U319 ( .A0N(n350), .A1N(movement_array_roads[22]), .B0(n329), .Y(
        n188) );
  NAND2XL U320 ( .A(movement_array_roads[20]), .B(n348), .Y(n329) );
  OAI2BB1XL U321 ( .A0N(n350), .A1N(movement_array_roads[20]), .B0(n327), .Y(
        n190) );
  NAND2XL U322 ( .A(movement_array_roads[18]), .B(n348), .Y(n327) );
  OAI2BB1XL U323 ( .A0N(n350), .A1N(movement_array_roads[18]), .B0(n325), .Y(
        n192) );
  NAND2XL U324 ( .A(movement_array_roads[16]), .B(n348), .Y(n325) );
  OAI2BB1XL U325 ( .A0N(n350), .A1N(movement_array_roads[16]), .B0(n323), .Y(
        n194) );
  NAND2XL U326 ( .A(movement_array_roads[14]), .B(n348), .Y(n323) );
  OAI2BB1XL U327 ( .A0N(n350), .A1N(movement_array_roads[14]), .B0(n321), .Y(
        n196) );
  NAND2XL U328 ( .A(movement_array_roads[12]), .B(n348), .Y(n321) );
  OAI2BB1XL U329 ( .A0N(n350), .A1N(movement_array_roads[12]), .B0(n319), .Y(
        n198) );
  NAND2XL U330 ( .A(movement_array_roads[10]), .B(n348), .Y(n319) );
  OAI2BB1XL U331 ( .A0N(n350), .A1N(movement_array_roads[10]), .B0(n317), .Y(
        n200) );
  NAND2XL U332 ( .A(movement_array_roads[8]), .B(n348), .Y(n317) );
  OAI2BB1XL U333 ( .A0N(n350), .A1N(movement_array_roads[8]), .B0(n315), .Y(
        n202) );
  NAND2XL U334 ( .A(movement_array_roads[6]), .B(n348), .Y(n315) );
  OAI2BB1XL U335 ( .A0N(n350), .A1N(movement_array_roads[6]), .B0(n313), .Y(
        n204) );
  NAND2XL U336 ( .A(movement_array_roads[4]), .B(n348), .Y(n313) );
  OAI2BB1XL U337 ( .A0N(n350), .A1N(movement_array_roads[4]), .B0(n311), .Y(
        n206) );
  NAND2XL U338 ( .A(movement_array_roads[2]), .B(n348), .Y(n311) );
  OAI2BB1XL U339 ( .A0N(n350), .A1N(movement_array_roads[2]), .B0(n309), .Y(
        n208) );
  NAND2XL U340 ( .A(movement_array_roads[0]), .B(n348), .Y(n309) );
  OAI2BB2XL U341 ( .B0(n306), .B1(n307), .A0N(n350), .A1N(
        movement_array_roads[0]), .Y(n210) );
  OAI2BB1XL U342 ( .A0N(n350), .A1N(movement_array_roads[41]), .B0(n349), .Y(
        n169) );
  NAND2XL U343 ( .A(movement_array_roads[39]), .B(n348), .Y(n349) );
  OAI2BB1XL U344 ( .A0N(n350), .A1N(movement_array_roads[39]), .B0(n346), .Y(
        n171) );
  NAND2XL U345 ( .A(movement_array_roads[37]), .B(n348), .Y(n346) );
  OAI2BB1XL U346 ( .A0N(n350), .A1N(movement_array_roads[37]), .B0(n344), .Y(
        n173) );
  NAND2XL U347 ( .A(movement_array_roads[35]), .B(n348), .Y(n344) );
  OAI2BB1XL U348 ( .A0N(n350), .A1N(movement_array_roads[35]), .B0(n342), .Y(
        n175) );
  NAND2XL U349 ( .A(movement_array_roads[33]), .B(n348), .Y(n342) );
  OAI2BB1XL U350 ( .A0N(n350), .A1N(movement_array_roads[33]), .B0(n340), .Y(
        n177) );
  NAND2XL U351 ( .A(movement_array_roads[31]), .B(n348), .Y(n340) );
  OAI2BB1XL U352 ( .A0N(n350), .A1N(movement_array_roads[31]), .B0(n338), .Y(
        n179) );
  NAND2XL U353 ( .A(movement_array_roads[29]), .B(n348), .Y(n338) );
  OAI2BB1XL U354 ( .A0N(n350), .A1N(movement_array_roads[29]), .B0(n336), .Y(
        n181) );
  NAND2XL U355 ( .A(movement_array_roads[27]), .B(n348), .Y(n336) );
  OAI2BB1XL U356 ( .A0N(n350), .A1N(movement_array_roads[27]), .B0(n334), .Y(
        n183) );
  NAND2XL U357 ( .A(movement_array_roads[25]), .B(n348), .Y(n334) );
  OAI2BB1XL U358 ( .A0N(n350), .A1N(movement_array_roads[25]), .B0(n332), .Y(
        n185) );
  NAND2XL U359 ( .A(movement_array_roads[23]), .B(n348), .Y(n332) );
  OAI2BB1XL U360 ( .A0N(n350), .A1N(movement_array_roads[23]), .B0(n330), .Y(
        n187) );
  NAND2XL U361 ( .A(movement_array_roads[21]), .B(n348), .Y(n330) );
  OAI2BB1XL U362 ( .A0N(n350), .A1N(movement_array_roads[21]), .B0(n328), .Y(
        n189) );
  NAND2XL U363 ( .A(movement_array_roads[19]), .B(n348), .Y(n328) );
  OAI2BB1XL U364 ( .A0N(n350), .A1N(movement_array_roads[19]), .B0(n326), .Y(
        n191) );
  NAND2XL U365 ( .A(movement_array_roads[17]), .B(n348), .Y(n326) );
  OAI2BB1XL U366 ( .A0N(n350), .A1N(movement_array_roads[17]), .B0(n324), .Y(
        n193) );
  NAND2XL U367 ( .A(movement_array_roads[15]), .B(n348), .Y(n324) );
  OAI2BB1XL U368 ( .A0N(n350), .A1N(movement_array_roads[15]), .B0(n322), .Y(
        n195) );
  NAND2XL U369 ( .A(movement_array_roads[13]), .B(n348), .Y(n322) );
  OAI2BB1XL U370 ( .A0N(n350), .A1N(movement_array_roads[13]), .B0(n320), .Y(
        n197) );
  NAND2XL U371 ( .A(movement_array_roads[11]), .B(n348), .Y(n320) );
  OAI2BB1XL U372 ( .A0N(n350), .A1N(movement_array_roads[11]), .B0(n318), .Y(
        n199) );
  NAND2XL U373 ( .A(movement_array_roads[9]), .B(n348), .Y(n318) );
  OAI2BB1XL U374 ( .A0N(n350), .A1N(movement_array_roads[9]), .B0(n316), .Y(
        n201) );
  NAND2XL U375 ( .A(movement_array_roads[7]), .B(n348), .Y(n316) );
  OAI2BB1XL U376 ( .A0N(n350), .A1N(movement_array_roads[7]), .B0(n314), .Y(
        n203) );
  NAND2XL U377 ( .A(movement_array_roads[5]), .B(n348), .Y(n314) );
  OAI2BB1XL U378 ( .A0N(n350), .A1N(movement_array_roads[5]), .B0(n312), .Y(
        n205) );
  NAND2XL U379 ( .A(movement_array_roads[3]), .B(n348), .Y(n312) );
  OAI2BB1XL U380 ( .A0N(n350), .A1N(movement_array_roads[3]), .B0(n310), .Y(
        n207) );
  NAND2XL U381 ( .A(movement_array_roads[1]), .B(n348), .Y(n310) );
  OAI2BB2XL U382 ( .B0(n308), .B1(n307), .A0N(n350), .A1N(
        movement_array_roads[1]), .Y(n209) );
  OAI2BB1XL U383 ( .A0N(n383), .A1N(movement_array_obstacles[1]), .B0(n382), 
        .Y(n148) );
  NAND2XL U384 ( .A(movement_array_obstacles[0]), .B(n381), .Y(n382) );
  OAI2BB1XL U385 ( .A0N(n383), .A1N(movement_array_obstacles[2]), .B0(n380), 
        .Y(n149) );
  NAND2XL U386 ( .A(movement_array_obstacles[1]), .B(n381), .Y(n380) );
  OAI2BB1XL U387 ( .A0N(n383), .A1N(movement_array_obstacles[3]), .B0(n379), 
        .Y(n150) );
  NAND2XL U388 ( .A(movement_array_obstacles[2]), .B(n381), .Y(n379) );
  OAI2BB1XL U389 ( .A0N(n383), .A1N(movement_array_obstacles[4]), .B0(n378), 
        .Y(n151) );
  NAND2XL U390 ( .A(movement_array_obstacles[3]), .B(n381), .Y(n378) );
  OAI2BB1XL U391 ( .A0N(n383), .A1N(movement_array_obstacles[5]), .B0(n377), 
        .Y(n152) );
  NAND2XL U392 ( .A(movement_array_obstacles[4]), .B(n381), .Y(n377) );
  OAI2BB1XL U393 ( .A0N(n383), .A1N(movement_array_obstacles[6]), .B0(n376), 
        .Y(n153) );
  NAND2XL U394 ( .A(movement_array_obstacles[5]), .B(n381), .Y(n376) );
  OAI2BB1XL U395 ( .A0N(n383), .A1N(movement_array_obstacles[7]), .B0(n375), 
        .Y(n154) );
  NAND2XL U396 ( .A(movement_array_obstacles[6]), .B(n381), .Y(n375) );
  OAI2BB1XL U397 ( .A0N(n383), .A1N(movement_array_obstacles[8]), .B0(n374), 
        .Y(n155) );
  NAND2XL U398 ( .A(movement_array_obstacles[7]), .B(n381), .Y(n374) );
  OAI2BB1XL U399 ( .A0N(n383), .A1N(movement_array_obstacles[9]), .B0(n373), 
        .Y(n156) );
  NAND2XL U400 ( .A(movement_array_obstacles[8]), .B(n381), .Y(n373) );
  OAI2BB1XL U401 ( .A0N(n383), .A1N(movement_array_obstacles[10]), .B0(n372), 
        .Y(n157) );
  NAND2XL U402 ( .A(movement_array_obstacles[9]), .B(n381), .Y(n372) );
  OAI2BB1XL U403 ( .A0N(n383), .A1N(movement_array_obstacles[11]), .B0(n371), 
        .Y(n158) );
  NAND2XL U404 ( .A(movement_array_obstacles[10]), .B(n381), .Y(n371) );
  OAI2BB1XL U405 ( .A0N(n383), .A1N(movement_array_obstacles[12]), .B0(n370), 
        .Y(n159) );
  NAND2XL U406 ( .A(movement_array_obstacles[11]), .B(n381), .Y(n370) );
  OAI2BB1XL U407 ( .A0N(n383), .A1N(movement_array_obstacles[13]), .B0(n369), 
        .Y(n160) );
  NAND2XL U408 ( .A(movement_array_obstacles[12]), .B(n381), .Y(n369) );
  OAI2BB1XL U409 ( .A0N(n383), .A1N(movement_array_obstacles[14]), .B0(n368), 
        .Y(n161) );
  NAND2XL U410 ( .A(movement_array_obstacles[13]), .B(n381), .Y(n368) );
  OAI2BB1XL U411 ( .A0N(n383), .A1N(movement_array_obstacles[15]), .B0(n367), 
        .Y(n162) );
  NAND2XL U412 ( .A(movement_array_obstacles[14]), .B(n381), .Y(n367) );
  OAI2BB1XL U413 ( .A0N(n383), .A1N(movement_array_obstacles[16]), .B0(n366), 
        .Y(n163) );
  NAND2XL U414 ( .A(movement_array_obstacles[15]), .B(n381), .Y(n366) );
  OAI2BB1XL U415 ( .A0N(n383), .A1N(movement_array_obstacles[17]), .B0(n365), 
        .Y(n164) );
  NAND2XL U416 ( .A(movement_array_obstacles[16]), .B(n381), .Y(n365) );
  OAI2BB1XL U417 ( .A0N(n383), .A1N(movement_array_obstacles[18]), .B0(n364), 
        .Y(n165) );
  NAND2XL U418 ( .A(movement_array_obstacles[17]), .B(n381), .Y(n364) );
  OAI2BB1XL U419 ( .A0N(n383), .A1N(movement_array_obstacles[19]), .B0(n363), 
        .Y(n166) );
  NAND2XL U420 ( .A(movement_array_obstacles[18]), .B(n381), .Y(n363) );
  OAI2BB1XL U421 ( .A0N(n381), .A1N(movement_array_obstacles[19]), .B0(n362), 
        .Y(n167) );
  NAND2XL U422 ( .A(n383), .B(movement_array_obstacles[20]), .Y(n362) );
  OAI2BB2XL U423 ( .B0(n361), .B1(n360), .A0N(n381), .A1N(
        movement_array_obstacles[20]), .Y(n168) );
  OAI22XL U424 ( .A0(n293), .A1(n266), .B0(n265), .B1(n264), .Y(n212) );
  INVXL U425 ( .A(n263), .Y(n264) );
  OAI22XL U426 ( .A0(n262), .A1(n261), .B0(n352), .B1(n260), .Y(n263) );
  OAI22XL U427 ( .A0(n256), .A1(n266), .B0(n265), .B1(n255), .Y(n213) );
  MXI2XL U428 ( .A(curr_row_num[0]), .B(n351), .S0(n254), .Y(n255) );
  AOI2BB1XL U429 ( .A0N(n258), .A1N(n257), .B0(n262), .Y(n254) );
  AOI2BB2XL U430 ( .B0(n305), .B1(n304), .A0N(n304), .A1N(curr_row_num[1]), 
        .Y(n211) );
  AOI22XL U431 ( .A0(n303), .A1(init[1]), .B0(n359), .B1(n302), .Y(n305) );
  MXI2XL U432 ( .A(n306), .B(n308), .S0(n301), .Y(n302) );
  MXI2XL U433 ( .A(n351), .B(n300), .S0(n304), .Y(n214) );
  AOI22XL U434 ( .A0(n303), .A1(init[0]), .B0(n359), .B1(n351), .Y(n300) );
  AOI2BB1XL U435 ( .A0N(process_start_flag), .A1N(n297), .B0(n356), .Y(N129)
         );
  OAI2BB1XL U436 ( .A0N(n290), .A1N(my_FIFO[1]), .B0(n289), .Y(n215) );
  NAND2XL U437 ( .A(n288), .B(my_FIFO[0]), .Y(n289) );
  OAI2BB1XL U438 ( .A0N(n288), .A1N(my_FIFO[1]), .B0(n277), .Y(n226) );
  NAND2XL U439 ( .A(my_FIFO[2]), .B(n290), .Y(n277) );
  OAI2BB1XL U440 ( .A0N(n288), .A1N(my_FIFO[2]), .B0(n278), .Y(n225) );
  NAND2XL U441 ( .A(in3[0]), .B(n290), .Y(n278) );
  OAI2BB1XL U442 ( .A0N(n290), .A1N(my_FIFO[4]), .B0(n279), .Y(n224) );
  NAND2XL U443 ( .A(n288), .B(my_FIFO[3]), .Y(n279) );
  OAI2BB1XL U444 ( .A0N(n288), .A1N(my_FIFO[4]), .B0(n280), .Y(n223) );
  NAND2XL U445 ( .A(my_FIFO[5]), .B(n290), .Y(n280) );
  OAI2BB1XL U446 ( .A0N(n288), .A1N(my_FIFO[5]), .B0(n281), .Y(n222) );
  NAND2XL U447 ( .A(in2[0]), .B(n290), .Y(n281) );
  OAI2BB1XL U448 ( .A0N(n290), .A1N(my_FIFO[7]), .B0(n282), .Y(n221) );
  NAND2XL U449 ( .A(n288), .B(my_FIFO[6]), .Y(n282) );
  OAI2BB1XL U450 ( .A0N(n288), .A1N(my_FIFO[7]), .B0(n283), .Y(n220) );
  NAND2XL U451 ( .A(my_FIFO[8]), .B(n290), .Y(n283) );
  OAI2BB1XL U452 ( .A0N(n288), .A1N(my_FIFO[8]), .B0(n284), .Y(n219) );
  NAND2XL U453 ( .A(in1[0]), .B(n290), .Y(n284) );
  OAI2BB1XL U454 ( .A0N(n290), .A1N(my_FIFO[10]), .B0(n285), .Y(n218) );
  NAND2XL U455 ( .A(n288), .B(my_FIFO[9]), .Y(n285) );
  OAI2BB1XL U456 ( .A0N(n288), .A1N(my_FIFO[10]), .B0(n286), .Y(n217) );
  NAND2XL U457 ( .A(my_FIFO[11]), .B(n290), .Y(n286) );
  OAI2BB1XL U458 ( .A0N(n288), .A1N(my_FIFO[11]), .B0(n287), .Y(n216) );
  NAND2XL U459 ( .A(in0[0]), .B(n290), .Y(n287) );
  NOR3XL U460 ( .A(n356), .B(n245), .C(n270), .Y(N85) );
  NOR3XL U461 ( .A(n241), .B(n387), .C(n240), .Y(N71) );
  NOR3XL U462 ( .A(n238), .B(n387), .C(n239), .Y(N70) );
  NOR3XL U463 ( .A(n236), .B(n387), .C(n237), .Y(N69) );
  NOR3XL U464 ( .A(n244), .B(n387), .C(n243), .Y(N68) );
  NOR3XL U465 ( .A(n235), .B(n387), .C(n242), .Y(N67) );
  INVXL U466 ( .A(n228), .Y(n387) );
  INVXL U467 ( .A(n246), .Y(n384) );
  NAND2XL U468 ( .A(process_counter[1]), .B(process_counter[0]), .Y(n268) );
  INVXL U469 ( .A(process_counter[0]), .Y(n358) );
  AOI22XL U470 ( .A0(n270), .A1(movement_array_roads[38]), .B0(
        movement_array_roads[40]), .B1(n358), .Y(n230) );
  INVXL U471 ( .A(process_counter[2]), .Y(n269) );
  AND2XL U472 ( .A(process_counter[1]), .B(n298), .Y(n271) );
  AOI22XL U473 ( .A0(n270), .A1(movement_array_roads[39]), .B0(
        movement_array_roads[41]), .B1(n358), .Y(n234) );
  INVXL U474 ( .A(end_row_num[0]), .Y(n256) );
  INVXL U475 ( .A(n356), .Y(n267) );
  INVXL U476 ( .A(process_counter[3]), .Y(n275) );
  INVXL U477 ( .A(curr_row_num[0]), .Y(n351) );
  AOI221XL U478 ( .A0(n250), .A1(curr_row_num[0]), .B0(n249), .B1(n351), .C0(
        curr_row_num[1]), .Y(n253) );
  INVXL U479 ( .A(curr_row_num[1]), .Y(n352) );
  AOI221XL U480 ( .A0(curr_row_num[0]), .A1(n252), .B0(n351), .B1(n251), .C0(
        n352), .Y(n260) );
  INVXL U481 ( .A(end_row_num[1]), .Y(n293) );
  AOI22XL U482 ( .A0(curr_row_num[1]), .A1(n351), .B0(curr_row_num[0]), .B1(
        n352), .Y(n301) );
  AOI222XL U483 ( .A0(n259), .A1(n258), .B0(n259), .B1(n352), .C0(n258), .C1(
        n301), .Y(n261) );
  AOI221XL U484 ( .A0(process_counter[2]), .A1(n270), .B0(n269), .B1(n268), 
        .C0(n273), .Y(N86) );
  NAND2XL U485 ( .A(process_counter[2]), .B(n270), .Y(n272) );
  AOI22XL U486 ( .A0(process_counter[3]), .A1(n272), .B0(process_counter[0]), 
        .B1(n271), .Y(n274) );
  NAND2XL U487 ( .A(n293), .B(curr_row_num[1]), .Y(n296) );
  OAI31XL U488 ( .A0(n351), .A1(n295), .A2(end_row_num[0]), .B0(n296), .Y(n294) );
  INVXL U489 ( .A(n294), .Y(n308) );
  AOI22XL U490 ( .A0(curr_row_num[0]), .A1(my_FIFO[6]), .B0(my_FIFO[9]), .B1(
        n351), .Y(n354) );
  OAI2BB2XL U491 ( .B0(curr_row_num[1]), .B1(n354), .A0N(my_FIFO[3]), .A1N(
        n353), .Y(n355) );
  AOI31XL U492 ( .A0(curr_row_num[1]), .A1(curr_row_num[0]), .A2(my_FIFO[0]), 
        .B0(n355), .Y(n361) );
  INVXL U493 ( .A(n383), .Y(n360) );
endmodule

