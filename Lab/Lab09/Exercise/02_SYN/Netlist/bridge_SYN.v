/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Ultra(TM) in wire load mode
// Version   : T-2022.03
// Date      : Wed May  3 02:48:22 2023
/////////////////////////////////////////////////////////////


module bridge ( clk, inf_rst_n, inf_C_addr, inf_C_data_w, inf_C_in_valid, 
        inf_C_r_wb, inf_AR_READY, inf_R_VALID, inf_R_RESP, inf_R_DATA, 
        inf_AW_READY, inf_W_READY, inf_B_VALID, inf_B_RESP, inf_C_out_valid, 
        inf_C_data_r, inf_AR_VALID, inf_AR_ADDR, inf_R_READY, inf_AW_VALID, 
        inf_AW_ADDR, inf_W_VALID, inf_W_DATA, inf_B_READY );
  input [7:0] inf_C_addr;
  input [63:0] inf_C_data_w;
  input [1:0] inf_R_RESP;
  input [63:0] inf_R_DATA;
  input [1:0] inf_B_RESP;
  output [63:0] inf_C_data_r;
  output [16:0] inf_AR_ADDR;
  output [16:0] inf_AW_ADDR;
  output [63:0] inf_W_DATA;
  input clk, inf_rst_n, inf_C_in_valid, inf_C_r_wb, inf_AR_READY, inf_R_VALID,
         inf_AW_READY, inf_W_READY, inf_B_VALID;
  output inf_C_out_valid, inf_AR_VALID, inf_R_READY, inf_AW_VALID, inf_W_VALID,
         inf_B_READY;
  wire   N58, N59, N60, N61, N62, N63, N64, N65, N66, N67, N68, N69, N70, N71,
         N72, N73, N74, N75, N76, N77, N78, N79, N80, N81, N82, N83, N84, N85,
         N86, N87, N88, N89, N90, N91, N92, N93, N94, N95, N96, N97, N98, N99,
         N100, N101, N102, N103, N104, N105, N106, N107, N108, N109, N110,
         N111, N112, N113, N114, N115, N116, N117, N118, N119, N120, N121,
         N122, N126, N127, N128, N129, N130, N131, N132, N133, N141, N151,
         N152, N153, N154, N155, N156, N157, N158, N165, N166, N167, N168,
         N169, N170, N171, N172, N173, N174, N175, N176, N177, N178, N179,
         N180, N181, N182, N183, N184, N185, N186, N187, N188, N189, N190,
         N191, N192, N193, N194, N195, N196, N197, N198, N199, N200, N201,
         N202, N203, N204, N205, N206, N207, N208, N209, N210, N211, N212,
         N213, N214, N215, N216, N217, N218, N219, N220, N221, N222, N223,
         N224, N225, N226, N227, N228, n19, n21, n22, n55, n56, n57, n58, n59,
         n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73,
         n74, n75, n78, n79, n80;
  wire   [2:0] curr_state;

  DFFSX1 curr_state_reg_1_ ( .D(n80), .CK(clk), .SN(inf_rst_n), .QN(
        curr_state[1]) );
  DFFSX1 curr_state_reg_2_ ( .D(n75), .CK(clk), .SN(inf_rst_n), .Q(n78), .QN(
        curr_state[2]) );
  DFFSX1 curr_state_reg_0_ ( .D(n74), .CK(clk), .SN(inf_rst_n), .Q(n79), .QN(
        curr_state[0]) );
  DFFRHQXL C_data_r_t_reg_14_ ( .D(N73), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[54]) );
  DFFRHQXL C_data_r_t_reg_29_ ( .D(N88), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[37]) );
  DFFRHQXL C_data_r_t_reg_44_ ( .D(N103), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[20]) );
  DFFRHQXL C_data_r_t_reg_59_ ( .D(N118), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[3]) );
  DFFRHQXL inf_AW_ADDR_reg_9_ ( .D(N157), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[9]) );
  DFFRHQXL inf_W_DATA_reg_55_ ( .D(N220), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[55]) );
  DFFRHQXL inf_W_DATA_reg_40_ ( .D(N205), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[40]) );
  DFFRHQXL inf_W_DATA_reg_25_ ( .D(N190), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[25]) );
  DFFRHQXL inf_W_DATA_reg_10_ ( .D(N175), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[10]) );
  DFFRHQXL inf_AW_ADDR_reg_16_ ( .D(n21), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[16]) );
  DFFRHQXL C_data_r_t_reg_0_ ( .D(N59), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[56]) );
  DFFRHQXL C_data_r_t_reg_1_ ( .D(N60), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[57]) );
  DFFRHQXL C_data_r_t_reg_2_ ( .D(N61), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[58]) );
  DFFRHQXL C_data_r_t_reg_3_ ( .D(N62), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[59]) );
  DFFRHQXL C_data_r_t_reg_4_ ( .D(N63), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[60]) );
  DFFRHQXL C_data_r_t_reg_5_ ( .D(N64), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[61]) );
  DFFRHQXL C_data_r_t_reg_6_ ( .D(N65), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[62]) );
  DFFRHQXL C_data_r_t_reg_7_ ( .D(N66), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[63]) );
  DFFRHQXL C_data_r_t_reg_8_ ( .D(N67), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[48]) );
  DFFRHQXL C_data_r_t_reg_9_ ( .D(N68), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[49]) );
  DFFRHQXL C_data_r_t_reg_10_ ( .D(N69), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[50]) );
  DFFRHQXL C_data_r_t_reg_11_ ( .D(N70), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[51]) );
  DFFRHQXL C_data_r_t_reg_12_ ( .D(N71), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[52]) );
  DFFRHQXL C_data_r_t_reg_13_ ( .D(N72), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[53]) );
  DFFRHQXL C_data_r_t_reg_15_ ( .D(N74), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[55]) );
  DFFRHQXL C_data_r_t_reg_16_ ( .D(N75), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[40]) );
  DFFRHQXL C_data_r_t_reg_17_ ( .D(N76), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[41]) );
  DFFRHQXL C_data_r_t_reg_18_ ( .D(N77), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[42]) );
  DFFRHQXL C_data_r_t_reg_19_ ( .D(N78), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[43]) );
  DFFRHQXL C_data_r_t_reg_20_ ( .D(N79), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[44]) );
  DFFRHQXL C_data_r_t_reg_21_ ( .D(N80), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[45]) );
  DFFRHQXL C_data_r_t_reg_22_ ( .D(N81), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[46]) );
  DFFRHQXL C_data_r_t_reg_23_ ( .D(N82), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[47]) );
  DFFRHQXL C_data_r_t_reg_24_ ( .D(N83), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[32]) );
  DFFRHQXL C_data_r_t_reg_25_ ( .D(N84), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[33]) );
  DFFRHQXL C_data_r_t_reg_26_ ( .D(N85), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[34]) );
  DFFRHQXL C_data_r_t_reg_27_ ( .D(N86), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[35]) );
  DFFRHQXL C_data_r_t_reg_28_ ( .D(N87), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[36]) );
  DFFRHQXL C_data_r_t_reg_30_ ( .D(N89), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[38]) );
  DFFRHQXL C_data_r_t_reg_31_ ( .D(N90), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[39]) );
  DFFRHQXL C_data_r_t_reg_32_ ( .D(N91), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[24]) );
  DFFRHQXL C_data_r_t_reg_33_ ( .D(N92), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[25]) );
  DFFRHQXL C_data_r_t_reg_34_ ( .D(N93), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[26]) );
  DFFRHQXL C_data_r_t_reg_35_ ( .D(N94), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[27]) );
  DFFRHQXL C_data_r_t_reg_36_ ( .D(N95), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[28]) );
  DFFRHQXL C_data_r_t_reg_37_ ( .D(N96), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[29]) );
  DFFRHQXL C_data_r_t_reg_38_ ( .D(N97), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[30]) );
  DFFRHQXL C_data_r_t_reg_39_ ( .D(N98), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[31]) );
  DFFRHQXL C_data_r_t_reg_40_ ( .D(N99), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[16]) );
  DFFRHQXL C_data_r_t_reg_41_ ( .D(N100), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[17]) );
  DFFRHQXL C_data_r_t_reg_42_ ( .D(N101), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[18]) );
  DFFRHQXL C_data_r_t_reg_43_ ( .D(N102), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[19]) );
  DFFRHQXL C_data_r_t_reg_45_ ( .D(N104), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[21]) );
  DFFRHQXL C_data_r_t_reg_46_ ( .D(N105), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[22]) );
  DFFRHQXL C_data_r_t_reg_47_ ( .D(N106), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[23]) );
  DFFRHQXL C_data_r_t_reg_48_ ( .D(N107), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[8]) );
  DFFRHQXL C_data_r_t_reg_49_ ( .D(N108), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[9]) );
  DFFRHQXL C_data_r_t_reg_50_ ( .D(N109), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[10]) );
  DFFRHQXL C_data_r_t_reg_51_ ( .D(N110), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[11]) );
  DFFRHQXL C_data_r_t_reg_52_ ( .D(N111), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[12]) );
  DFFRHQXL C_data_r_t_reg_53_ ( .D(N112), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[13]) );
  DFFRHQXL C_data_r_t_reg_54_ ( .D(N113), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[14]) );
  DFFRHQXL C_data_r_t_reg_55_ ( .D(N114), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[15]) );
  DFFRHQXL C_data_r_t_reg_56_ ( .D(N115), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[0]) );
  DFFRHQXL C_data_r_t_reg_57_ ( .D(N116), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[1]) );
  DFFRHQXL C_data_r_t_reg_58_ ( .D(N117), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[2]) );
  DFFRHQXL C_data_r_t_reg_60_ ( .D(N119), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[4]) );
  DFFRHQXL C_data_r_t_reg_61_ ( .D(N120), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[5]) );
  DFFRHQXL C_data_r_t_reg_62_ ( .D(N121), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[6]) );
  DFFRHQXL C_data_r_t_reg_63_ ( .D(N122), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_data_r[7]) );
  DFFRHQXL inf_AR_ADDR_reg_10_ ( .D(N133), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[10]) );
  DFFRHQXL inf_AR_ADDR_reg_9_ ( .D(N132), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[9]) );
  DFFRHQXL inf_AR_ADDR_reg_8_ ( .D(N131), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[8]) );
  DFFRHQXL inf_AR_ADDR_reg_7_ ( .D(N130), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[7]) );
  DFFRHQXL inf_AR_ADDR_reg_6_ ( .D(N129), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[6]) );
  DFFRHQXL inf_AR_ADDR_reg_5_ ( .D(N128), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[5]) );
  DFFRHQXL inf_AR_ADDR_reg_4_ ( .D(N127), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[4]) );
  DFFRHQXL inf_AR_ADDR_reg_3_ ( .D(N126), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[3]) );
  DFFRHQXL inf_R_READY_reg ( .D(N141), .CK(clk), .RN(inf_rst_n), .Q(
        inf_R_READY) );
  DFFRHQXL inf_AW_ADDR_reg_10_ ( .D(N158), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[10]) );
  DFFRHQXL inf_AW_ADDR_reg_8_ ( .D(N156), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[8]) );
  DFFRHQXL inf_AW_ADDR_reg_7_ ( .D(N155), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[7]) );
  DFFRHQXL inf_AW_ADDR_reg_6_ ( .D(N154), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[6]) );
  DFFRHQXL inf_AW_ADDR_reg_5_ ( .D(N153), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[5]) );
  DFFRHQXL inf_AW_ADDR_reg_4_ ( .D(N152), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[4]) );
  DFFRHQXL inf_AW_ADDR_reg_3_ ( .D(N151), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AW_ADDR[3]) );
  DFFRHQXL inf_W_DATA_reg_63_ ( .D(N228), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[63]) );
  DFFRHQXL inf_W_DATA_reg_62_ ( .D(N227), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[62]) );
  DFFRHQXL inf_W_DATA_reg_61_ ( .D(N226), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[61]) );
  DFFRHQXL inf_W_DATA_reg_60_ ( .D(N225), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[60]) );
  DFFRHQXL inf_W_DATA_reg_59_ ( .D(N224), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[59]) );
  DFFRHQXL inf_W_DATA_reg_58_ ( .D(N223), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[58]) );
  DFFRHQXL inf_W_DATA_reg_57_ ( .D(N222), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[57]) );
  DFFRHQXL inf_W_DATA_reg_56_ ( .D(N221), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[56]) );
  DFFRHQXL inf_W_DATA_reg_54_ ( .D(N219), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[54]) );
  DFFRHQXL inf_W_DATA_reg_53_ ( .D(N218), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[53]) );
  DFFRHQXL inf_W_DATA_reg_52_ ( .D(N217), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[52]) );
  DFFRHQXL inf_W_DATA_reg_51_ ( .D(N216), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[51]) );
  DFFRHQXL inf_W_DATA_reg_50_ ( .D(N215), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[50]) );
  DFFRHQXL inf_W_DATA_reg_49_ ( .D(N214), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[49]) );
  DFFRHQXL inf_W_DATA_reg_48_ ( .D(N213), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[48]) );
  DFFRHQXL inf_W_DATA_reg_47_ ( .D(N212), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[47]) );
  DFFRHQXL inf_W_DATA_reg_46_ ( .D(N211), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[46]) );
  DFFRHQXL inf_W_DATA_reg_45_ ( .D(N210), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[45]) );
  DFFRHQXL inf_W_DATA_reg_44_ ( .D(N209), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[44]) );
  DFFRHQXL inf_W_DATA_reg_43_ ( .D(N208), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[43]) );
  DFFRHQXL inf_W_DATA_reg_42_ ( .D(N207), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[42]) );
  DFFRHQXL inf_W_DATA_reg_41_ ( .D(N206), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[41]) );
  DFFRHQXL inf_W_DATA_reg_39_ ( .D(N204), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[39]) );
  DFFRHQXL inf_W_DATA_reg_38_ ( .D(N203), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[38]) );
  DFFRHQXL inf_W_DATA_reg_37_ ( .D(N202), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[37]) );
  DFFRHQXL inf_W_DATA_reg_36_ ( .D(N201), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[36]) );
  DFFRHQXL inf_W_DATA_reg_35_ ( .D(N200), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[35]) );
  DFFRHQXL inf_W_DATA_reg_34_ ( .D(N199), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[34]) );
  DFFRHQXL inf_W_DATA_reg_33_ ( .D(N198), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[33]) );
  DFFRHQXL inf_W_DATA_reg_32_ ( .D(N197), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[32]) );
  DFFRHQXL inf_W_DATA_reg_31_ ( .D(N196), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[31]) );
  DFFRHQXL inf_W_DATA_reg_30_ ( .D(N195), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[30]) );
  DFFRHQXL inf_W_DATA_reg_29_ ( .D(N194), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[29]) );
  DFFRHQXL inf_W_DATA_reg_28_ ( .D(N193), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[28]) );
  DFFRHQXL inf_W_DATA_reg_27_ ( .D(N192), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[27]) );
  DFFRHQXL inf_W_DATA_reg_26_ ( .D(N191), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[26]) );
  DFFRHQXL inf_W_DATA_reg_24_ ( .D(N189), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[24]) );
  DFFRHQXL inf_W_DATA_reg_23_ ( .D(N188), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[23]) );
  DFFRHQXL inf_W_DATA_reg_22_ ( .D(N187), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[22]) );
  DFFRHQXL inf_W_DATA_reg_21_ ( .D(N186), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[21]) );
  DFFRHQXL inf_W_DATA_reg_20_ ( .D(N185), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[20]) );
  DFFRHQXL inf_W_DATA_reg_19_ ( .D(N184), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[19]) );
  DFFRHQXL inf_W_DATA_reg_18_ ( .D(N183), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[18]) );
  DFFRHQXL inf_W_DATA_reg_17_ ( .D(N182), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[17]) );
  DFFRHQXL inf_W_DATA_reg_16_ ( .D(N181), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[16]) );
  DFFRHQXL inf_W_DATA_reg_15_ ( .D(N180), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[15]) );
  DFFRHQXL inf_W_DATA_reg_14_ ( .D(N179), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[14]) );
  DFFRHQXL inf_W_DATA_reg_13_ ( .D(N178), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[13]) );
  DFFRHQXL inf_W_DATA_reg_12_ ( .D(N177), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[12]) );
  DFFRHQXL inf_W_DATA_reg_11_ ( .D(N176), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[11]) );
  DFFRHQXL inf_W_DATA_reg_9_ ( .D(N174), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[9]) );
  DFFRHQXL inf_W_DATA_reg_8_ ( .D(N173), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[8]) );
  DFFRHQXL inf_W_DATA_reg_7_ ( .D(N172), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[7]) );
  DFFRHQXL inf_W_DATA_reg_6_ ( .D(N171), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[6]) );
  DFFRHQXL inf_W_DATA_reg_5_ ( .D(N170), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[5]) );
  DFFRHQXL inf_W_DATA_reg_4_ ( .D(N169), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[4]) );
  DFFRHQXL inf_W_DATA_reg_3_ ( .D(N168), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[3]) );
  DFFRHQXL inf_W_DATA_reg_2_ ( .D(N167), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[2]) );
  DFFRHQXL inf_W_DATA_reg_1_ ( .D(N166), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[1]) );
  DFFRHQXL inf_W_DATA_reg_0_ ( .D(N165), .CK(clk), .RN(inf_rst_n), .Q(
        inf_W_DATA[0]) );
  DFFRHQXL inf_W_VALID_reg ( .D(n64), .CK(clk), .RN(inf_rst_n), .Q(inf_W_VALID) );
  DFFRHQXL inf_C_out_valid_reg ( .D(N58), .CK(clk), .RN(inf_rst_n), .Q(
        inf_C_out_valid) );
  DFFRHQXL inf_B_READY_reg ( .D(n19), .CK(clk), .RN(inf_rst_n), .Q(inf_B_READY) );
  DFFRHQXL inf_AR_ADDR_reg_16_ ( .D(n22), .CK(clk), .RN(inf_rst_n), .Q(
        inf_AR_ADDR[16]) );
  BUFX1 U175 ( .A(n69), .Y(n64) );
  INVXL U176 ( .A(1'b1), .Y(inf_AW_ADDR[0]) );
  INVXL U178 ( .A(1'b1), .Y(inf_AW_ADDR[1]) );
  INVXL U180 ( .A(1'b1), .Y(inf_AW_ADDR[2]) );
  INVXL U182 ( .A(1'b1), .Y(inf_AW_ADDR[11]) );
  INVXL U184 ( .A(1'b1), .Y(inf_AW_ADDR[12]) );
  INVXL U186 ( .A(1'b1), .Y(inf_AW_ADDR[13]) );
  INVXL U188 ( .A(1'b1), .Y(inf_AW_ADDR[14]) );
  INVXL U190 ( .A(1'b1), .Y(inf_AW_ADDR[15]) );
  INVXL U192 ( .A(1'b1), .Y(inf_AR_ADDR[0]) );
  INVXL U194 ( .A(1'b1), .Y(inf_AR_ADDR[1]) );
  INVXL U196 ( .A(1'b1), .Y(inf_AR_ADDR[2]) );
  INVXL U198 ( .A(1'b1), .Y(inf_AR_ADDR[11]) );
  INVXL U200 ( .A(1'b1), .Y(inf_AR_ADDR[12]) );
  INVXL U202 ( .A(1'b1), .Y(inf_AR_ADDR[13]) );
  INVXL U204 ( .A(1'b1), .Y(inf_AR_ADDR[14]) );
  INVXL U206 ( .A(1'b1), .Y(inf_AR_ADDR[15]) );
  OAI21XL U208 ( .A0(inf_AW_READY), .A1(n59), .B0(n60), .Y(n56) );
  OAI2BB1XL U209 ( .A0N(curr_state[1]), .A1N(inf_AR_READY), .B0(n78), .Y(n59)
         );
  OAI31X1 U210 ( .A0(curr_state[0]), .A1(curr_state[1]), .A2(n58), .B0(n57), 
        .Y(n66) );
  AOI32XL U211 ( .A0(inf_C_in_valid), .A1(n78), .A2(n55), .B0(inf_W_READY), 
        .B1(curr_state[2]), .Y(n58) );
  AOI22XL U212 ( .A0(curr_state[0]), .A1(n56), .B0(n71), .B1(inf_R_VALID), .Y(
        n57) );
  INVXL U213 ( .A(inf_C_r_wb), .Y(n55) );
  NAND2XL U214 ( .A(n61), .B(n60), .Y(n65) );
  AOI22XL U215 ( .A0(n72), .A1(inf_AW_READY), .B0(n79), .B1(n59), .Y(n61) );
  NOR3XL U216 ( .A(curr_state[2]), .B(curr_state[1]), .C(n79), .Y(n72) );
  OAI2BB1XL U217 ( .A0N(curr_state[1]), .A1N(n63), .B0(n62), .Y(n68) );
  NAND4XL U218 ( .A(inf_C_r_wb), .B(inf_C_in_valid), .C(n79), .D(n78), .Y(n62)
         );
  OAI31XL U219 ( .A0(inf_AW_READY), .A1(curr_state[2]), .A2(inf_AR_READY), 
        .B0(curr_state[0]), .Y(n63) );
  NAND2XL U220 ( .A(n66), .B(n65), .Y(n67) );
  NOR3BXL U221 ( .AN(n66), .B(n68), .C(n65), .Y(n21) );
  AND2XL U222 ( .A(n69), .B(inf_C_data_w[50]), .Y(N175) );
  AND2XL U223 ( .A(n69), .B(inf_C_data_w[33]), .Y(N190) );
  AND2XL U224 ( .A(n69), .B(inf_C_data_w[16]), .Y(N205) );
  AND2XL U225 ( .A(n64), .B(inf_C_data_w[15]), .Y(N220) );
  AND2XL U226 ( .A(n21), .B(inf_C_addr[6]), .Y(N157) );
  AND2XL U227 ( .A(n70), .B(inf_R_DATA[59]), .Y(N118) );
  AND2XL U228 ( .A(n70), .B(inf_R_DATA[44]), .Y(N103) );
  AND2XL U229 ( .A(n70), .B(inf_R_DATA[29]), .Y(N88) );
  AND2XL U230 ( .A(n70), .B(inf_R_DATA[14]), .Y(N73) );
  NOR3XL U231 ( .A(n80), .B(n66), .C(n65), .Y(n22) );
  OAI2BB2XL U232 ( .B0(inf_B_VALID), .B1(n73), .A0N(n72), .A1N(n64), .Y(n19)
         );
  AOI2BB1XL U233 ( .A0N(inf_B_VALID), .A1N(n68), .B0(n67), .Y(N58) );
  AND2XL U234 ( .A(n69), .B(inf_C_data_w[56]), .Y(N165) );
  AND2XL U235 ( .A(n69), .B(inf_C_data_w[57]), .Y(N166) );
  AND2XL U236 ( .A(n69), .B(inf_C_data_w[58]), .Y(N167) );
  AND2XL U237 ( .A(n69), .B(inf_C_data_w[59]), .Y(N168) );
  AND2XL U238 ( .A(n69), .B(inf_C_data_w[60]), .Y(N169) );
  AND2XL U239 ( .A(n69), .B(inf_C_data_w[61]), .Y(N170) );
  AND2XL U240 ( .A(n69), .B(inf_C_data_w[62]), .Y(N171) );
  AND2XL U241 ( .A(n69), .B(inf_C_data_w[63]), .Y(N172) );
  AND2XL U242 ( .A(n69), .B(inf_C_data_w[48]), .Y(N173) );
  AND2XL U243 ( .A(n69), .B(inf_C_data_w[49]), .Y(N174) );
  AND2XL U244 ( .A(n69), .B(inf_C_data_w[51]), .Y(N176) );
  AND2XL U245 ( .A(n69), .B(inf_C_data_w[52]), .Y(N177) );
  AND2XL U246 ( .A(n69), .B(inf_C_data_w[53]), .Y(N178) );
  AND2XL U247 ( .A(n69), .B(inf_C_data_w[54]), .Y(N179) );
  AND2XL U248 ( .A(n69), .B(inf_C_data_w[55]), .Y(N180) );
  AND2XL U249 ( .A(n69), .B(inf_C_data_w[40]), .Y(N181) );
  AND2XL U250 ( .A(n69), .B(inf_C_data_w[41]), .Y(N182) );
  AND2XL U251 ( .A(n69), .B(inf_C_data_w[42]), .Y(N183) );
  AND2XL U252 ( .A(n69), .B(inf_C_data_w[43]), .Y(N184) );
  AND2XL U253 ( .A(n69), .B(inf_C_data_w[44]), .Y(N185) );
  AND2XL U254 ( .A(n69), .B(inf_C_data_w[45]), .Y(N186) );
  AND2XL U255 ( .A(n69), .B(inf_C_data_w[46]), .Y(N187) );
  AND2XL U256 ( .A(n69), .B(inf_C_data_w[47]), .Y(N188) );
  AND2XL U257 ( .A(n69), .B(inf_C_data_w[32]), .Y(N189) );
  AND2XL U258 ( .A(n69), .B(inf_C_data_w[34]), .Y(N191) );
  AND2XL U259 ( .A(n69), .B(inf_C_data_w[35]), .Y(N192) );
  AND2XL U260 ( .A(n69), .B(inf_C_data_w[36]), .Y(N193) );
  AND2XL U261 ( .A(n69), .B(inf_C_data_w[37]), .Y(N194) );
  AND2XL U262 ( .A(n69), .B(inf_C_data_w[38]), .Y(N195) );
  AND2XL U263 ( .A(n69), .B(inf_C_data_w[39]), .Y(N196) );
  AND2XL U264 ( .A(n69), .B(inf_C_data_w[24]), .Y(N197) );
  AND2XL U265 ( .A(n69), .B(inf_C_data_w[25]), .Y(N198) );
  AND2XL U266 ( .A(n69), .B(inf_C_data_w[26]), .Y(N199) );
  AND2XL U267 ( .A(n69), .B(inf_C_data_w[27]), .Y(N200) );
  AND2XL U268 ( .A(n69), .B(inf_C_data_w[28]), .Y(N201) );
  AND2XL U269 ( .A(n69), .B(inf_C_data_w[29]), .Y(N202) );
  AND2XL U270 ( .A(n69), .B(inf_C_data_w[30]), .Y(N203) );
  AND2XL U271 ( .A(n69), .B(inf_C_data_w[31]), .Y(N204) );
  AND2XL U272 ( .A(n64), .B(inf_C_data_w[17]), .Y(N206) );
  AND2XL U273 ( .A(n64), .B(inf_C_data_w[18]), .Y(N207) );
  AND2XL U274 ( .A(n64), .B(inf_C_data_w[19]), .Y(N208) );
  AND2XL U275 ( .A(n64), .B(inf_C_data_w[20]), .Y(N209) );
  AND2XL U276 ( .A(n64), .B(inf_C_data_w[21]), .Y(N210) );
  AND2XL U277 ( .A(n64), .B(inf_C_data_w[22]), .Y(N211) );
  AND2XL U278 ( .A(n64), .B(inf_C_data_w[23]), .Y(N212) );
  AND2XL U279 ( .A(n64), .B(inf_C_data_w[8]), .Y(N213) );
  AND2XL U280 ( .A(n64), .B(inf_C_data_w[9]), .Y(N214) );
  AND2XL U281 ( .A(n64), .B(inf_C_data_w[10]), .Y(N215) );
  AND2XL U282 ( .A(n64), .B(inf_C_data_w[11]), .Y(N216) );
  AND2XL U283 ( .A(n64), .B(inf_C_data_w[12]), .Y(N217) );
  AND2XL U284 ( .A(n64), .B(inf_C_data_w[13]), .Y(N218) );
  AND2XL U285 ( .A(n64), .B(inf_C_data_w[14]), .Y(N219) );
  AND2XL U286 ( .A(n64), .B(inf_C_data_w[0]), .Y(N221) );
  AND2XL U287 ( .A(n64), .B(inf_C_data_w[1]), .Y(N222) );
  AND2XL U288 ( .A(n64), .B(inf_C_data_w[2]), .Y(N223) );
  AND2XL U289 ( .A(n64), .B(inf_C_data_w[3]), .Y(N224) );
  AND2XL U290 ( .A(n64), .B(inf_C_data_w[4]), .Y(N225) );
  AND2XL U291 ( .A(n64), .B(inf_C_data_w[5]), .Y(N226) );
  AND2XL U292 ( .A(n64), .B(inf_C_data_w[6]), .Y(N227) );
  AND2XL U293 ( .A(n64), .B(inf_C_data_w[7]), .Y(N228) );
  AND2XL U294 ( .A(inf_C_addr[0]), .B(n21), .Y(N151) );
  AND2XL U295 ( .A(n21), .B(inf_C_addr[1]), .Y(N152) );
  AND2XL U296 ( .A(n21), .B(inf_C_addr[2]), .Y(N153) );
  AND2XL U297 ( .A(n21), .B(inf_C_addr[3]), .Y(N154) );
  AND2XL U298 ( .A(n21), .B(inf_C_addr[4]), .Y(N155) );
  AND2XL U299 ( .A(n21), .B(inf_C_addr[5]), .Y(N156) );
  AND2XL U300 ( .A(n21), .B(inf_C_addr[7]), .Y(N158) );
  NOR2BXL U301 ( .AN(n71), .B(n70), .Y(N141) );
  AND2XL U302 ( .A(inf_C_addr[0]), .B(n22), .Y(N126) );
  AND2XL U303 ( .A(inf_C_addr[1]), .B(n22), .Y(N127) );
  AND2XL U304 ( .A(inf_C_addr[2]), .B(n22), .Y(N128) );
  AND2XL U305 ( .A(inf_C_addr[3]), .B(n22), .Y(N129) );
  AND2XL U306 ( .A(inf_C_addr[4]), .B(n22), .Y(N130) );
  AND2XL U307 ( .A(inf_C_addr[5]), .B(n22), .Y(N131) );
  AND2XL U308 ( .A(inf_C_addr[6]), .B(n22), .Y(N132) );
  AND2XL U309 ( .A(inf_C_addr[7]), .B(n22), .Y(N133) );
  AND2XL U310 ( .A(n70), .B(inf_R_DATA[63]), .Y(N122) );
  AND2XL U311 ( .A(n70), .B(inf_R_DATA[62]), .Y(N121) );
  AND2XL U312 ( .A(n70), .B(inf_R_DATA[61]), .Y(N120) );
  AND2XL U313 ( .A(n70), .B(inf_R_DATA[60]), .Y(N119) );
  AND2XL U314 ( .A(n70), .B(inf_R_DATA[58]), .Y(N117) );
  AND2XL U315 ( .A(n70), .B(inf_R_DATA[57]), .Y(N116) );
  AND2XL U316 ( .A(n70), .B(inf_R_DATA[56]), .Y(N115) );
  AND2XL U317 ( .A(n70), .B(inf_R_DATA[55]), .Y(N114) );
  AND2XL U318 ( .A(n70), .B(inf_R_DATA[54]), .Y(N113) );
  AND2XL U319 ( .A(n70), .B(inf_R_DATA[53]), .Y(N112) );
  AND2XL U320 ( .A(n70), .B(inf_R_DATA[52]), .Y(N111) );
  AND2XL U321 ( .A(n70), .B(inf_R_DATA[51]), .Y(N110) );
  AND2XL U322 ( .A(n70), .B(inf_R_DATA[50]), .Y(N109) );
  AND2XL U323 ( .A(n70), .B(inf_R_DATA[49]), .Y(N108) );
  AND2XL U324 ( .A(n70), .B(inf_R_DATA[48]), .Y(N107) );
  AND2XL U325 ( .A(n70), .B(inf_R_DATA[47]), .Y(N106) );
  AND2XL U326 ( .A(n70), .B(inf_R_DATA[46]), .Y(N105) );
  AND2XL U327 ( .A(n70), .B(inf_R_DATA[45]), .Y(N104) );
  AND2XL U328 ( .A(n70), .B(inf_R_DATA[43]), .Y(N102) );
  AND2XL U329 ( .A(n70), .B(inf_R_DATA[42]), .Y(N101) );
  AND2XL U330 ( .A(n70), .B(inf_R_DATA[41]), .Y(N100) );
  AND2XL U331 ( .A(n70), .B(inf_R_DATA[40]), .Y(N99) );
  AND2XL U332 ( .A(n70), .B(inf_R_DATA[39]), .Y(N98) );
  AND2XL U333 ( .A(n70), .B(inf_R_DATA[38]), .Y(N97) );
  AND2XL U334 ( .A(n70), .B(inf_R_DATA[37]), .Y(N96) );
  AND2XL U335 ( .A(n70), .B(inf_R_DATA[36]), .Y(N95) );
  AND2XL U336 ( .A(n70), .B(inf_R_DATA[35]), .Y(N94) );
  AND2XL U337 ( .A(n70), .B(inf_R_DATA[34]), .Y(N93) );
  AND2XL U338 ( .A(n70), .B(inf_R_DATA[33]), .Y(N92) );
  AND2XL U339 ( .A(n70), .B(inf_R_DATA[32]), .Y(N91) );
  AND2XL U340 ( .A(n70), .B(inf_R_DATA[31]), .Y(N90) );
  AND2XL U341 ( .A(n70), .B(inf_R_DATA[30]), .Y(N89) );
  AND2XL U342 ( .A(n70), .B(inf_R_DATA[28]), .Y(N87) );
  AND2XL U343 ( .A(n70), .B(inf_R_DATA[27]), .Y(N86) );
  AND2XL U344 ( .A(n70), .B(inf_R_DATA[26]), .Y(N85) );
  AND2XL U345 ( .A(n70), .B(inf_R_DATA[25]), .Y(N84) );
  AND2XL U346 ( .A(n70), .B(inf_R_DATA[24]), .Y(N83) );
  AND2XL U347 ( .A(n70), .B(inf_R_DATA[23]), .Y(N82) );
  AND2XL U348 ( .A(n70), .B(inf_R_DATA[22]), .Y(N81) );
  AND2XL U349 ( .A(n70), .B(inf_R_DATA[21]), .Y(N80) );
  AND2XL U350 ( .A(n70), .B(inf_R_DATA[20]), .Y(N79) );
  AND2XL U351 ( .A(n70), .B(inf_R_DATA[19]), .Y(N78) );
  AND2XL U352 ( .A(n70), .B(inf_R_DATA[18]), .Y(N77) );
  AND2XL U353 ( .A(n70), .B(inf_R_DATA[17]), .Y(N76) );
  AND2XL U354 ( .A(n70), .B(inf_R_DATA[16]), .Y(N75) );
  AND2XL U355 ( .A(n70), .B(inf_R_DATA[15]), .Y(N74) );
  AND2XL U356 ( .A(n70), .B(inf_R_DATA[13]), .Y(N72) );
  AND2XL U357 ( .A(n70), .B(inf_R_DATA[12]), .Y(N71) );
  AND2XL U358 ( .A(n70), .B(inf_R_DATA[11]), .Y(N70) );
  AND2XL U359 ( .A(n70), .B(inf_R_DATA[10]), .Y(N69) );
  AND2XL U360 ( .A(n70), .B(inf_R_DATA[9]), .Y(N68) );
  AND2XL U361 ( .A(n70), .B(inf_R_DATA[8]), .Y(N67) );
  AND2XL U362 ( .A(n70), .B(inf_R_DATA[7]), .Y(N66) );
  AND2XL U363 ( .A(n70), .B(inf_R_DATA[6]), .Y(N65) );
  AND2XL U364 ( .A(n70), .B(inf_R_DATA[5]), .Y(N64) );
  AND2XL U365 ( .A(n70), .B(inf_R_DATA[4]), .Y(N63) );
  AND2XL U366 ( .A(n70), .B(inf_R_DATA[3]), .Y(N62) );
  AND2XL U367 ( .A(n70), .B(inf_R_DATA[2]), .Y(N61) );
  AND2XL U368 ( .A(n70), .B(inf_R_DATA[1]), .Y(N60) );
  AND2XL U369 ( .A(n70), .B(inf_R_DATA[0]), .Y(N59) );
  NOR3BX1 U370 ( .AN(n65), .B(n66), .C(n68), .Y(n69) );
  AND3XL U371 ( .A(curr_state[1]), .B(n79), .C(curr_state[2]), .Y(n71) );
  NOR2X1 U372 ( .A(n80), .B(n67), .Y(n70) );
  INVXL U373 ( .A(n68), .Y(n80) );
  BUFXL U374 ( .A(inf_AW_ADDR[16]), .Y(inf_AW_VALID) );
  OR3XL U375 ( .A(inf_C_out_valid), .B(curr_state[1]), .C(n78), .Y(n60) );
  INVXL U376 ( .A(n66), .Y(n74) );
  INVXL U377 ( .A(n65), .Y(n75) );
  BUFXL U378 ( .A(inf_AR_ADDR[16]), .Y(inf_AR_VALID) );
  INVXL U379 ( .A(inf_B_READY), .Y(n73) );
endmodule

