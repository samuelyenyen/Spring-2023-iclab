// synopsys translate_off
`ifdef RTL
 `include "GATED_OR.v"
`else
 `include "Netlist/GATED_OR_SYN.v"
`endif
// synopsys translate_on

module SNN(
	// Input signals
	clk,
	rst_n,
	in_valid,
	img,
	ker,
	weight,
	cg_en,
	// Output signals
	out_valid,
	out_data
);

input clk;
input rst_n;
input in_valid;
input [7:0] img;
input [7:0] ker;
input [7:0] weight;
input cg_en;

output reg out_valid;
output reg [9:0] out_data;

//==============================================//
//       parameter & integer declaration        //
//==============================================//
parameter IDLE = 3'd0, STORE = 3'd1, MAX_QUN = 3'd3, MAX_QUN_2 = 3'd4, FL = 3'd6, L1 = 3'd7, DEAD = 3'd2;
integer i,j;

//==============================================//
//           reg & wire declaration             //
//==============================================//
reg  [5:0]  in_counter;
reg         img_flag;
reg  [7:0]  weight_array     [0:3];
reg  [7:0]  ker_array        [0:8];
reg  [19:0] featuremap_array1 [0:15];
reg  [19:0] featuremap_array2 [0:15];
reg  [19:0] featuremap_array3 [0:15];
reg  [7:0]  img_temp;
reg  [2:0]  row,col;
reg  [4:0]  addr_row1,addr_row2,addr_row3;
reg  [2:0]	next_state,curr_state;

reg  [7:0]  mult1_in1,mult1_in2,mult2_in1,mult2_in2,mult3_in1,mult3_in2,mult4_in1,mult4_in2,mult5_in1,mult5_in2,mult6_in1,mult6_in2,mult7_in1,mult7_in2,mult8_in1,mult8_in2,mult9_in1,mult9_in2;
wire [15:0] mult1_out,mult2_out,mult3_out,mult4_out,mult5_out,mult6_out,mult7_out,mult8_out,mult9_out;

reg  [7:0]  featuremap_2x2_1 [0:3];
reg  [7:0]  featuremap_2x2_2 [0:3];
reg  [19:0] cmplv1_1,cmplv1_2,cmplv1_3,cmplv1_4;
wire [19:0] cmplv2_1,cmplv2_2;
wire [19:0] cmp_rst;
reg  [3:0]  qun_counter;
wire [7:0]  div_out;
reg  [7:0]  div_out1,div_out2,div_out3,div_out4;
reg         in_valid_r;
reg  signed [8:0] m1,m2,m3,m4;
wire [7:0]  abs1,abs2,abs3,abs4;
wire [9:0]  add_out;
reg         col1,col2,col3,row1,row2,row3;
wire        clk1,clk2,clk3,clk4,clk5,clk6,clk7,clk8;
wire        clk1_sleep,clk2_sleep,clk3_sleep,clk4_sleep,clk5_sleep,clk6_sleep,clk7_sleep,clk8_sleep;
reg  [9:0]  ttout_data;
//==============================================//
//                  design                      //
//==============================================//
always @(posedge clk or negedge rst_n) curr_state <= (!rst_n)? IDLE: next_state;
always @(*) begin
	case (curr_state)
		IDLE        : next_state = (in_valid) ?       STORE     : IDLE ;
		STORE       : next_state = (!in_valid)?       DEAD      : (img_flag)?  	  MAX_QUN   : STORE;
		DEAD		: next_state = DEAD;
		MAX_QUN     : next_state = (in_counter==22)?  MAX_QUN_2 : MAX_QUN;
		MAX_QUN_2   : next_state = (qun_counter==14)? FL        : MAX_QUN_2;
		FL 			: next_state = L1;
		L1			: next_state = IDLE;
		default     : next_state = IDLE;
	endcase 
end
/////////////////////////////////////////////////////////////////////
assign clk1_sleep = (cg_en)? ((next_state==IDLE | next_state==STORE|next_state==DEAD)? 0: 1) : 0;
assign clk2_sleep = (cg_en)? ((next_state==IDLE|next_state==MAX_QUN|next_state==MAX_QUN_2|(curr_state==STORE & next_state==MAX_QUN)|next_state==DEAD)? 0: 1) : 0;
assign clk3_sleep = (cg_en)? ((curr_state==MAX_QUN|next_state==FL)? 0: 1) : 0;
assign clk4_sleep = (cg_en)? ((curr_state==MAX_QUN_2|curr_state==FL)? 0: 1) : 0;
// assign clk5_sleep = (cg_en)? ((next_state==IDLE)? 0: 1) : 0;
assign clk6_sleep = (cg_en)? (((next_state==STORE&in_counter<=8)|next_state==IDLE|next_state==DEAD)? 0: 1) : 0;
assign clk7_sleep = (cg_en)? (((next_state==STORE&in_counter<=3)|next_state==IDLE|next_state==DEAD)? 0: 1) : 0;
assign clk8_sleep = (cg_en)? ((curr_state==STORE & (in_counter==1|in_counter==36))? 0: 1) : 0;

GATED_OR GATED_clk1 (.CLOCK(clk), .SLEEP_CTRL(clk1_sleep), .RST_N(rst_n), .CLOCK_GATED(clk1));
GATED_OR GATED_clk2 (.CLOCK(clk), .SLEEP_CTRL(clk2_sleep), .RST_N(rst_n), .CLOCK_GATED(clk2));
GATED_OR GATED_clk3 (.CLOCK(clk), .SLEEP_CTRL(clk3_sleep), .RST_N(rst_n), .CLOCK_GATED(clk3));
GATED_OR GATED_clk4 (.CLOCK(clk), .SLEEP_CTRL(clk4_sleep), .RST_N(rst_n), .CLOCK_GATED(clk4));
// GATED_OR GATED_clk5 (.CLOCK(clk), .SLEEP_CTRL(clk5_sleep), .RST_N(rst_n), .CLOCK_GATED(clk5));
GATED_OR GATED_clk6 (.CLOCK(clk), .SLEEP_CTRL(clk6_sleep), .RST_N(rst_n), .CLOCK_GATED(clk6));
GATED_OR GATED_clk7 (.CLOCK(clk), .SLEEP_CTRL(clk7_sleep), .RST_N(rst_n), .CLOCK_GATED(clk7));
GATED_OR GATED_clk8 (.CLOCK(clk), .SLEEP_CTRL(clk8_sleep), .RST_N(rst_n), .CLOCK_GATED(clk8));
/////////////////////////////////////////////////////////////////////

always @(posedge clk) in_valid_r <= in_valid;
always @(posedge clk) img_flag   <= (next_state==IDLE)? 0: (in_counter==36)? 1: 0;
always @(posedge clk) qun_counter <= (curr_state==MAX_QUN_2)? qun_counter+1: 0;
always @(posedge clk) in_counter <= (in_valid)? ((in_counter==36)? 1:in_counter+1): 0;
always @(posedge clk) img_temp <= (in_valid)? img: 0;

always @(posedge clk6) begin
	if (in_counter<=8 & next_state==STORE)
		ker_array[in_counter[3:0]] <= ker;
end
always @(posedge clk7) begin
	if (in_counter<=3 & next_state==STORE)
		weight_array[in_counter[1:0]] <= weight;
end
////////////////////////////////////////////////////////////////////
assign mult1_out = mult1_in1*mult1_in2;
assign mult2_out = mult2_in1*mult2_in2;
assign mult3_out = mult3_in1*mult3_in2;
assign mult4_out = mult4_in1*mult4_in2;
assign mult5_out = mult5_in1*mult5_in2;
assign mult6_out = mult6_in1*mult6_in2;
assign mult7_out = mult7_in1*mult7_in2;
assign mult8_out = mult8_in1*mult8_in2;
assign mult9_out = mult9_in1*mult9_in2;
always @(*) begin
	if (in_valid_r) begin
		if (col1&row1) begin
			mult1_in1 = img_temp;
			mult1_in2 = ker_array[0];
		end
		else begin		
			mult1_in1 = 0;
			mult1_in2 = 0;
		end
		if (col2&row1) begin
			mult2_in1 = img_temp;
			mult2_in2 = ker_array[1];
		end
		else begin
			mult2_in1 = 0;
			mult2_in2 = 0;
		end
		if (col3&row1) begin
			mult3_in1 = img_temp;
			mult3_in2 = ker_array[2];
		end
		else begin
			mult3_in1 = 0;
			mult3_in2 = 0;
		end
		if (col1&row2) begin
			mult4_in1 = img_temp;
			mult4_in2 = ker_array[3];
		end
		else begin
			mult4_in1 = 0;
			mult4_in2 = 0;
		end
		if (col2&row2) begin
			mult5_in1 = img_temp;
			mult5_in2 = ker_array[4];
		end
		else begin
			mult5_in1 = 0;
			mult5_in2 = 0;
		end
		if (col3&row2) begin
			mult6_in1 = img_temp;
			mult6_in2 = ker_array[5];
		end
		else begin
			mult6_in1 = 0;
			mult6_in2 = 0;
		end
		if (col1&row3) begin
			mult7_in1 = img_temp;
			mult7_in2 = ker_array[6];
		end
		else begin
			mult7_in1 = 0;
			mult7_in2 = 0;
		end
		if (col2&row3) begin
			mult8_in1 = img_temp;
			mult8_in2 = ker_array[7];
		end
		else begin
			mult8_in1 = 0;
			mult8_in2 = 0;
		end
		if (col3&row3) begin
			mult9_in1 = img_temp;
			mult9_in2 = ker_array[8];
		end
		else begin
			mult9_in1 = 0;
			mult9_in2 = 0;
		end
	end
	else if (curr_state==MAX_QUN_2&qun_counter==14) begin
		mult1_in1 = featuremap_2x2_1[0];
		mult1_in2 = weight_array[0];
		mult2_in1 = featuremap_2x2_1[1];
		mult2_in2 = weight_array[2];
		
		mult3_in1 = featuremap_2x2_1[0];
		mult3_in2 = weight_array[1];
		mult4_in1 = featuremap_2x2_1[1];
		mult4_in2 = weight_array[3];
		
		mult5_in1 = featuremap_2x2_1[2];
		mult5_in2 = weight_array[0];
		mult6_in1 = featuremap_2x2_1[3];
		mult6_in2 = weight_array[2];
		
		mult7_in1 = featuremap_2x2_1[2];
		mult7_in2 = weight_array[1];
		mult8_in1 = featuremap_2x2_1[3];
		mult8_in2 = weight_array[3];
		mult9_in1 = 0;
		mult9_in2 = 0;
	end
	else if (curr_state==FL) begin
		mult1_in1 = featuremap_2x2_2[0];
		mult1_in2 = weight_array[0];
		mult2_in1 = featuremap_2x2_2[1];
		mult2_in2 = weight_array[2];
		
		mult3_in1 = featuremap_2x2_2[0];
		mult3_in2 = weight_array[1];
		mult4_in1 = featuremap_2x2_2[1];
		mult4_in2 = weight_array[3];
		
		mult5_in1 = featuremap_2x2_2[2];
		mult5_in2 = weight_array[0];
		mult6_in1 = featuremap_2x2_2[3];
		mult6_in2 = weight_array[2];
		
		mult7_in1 = featuremap_2x2_2[2];
		mult7_in2 = weight_array[1];
		mult8_in1 = featuremap_2x2_2[3];
		mult8_in2 = weight_array[3];
		mult9_in1 = 0;
		mult9_in2 = 0;
	end
	else begin
		mult1_in1 = 0;
		mult1_in2 = 0;
		mult2_in1 = 0;
		mult2_in2 = 0;	
		mult3_in1 = 0;
		mult3_in2 = 0;
		mult4_in1 = 0;
		mult4_in2 = 0;		
		mult5_in1 = 0;
		mult5_in2 = 0;
		mult6_in1 = 0;
		mult6_in2 = 0;		
		mult7_in1 = 0;
		mult7_in2 = 0;
		mult8_in1 = 0;
		mult8_in2 = 0;
		mult9_in1 = 0;
		mult9_in2 = 0;
	end
end
////////////////////////////////////////////////////////////////////
always @(*) begin
	if (in_valid_r) begin
		row = (in_counter-1)/6;
		col = (in_counter-1)%6;
		addr_row1 = row*4+col;
		addr_row2 = (row-1)*4+col;
		addr_row3 = (row-2)*4+col;
		col1 = col<=3;
		col2 = col>=1&col<=4;
		col3 = col>=2;
		row1 = row<=3;
		row2 = row<=4&row>=1;
		row3 = row>=2;
	end
	else begin
		row = 0;
		col = 0;
		addr_row1 = 0;
		addr_row2 = 0;
		addr_row3 = 0;
		col1 = 0;
		col2 = 0;
		col3 = 0;
		row1 = 0;
		row2 = 0;
		row3 = 0;
	end	
end

always @(posedge clk1) begin
	if (next_state==IDLE) begin
		for (i=0;i<16;i=i+1)
			featuremap_array1[i] <= 0;
	end
	else if (next_state==STORE) begin
		if (col1&row1) begin
			featuremap_array1[addr_row1] <= mult1_out+featuremap_array1[addr_row1];
		end
		if (col2&row1) begin
			featuremap_array1[addr_row1-1] <= mult2_out+featuremap_array1[addr_row1-1];
		end
		if (col3&row1) begin
			featuremap_array1[addr_row1-2] <= mult3_out+featuremap_array1[addr_row1-2];
		end
		if (col1&row2) begin
			featuremap_array1[addr_row2] <= mult4_out+featuremap_array1[addr_row2];
		end
		if (col2&row2) begin
			featuremap_array1[addr_row2-1] <= mult5_out+featuremap_array1[addr_row2-1];
		end
		if (col3&row2) begin
			featuremap_array1[addr_row2-2] <= mult6_out+featuremap_array1[addr_row2-2];
		end
		if (col1&row3) begin
			featuremap_array1[addr_row3] <= mult7_out+featuremap_array1[addr_row3];
		end
		if (col2&row3) begin
			featuremap_array1[addr_row3-1] <= mult8_out+featuremap_array1[addr_row3-1];
		end
		if (col3&row3) begin
			featuremap_array1[addr_row3-2] <= mult9_out+featuremap_array1[addr_row3-2];
		end	
	end
end
always @(posedge clk2) begin
	if (next_state==IDLE) begin
		for (i=0;i<16;i=i+1)
			featuremap_array2[i] <= 0;
	end
	else if (next_state==MAX_QUN|next_state==MAX_QUN_2) begin
		if (col1&row1) begin
			featuremap_array2[addr_row1] <= mult1_out+featuremap_array2[addr_row1];
		end
		if (col2&row1) begin
			featuremap_array2[addr_row1-1] <= mult2_out+featuremap_array2[addr_row1-1];
		end
		if (col3&row1) begin
			featuremap_array2[addr_row1-2] <= mult3_out+featuremap_array2[addr_row1-2];
		end
		if (col1&row2) begin
			featuremap_array2[addr_row2] <= mult4_out+featuremap_array2[addr_row2];
		end
		if (col2&row2) begin
			featuremap_array2[addr_row2-1] <= mult5_out+featuremap_array2[addr_row2-1];
		end
		if (col3&row2) begin
			featuremap_array2[addr_row2-2] <= mult6_out+featuremap_array2[addr_row2-2];
		end
		if (col1&row3) begin
			featuremap_array2[addr_row3] <= mult7_out+featuremap_array2[addr_row3];
		end
		if (col2&row3) begin
			featuremap_array2[addr_row3-1] <= mult8_out+featuremap_array2[addr_row3-1];
		end
		if (col3&row3) begin
			featuremap_array2[addr_row3-2] <= mult9_out+featuremap_array2[addr_row3-2];
		end	
	end
end
always @(posedge clk8) begin
	if (next_state==MAX_QUN & in_counter==1)
		for (i=0;i<16;i=i+1)
			featuremap_array3[i] <= featuremap_array1[i];
end
/////////////////////////////////////////////////////////////////////////////////////////
always @(*) begin
	if (curr_state==MAX_QUN) begin
		case (in_counter)
			6'd2: begin
				cmplv1_1 = featuremap_array3[0];
				cmplv1_2 = featuremap_array3[1];
				cmplv1_3 = featuremap_array3[4];
				cmplv1_4 = featuremap_array3[5];
			end
			6'd3: begin
				cmplv1_1 = featuremap_array3[2];
				cmplv1_2 = featuremap_array3[3];
				cmplv1_3 = featuremap_array3[6];
				cmplv1_4 = featuremap_array3[7];
			end
			6'd4: begin
				cmplv1_1 = featuremap_array3[8];
				cmplv1_2 = featuremap_array3[9];
				cmplv1_3 = featuremap_array3[12];
				cmplv1_4 = featuremap_array3[13];
			end
			6'd5: begin
				cmplv1_1 = featuremap_array3[10];
				cmplv1_2 = featuremap_array3[11];
				cmplv1_3 = featuremap_array3[14];
				cmplv1_4 = featuremap_array3[15];
			end
			default: begin
				cmplv1_1 = 0;
				cmplv1_2 = 0;
				cmplv1_3 = 0;
				cmplv1_4 = 0;
			end
		endcase
	end
	else if (curr_state==MAX_QUN_2) begin
		case (qun_counter)
			4'd0: begin
				cmplv1_1 = featuremap_array2[0];
				cmplv1_2 = featuremap_array2[1];
				cmplv1_3 = featuremap_array2[4];
				cmplv1_4 = featuremap_array2[5];
			end
			4'd2: begin
				cmplv1_1 = featuremap_array2[2];
				cmplv1_2 = featuremap_array2[3];
				cmplv1_3 = featuremap_array2[6];
				cmplv1_4 = featuremap_array2[7];
			end
			4'd12: begin
				cmplv1_1 = featuremap_array2[8];
				cmplv1_2 = featuremap_array2[9];
				cmplv1_3 = featuremap_array2[12];
				cmplv1_4 = featuremap_array2[13];
			end
			4'd14: begin
				cmplv1_1 = featuremap_array2[10];
				cmplv1_2 = featuremap_array2[11];
				cmplv1_3 = featuremap_array2[14];
				cmplv1_4 = featuremap_array2[15];
			end
			default: begin
				cmplv1_1 = 0;
				cmplv1_2 = 0;
				cmplv1_3 = 0;
				cmplv1_4 = 0;
			end
		endcase
	end
	else begin
		cmplv1_1 = 0;
		cmplv1_2 = 0;
		cmplv1_3 = 0;
		cmplv1_4 = 0;
	end
end
assign cmplv2_1 = (cmplv1_1>cmplv1_2)? cmplv1_1: cmplv1_2;
assign cmplv2_2 = (cmplv1_3>cmplv1_4)? cmplv1_3: cmplv1_4;
assign cmp_rst  = (cmplv2_1>cmplv2_2)? cmplv2_1: cmplv2_2;

assign div_out = cmp_rst/2295;

always @(posedge clk3) begin
	if (curr_state==MAX_QUN) begin
		case (in_counter)
			6'd2: featuremap_2x2_1[0] <= div_out;
			6'd3: featuremap_2x2_1[1] <= div_out;
			6'd4: featuremap_2x2_1[2] <= div_out;
			6'd5: featuremap_2x2_1[3] <= div_out;
		endcase
	end
	else if (curr_state==MAX_QUN_2&qun_counter==14) begin
		featuremap_2x2_1[0] <= div_out1;
		featuremap_2x2_1[1] <= div_out2;
		featuremap_2x2_1[2] <= div_out3;
		featuremap_2x2_1[3] <= div_out4;
	end
end
always @(posedge clk4) begin
	if (curr_state==MAX_QUN_2) begin
		case (qun_counter)
			4'd0 : featuremap_2x2_2[0] <= div_out;
			4'd2 : featuremap_2x2_2[1] <= div_out;
			4'd12: featuremap_2x2_2[2] <= div_out;
			4'd14: featuremap_2x2_2[3] <= div_out;
		endcase
	end
	else if (curr_state==FL) begin
		featuremap_2x2_2[0] <= div_out1;
		featuremap_2x2_2[1] <= div_out2;
		featuremap_2x2_2[2] <= div_out3;
		featuremap_2x2_2[3] <= div_out4;
	end
end

/////////////////////////////////////////////////////////////////////////////////////////////
always @(*) begin
	if ((curr_state==MAX_QUN_2&qun_counter==14)|curr_state==FL) begin
		div_out1 = (mult1_out+mult2_out)/510;
		div_out2 = (mult3_out+mult4_out)/510;
		div_out3 = (mult5_out+mult6_out)/510;
		div_out4 = (mult7_out+mult8_out)/510;
	end
	else begin
		div_out1 = 0;
		div_out2 = 0;
		div_out3 = 0;
		div_out4 = 0;
	end	
end
/////////////////////////////////////////////////////////////////////////////////////////////
always @(*) begin
	if (curr_state==L1) begin
		m1 = featuremap_2x2_1[0]-featuremap_2x2_2[0];
		m2 = featuremap_2x2_1[1]-featuremap_2x2_2[1];
		m3 = featuremap_2x2_1[2]-featuremap_2x2_2[2];
		m4 = featuremap_2x2_1[3]-featuremap_2x2_2[3];
	end
	else begin
		m1 = 0;
		m2 = 0;
		m3 = 0;
		m4 = 0;
	end
end
assign abs1 = (m1[8])? (~m1)+1: m1;
assign abs2 = (m2[8])? (~m2)+1: m2;
assign abs3 = (m3[8])? (~m3)+1: m3;
assign abs4 = (m4[8])? (~m4)+1: m4;
assign add_out = abs1+abs2+abs3+abs4;
/////////////////////////////////////////////////////////////////////////////////////////////

always @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		out_valid <=0;
		ttout_data  <=0;
	end
	else if (curr_state==L1) begin
		out_valid <= 1;
		ttout_data  <= (add_out<16)? 0: add_out;
	end
	else begin
		out_valid <= 0;
		ttout_data  <= 0;
	end
end
always @(*) begin
	if (out_valid) begin
		out_data = ttout_data;
	end
	else begin
		out_data = 0;
	end
end




endmodule