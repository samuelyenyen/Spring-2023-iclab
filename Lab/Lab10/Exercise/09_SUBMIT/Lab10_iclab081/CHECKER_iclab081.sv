//############################################################################
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//   (C) Copyright Laboratory System Integration and Silicon Implementation
//   All Right Reserved
//
//   File Name   : CHECKER.sv
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//############################################################################
//`include "Usertype_PKG.sv"

module Checker(input clk, INF.CHECKER inf);
import usertype::*;

//covergroup Spec1 @();
//	
//       finish your covergroup here
//	
//	
//endgroup

//declare other cover group

//declare the cover group 
// Spec1 cov_inst_1 = new();
covergroup Spec1 @(posedge clk);
	coverpoint inf.D.d_money iff(inf.amnt_valid){
		option.at_least = 10 ;
		bins b1 = {[    0:12000]} ;
		bins b2 = {[12001:24000]} ;
		bins b3 = {[24001:36000]} ;
		bins b4 = {[36001:48000]} ;
		bins b5 = {[48001:60000]} ;
	}
endgroup : Spec1

covergroup Spec2 @(posedge clk);
   	coverpoint inf.D.d_id[0] iff(inf.id_valid){
   		option.at_least = 2 ;
   		option.auto_bin_max = 256 ;
   	}
endgroup

covergroup Spec3 @(posedge clk);
   	coverpoint inf.D.d_act[0] iff(inf.act_valid){
   		option.at_least = 10 ;
   		bins b[] = (Buy, Check, Deposit, Return => Buy, Check, Deposit, Return) ;
   	}
endgroup

covergroup Spec4 @(posedge clk );
	coverpoint inf.D.d_item[0] iff(inf.item_valid){
		option.at_least = 20 ;
		bins Large = {Large } ;
		bins Medium= {Medium} ;
		bins Small = {Small } ;
	}
endgroup

covergroup Spec5 @(negedge clk);
	coverpoint inf.err_msg iff(inf.out_valid){
		option.at_least = 20 ;
		bins INV_Not_Enough = {INV_Not_Enough} ;
		bins Out_of_money   = {Out_of_money  } ;
		bins INV_Full	      = {INV_Full	     } ;
		bins Wallet_is_Full = {Wallet_is_Full} ;
		bins Wrong_ID       = {Wrong_ID      } ;
		bins Wrong_Num	  = {Wrong_Num	 } ;
		bins Wrong_Item	  = {Wrong_Item	 } ;
		bins Wrong_act	  = {Wrong_act	 } ;
	}
endgroup

covergroup Spec6 @(negedge clk);
	coverpoint inf.complete iff(inf.out_valid){
		option.at_least = 200 ;
		bins c_0 = {1'b0};
		bins c_1 = {1'b1};
	}
endgroup

Spec1 cov_1 = new();
Spec2 cov_2 = new();
Spec3 cov_3 = new();
Spec4 cov_4 = new();
Spec5 cov_5 = new();
Spec6 cov_6 = new();

//************************************ below assertion is to check your pattern ***************************************** 
//                                          Please finish and hand in it
// This is an example assertion given by TA, please write other assertions at the below
// assert_interval : assert property ( @(posedge clk)  inf.out_valid |=> inf.id_valid == 0)
// else
// begin
// 	$display("Assertion X is violated");
// 	$fatal; 
// end

//write other assertions

Action temp_act;
logic  [3:0] check_count;
logic  [1:0] check_state;
always_ff @(posedge clk or negedge inf.rst_n) temp_act <= (!inf.rst_n)? No_action: (inf.act_valid)? inf.D.d_act[0]: (inf.out_valid)? No_action: temp_act;
always_ff @(posedge clk or negedge inf.rst_n) check_count <= (!inf.rst_n)? 0: (check_state==1)? ((check_count==7)? 0: check_count+1): 0;
always_ff @(posedge clk or negedge inf.rst_n) check_state <= (!inf.rst_n)? 0: (inf.act_valid&inf.D[3:0]==Check)? 1: (inf.id_valid&check_state==1)? 2: (check_count==7)? 3:(inf.out_valid)? 0: check_state;


always @ (negedge inf.rst_n) begin
	#1
	assert_1 : assert (inf.out_valid === 0 & inf.out_info===32'd0 & inf.err_msg===0 & inf.complete===0 & inf.C_addr===0 & inf.C_data_w===64'd0 & inf.C_in_valid===0 & inf.C_r_wb===0 
	& inf.C_out_valid===0 & inf.C_data_r===64'd0 & inf.AR_VALID===0 & inf.AR_ADDR===0 & inf.R_READY===0 & inf.AW_VALID===0 & inf.AW_ADDR===0 & inf.W_VALID===0 & inf.W_DATA===64'd0 & inf.B_READY===0)
	else begin
		$display("Assertion 1 is violated");
		$fatal; 
	end
end

assert_2 : assert property ( @(posedge clk) (inf.complete===1 & inf.out_valid===1) |->  (inf.err_msg===No_Err))
else
begin
	$display("Assertion 2 is violated");
	$fatal; 
end

assert_3: assert property (@(posedge clk) (inf.complete===0 && inf.out_valid===1) |-> (inf.out_info===64'd0))
else
begin
	$display("Assertion 3 is violated");
 	$fatal; 
end
logic id_valid_r,act_valid_r,item_valid_r,num_valid_r,amnt_valid_r;
always_ff @(negedge clk) id_valid_r   <= inf.id_valid;
always_ff @(negedge clk) act_valid_r  <= inf.act_valid;
always_ff @(negedge clk) item_valid_r <= inf.item_valid;
always_ff @(negedge clk) num_valid_r  <= inf.num_valid;
always_ff @(negedge clk) amnt_valid_r <= inf.amnt_valid;
assert_4_0: assert property (@(posedge clk) (id_valid_r===1) |-> (inf.id_valid===0))
else
begin
	$display("Assertion 4 is violated");
 	$fatal; 
end
assert_4_1: assert property (@(posedge clk) (act_valid_r===1) |-> (inf.act_valid===0))
else
begin
	$display("Assertion 4 is violated");
 	$fatal; 
end
assert_4_2: assert property (@(posedge clk) (item_valid_r===1) |-> (inf.item_valid===0))
else
begin
	$display("Assertion 4 is violated");
 	$fatal; 
end
assert_4_3: assert property (@(posedge clk) (num_valid_r===1) |-> (inf.num_valid===0))
else
begin
	$display("Assertion 4 is violated");
 	$fatal; 
end
assert_4_4: assert property (@(posedge clk) (amnt_valid_r===1) |-> (inf.amnt_valid===0))
else
begin
	$display("Assertion 4 is violated");
 	$fatal; 
end

assert_5 :assert property ( @(posedge clk)   $onehot({ inf.id_valid, inf.act_valid, inf.item_valid, inf.amnt_valid, inf.num_valid , !( inf.id_valid | inf.act_valid | inf.item_valid | inf.amnt_valid | inf.num_valid) }) )  
else
begin
 	$display("Assertion 5 is violated");
 	$fatal; 
end

assert_6_1: assert property (@(posedge clk) (temp_act===No_action && inf.id_valid===1) |-> ##[2:6](inf.act_valid===1))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_2: assert property (@(posedge clk) (temp_act===No_action&& inf.id_valid===1) |-> ##1(inf.act_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_3: assert property (@(posedge clk) (inf.D[3:0]===Buy && inf.act_valid===1) |-> ##[2:6](inf.item_valid===1))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_4: assert property (@(posedge clk) (inf.D[3:0]===Buy && inf.act_valid===1) |-> ##1(inf.item_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_5: assert property (@(posedge clk) (temp_act===Buy && inf.item_valid===1) |-> ##[2:6](inf.num_valid===1))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_6: assert property (@(posedge clk) (temp_act===Buy && inf.item_valid===1) |-> ##1(inf.num_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_7: assert property (@(posedge clk) (temp_act===Buy && inf.num_valid===1) |-> ##[2:6](inf.id_valid===1))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_8: assert property (@(posedge clk) (temp_act===Buy && inf.num_valid===1) |-> ##1(inf.id_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_9: assert property (@(posedge clk) (inf.D[3:0]===Deposit && inf.act_valid===1) |-> ##[2:6](inf.amnt_valid===1))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_10: assert property (@(posedge clk) (inf.D[3:0]===Deposit && inf.act_valid===1) |-> ##1(inf.amnt_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_11: assert property (@(posedge clk) (inf.D[3:0]===Check && inf.act_valid===1) |-> ##1(inf.id_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_12: assert property (@(posedge clk) (inf.D[3:0]===Return && inf.act_valid===1) |-> ##[2:6](inf.item_valid===1))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_13: assert property (@(posedge clk) (inf.D[3:0]===Return && inf.act_valid===1) |-> ##1(inf.item_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_14: assert property (@(posedge clk) (temp_act===Return && inf.item_valid===1) |-> ##[2:6](inf.num_valid===1))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_15: assert property (@(posedge clk) (temp_act===Return && inf.item_valid===1) |-> ##1(inf.num_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_16: assert property (@(posedge clk) (temp_act===Return && inf.num_valid===1) |-> ##[2:6](inf.id_valid===1))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_17: assert property (@(posedge clk) (temp_act===Return && inf.num_valid===1) |-> ##1(inf.id_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_18: assert property (@(posedge clk) (inf.D[3:0]===Check && inf.act_valid===1) |-> ##7(inf.id_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_19: assert property (@(posedge clk) (inf.D[3:0]===Check && inf.act_valid===1) |-> ##8(inf.id_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_6_20: assert property (@(posedge clk) (inf.D[3:0]===Check && inf.act_valid===1) |-> ##9(inf.id_valid===0))
else
begin
 	$display("Assertion 6 is violated");
 	$fatal; 
end

assert_7 : assert property ( @(posedge clk)  (inf.out_valid===1) |=> (inf.out_valid===0) )
else
begin
	$display("Assertion 7 is violated");
	$fatal; 
end

assert_8 :assert property ( @(posedge clk) (inf.out_valid==1)  |-> ##[2:10] ( inf.id_valid===1 | inf.act_valid===1) )  
else begin
 	$display("Assertion 8 is violated");
 	$fatal; 
end

assert_9_1 : assert property ( @(posedge clk) ( (temp_act==Buy|temp_act==Return) & (inf.id_valid===1) ) |-> ( ##[1:9999] inf.out_valid===1 ) )
else
begin
	$display("Assertion 9 is violated");
	$fatal; 
end
assert_9_2 : assert property ( @(posedge clk) ( temp_act==Deposit & inf.amnt_valid===1) |-> ( ##[1:9999] inf.out_valid===1 ) )
else
begin
	$display("Assertion 9 is violated");
	$fatal; 
end

assert_9_3 : assert property ( @(posedge clk) ( temp_act===Check & inf.id_valid===1) |-> ( ##[1:9999] inf.out_valid===1 ) )
else
begin
	$display("Assertion 9 is violated");
	$fatal; 
end
assert_9_4 : assert property ( @(posedge clk) ( temp_act===Check & check_count==7) |-> ( ##[1:9992] inf.out_valid===1 ) )
else
begin
	$display("Assertion 9 is violated");
	$fatal; 
end
endmodule