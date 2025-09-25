//synopsys translate_off
`include "/usr/synthesis/dw/sim_ver/DW_fp_mult.v"
`include "/usr/synthesis/dw/sim_ver/DW_fp_add.v"
`include "/usr/synthesis/dw/sim_ver/DW_fp_mac.v"
`include "/usr/synthesis/dw/sim_ver/DW_ifp_mult.v"
`include "/usr/synthesis/dw/sim_ver/DW_fp_exp.v"
`include "/usr/synthesis/dw/sim_ver/DW_fp_recip.v"
//synopsys translate_on

module NN(
	// Input signals
	clk,
	rst_n,
	in_valid,
	weight_u,
	weight_w,
	weight_v,
	data_x,
	data_h,
	// Output signals
	out_valid,
	out
);

//---------------------------------------------------------------------
//   PARAMETER
//---------------------------------------------------------------------

// IEEE floating point paramenters
parameter inst_sig_width = 23;
parameter inst_exp_width = 8;
parameter inst_ieee_compliance = 0;
parameter inst_arch = 2;
parameter IDLE = 2'd0, STATE1 = 2'd1, STATE2 = 2'd2, OUT_STATE = 2'd3;
integer i,j;

//---------------------------------------------------------------------
//   INPUT AND OUTPUT DECLARATION
//---------------------------------------------------------------------
input  clk, rst_n, in_valid;
input [inst_sig_width+inst_exp_width:0] weight_u, weight_w, weight_v;
input [inst_sig_width+inst_exp_width:0] data_x,data_h;
output reg	out_valid;
output reg [inst_sig_width+inst_exp_width:0] out;

//---------------------------------------------------------------------
//   WIRE AND REG DECLARATION
//---------------------------------------------------------------------
reg  [1:0] 							   next_state,curr_state;
reg  [inst_sig_width+inst_exp_width:0] acc_Wh;
reg  [inst_sig_width+inst_exp_width:0] acc_Ux;
reg  [inst_sig_width+inst_exp_width:0] acc_Vh;
reg  [inst_sig_width+inst_exp_width:0] add1_in1,add1_in2;
wire [inst_sig_width+inst_exp_width:0] add1_out;
reg  [inst_sig_width+inst_exp_width:0] add2_in1;
wire [inst_sig_width+inst_exp_width:0] add2_out;
wire [inst_sig_width+inst_exp_width:0] recip1_out;
reg  [inst_sig_width+inst_exp_width:0] mult1_in1,mult1_in2;
wire [inst_sig_width+inst_exp_width:0] mult1_out,mult3_out,mult4_out,mult5_out;
reg  [inst_sig_width+inst_exp_width:0] mac1_in1,mac2_in1,mac3_in1,mac1_in2,mac2_in2,mac3_in2,mac1_in3,mac2_in3;
wire [inst_sig_width+inst_exp_width:0] mac1_out,mac2_out,mac3_out,mac3_in3;
reg  [inst_sig_width+inst_exp_width:0] exp1_in1;
wire [inst_sig_width+inst_exp_width:0] exp1_out;
reg  [3:0]							   input_counter,output_counter;
reg  [inst_sig_width+inst_exp_width:0] data_h_temp [0:2];
reg  [inst_sig_width+inst_exp_width:0] data_x1_temp [0:2];
reg  [inst_sig_width+inst_exp_width:0] data_x2_temp [0:2];
reg  [inst_sig_width+inst_exp_width:0] data_x3_temp [0:2];
reg  [inst_sig_width+inst_exp_width:0] h[0:2][0:2];
reg  [inst_sig_width+inst_exp_width:0] y[0:2][0:2];
reg  [inst_sig_width+inst_exp_width:0] U_FIFO [0:8];
reg  [inst_sig_width+inst_exp_width:0] W_FIFO [0:8];
reg  [inst_sig_width+inst_exp_width:0] V_FIFO [0:8];
wire 								   cal_h_flag;
reg 								   cal_y_flag;
reg  [1:0]							   row_counter,col_counter,x_counter;
reg  [1:0]							   row_counter_h,col_counter_h,row_counter_y,col_counter_y;
//---------------------------------------------------------------------
//   DESIGN
//---------------------------------------------------------------------
//state machine
always @(posedge clk or negedge rst_n) curr_state <= (!rst_n)? IDLE: next_state;
always @(*) begin
	case (curr_state)
		IDLE: next_state = (in_valid)? STATE1: IDLE;
		STATE1: next_state = (x_counter==3)? OUT_STATE: STATE1;
		OUT_STATE: next_state = (output_counter==9)? IDLE: OUT_STATE;
		default: next_state = IDLE;
	endcase 
end


//input
always @(posedge clk) begin
	if (cal_h_flag) begin
		if (input_counter<10) begin
			for (i=0; i<8; i=i+1) begin
				U_FIFO[i+1] <= U_FIFO[i];
				W_FIFO[i+1] <= W_FIFO[i];
			end
			for (i=0; i<2 ;i=i+1) begin
				if (input_counter!=12)
					data_h_temp[i+1] <=  data_h_temp[i];
				data_x1_temp[i+1] <= data_x1_temp[i];
				data_x2_temp[i+1] <= data_x2_temp[i];
				data_x3_temp[i+1] <= data_x3_temp[i];
			end
			if (in_valid) begin
				U_FIFO[0] <= weight_u;
				W_FIFO[0] <= weight_w;
			end
			else begin
				U_FIFO[0] <= U_FIFO[8];
				W_FIFO[0] <= W_FIFO[8];
			end
			if (in_valid&input_counter<=5) begin
				data_x2_temp[0] <= data_x;
			end
			else begin
				data_x2_temp[0] <= data_x2_temp[2];
			end
			if (in_valid&input_counter<=8) begin
				data_x3_temp[0] <= data_x;
			end
			else begin
				data_x3_temp[0] <= data_x3_temp[2];
			end
		end

		if (input_counter<=2&in_valid==1) begin
			data_h_temp[0] <= data_h;
			data_x1_temp[0] <= data_x;
		end
		else begin
			data_x1_temp[0] <= data_x1_temp[2];
			if (input_counter!=12)
				data_h_temp[0]  <= data_h_temp[2];
		end
		if (input_counter==12) begin
			data_h_temp[0] <= h[0][col_counter];
			data_h_temp[2] <= h[1][col_counter];
			data_h_temp[1] <= (mult1_in1[31])? mult1_out: mult1_in1;
		end
		
	end
end

always @(posedge clk) begin
	if(in_valid) begin
		V_FIFO[0] <= weight_v;
		for (i=0; i<8; i=i+1) begin
			V_FIFO[i+1] <= V_FIFO[i];
		end
	end
	else if (cal_y_flag) begin
		if (row_counter_y!=3) begin
			V_FIFO[0] <= V_FIFO[8];
			for (i=0; i<8; i=i+1) begin
				V_FIFO[i+1] <= V_FIFO[i];
			end
		end
	end
end


//output
always @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		out <= 32'd0;
		out_valid<=0;
	end
	else if(next_state==IDLE) begin
		out <= 0;
		out_valid <=0;
	end
	else if (next_state==OUT_STATE) begin
		if (output_counter>=6) begin
			out <= recip1_out;
		end
		else begin
			out <= y[output_counter%3][output_counter/3];
		end
		out_valid <= 1;
	end
end


//counter
always @(posedge clk or negedge rst_n) begin
	if (!rst_n)
		output_counter <= 0;
	else if (next_state==OUT_STATE) begin
		output_counter <= output_counter+1;		
	end
	else begin
		output_counter <= 0;
	end
end
always @(posedge clk or negedge rst_n) begin
	if (!rst_n)
		input_counter <=0;
	else if (input_counter==12)
		input_counter <=1;
	else if (cal_h_flag) begin
		input_counter <= input_counter+1;		
	end
	else begin
		input_counter <= 0;
	end
end
always @(posedge clk or negedge rst_n) begin
	if (!rst_n)
		col_counter <= 0;
	else if (next_state==IDLE)
		col_counter <= 0;
	else if (cal_h_flag & input_counter==2&x_counter>=1) begin
		col_counter <= col_counter+1;		
	end
end
always @(posedge clk or negedge rst_n) begin
	if (!rst_n)
		x_counter <= 0;
	else if (next_state==IDLE)
		x_counter <= 0;
	else if (cal_h_flag & input_counter==9) begin
		x_counter <= x_counter+1;		
	end
end
always @(posedge clk) begin
	if (next_state==IDLE)
		col_counter_h <= 0;
	else if(row_counter_y==3&row_counter_h==2) begin
		col_counter_h <=col_counter_h+1;
	end
end
always @(posedge clk) begin
	if (next_state==IDLE)
		row_counter_h <= 0;
	else if (cal_y_flag) begin
		row_counter_h <= (row_counter_h==2)? 0: row_counter_h+1;		
	end
end
always @(posedge clk or negedge rst_n) begin
	if (!rst_n)
		col_counter_y <= 0;
	else if (next_state==IDLE)
		col_counter_y <= 0;	
	else if(row_counter_y==3&row_counter_h==2) begin
		col_counter_y <=col_counter_y+1;
	end
end
always @(posedge clk) begin
	if (next_state==IDLE)
		row_counter_y <= 0;
	else if (cal_y_flag) begin
		row_counter_y <= (row_counter_h==2)? row_counter_y+1: row_counter_y;		
	end
end
//acc
//IP I/O
always @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		acc_Ux <= 0;
		acc_Wh <= 0;
	end
	else if (next_state==IDLE) begin
		acc_Ux <= 0;
		acc_Wh <= 0;
		mac1_in1 <= 0;
		mac1_in2 <= 0;
		mac2_in1 <= 0;
		mac2_in2 <= 0;
		row_counter<=3;
	end
	else if (cal_h_flag) begin
		if (input_counter==4|input_counter==7|input_counter==10|(input_counter==1&x_counter!=3)) begin
			acc_Ux <= 0;
			acc_Wh <= 0;
		end
		else if (input_counter==5|input_counter==8|input_counter==11) begin
			acc_Ux <= mac1_out;
			acc_Wh <= mac2_out;
			mult1_in1   <= add1_out;
			mult1_in2   <= 32'b00111101110011001100110011001101;
			row_counter <= (row_counter==2)? 0: row_counter+1;
		end
		else if (input_counter==6|input_counter==9|input_counter==12) begin
			h[row_counter][col_counter]  <= (mult1_in1[31])? mult1_out: mult1_in1;
			acc_Ux <= mac1_out;
			acc_Wh <= mac2_out;
		end
		else begin
			acc_Ux <= mac1_out;
			acc_Wh <= mac2_out;
		end



		if (x_counter==3&input_counter!=10) begin
			if (input_counter==11) begin
				mac1_in1 <= V_FIFO[5];
				mac1_in2 <= h[0][2];
				mac2_in1 <= V_FIFO[2];
				mac2_in2 <= h[0][2];
			end
			if (input_counter==12) begin
				mac1_in1 <= V_FIFO[5];
				mac1_in2 <= h[1][2];
				mac2_in1 <= V_FIFO[2];
				mac2_in2 <= h[1][2];
			end
			if (input_counter==1) begin
				mac1_in1 <= V_FIFO[5];
				mac1_in2 <= h[2][2];
				mac2_in1 <= V_FIFO[2];
				mac2_in2 <= h[2][2];
			end

		end
		else if (input_counter==12|input_counter==10) begin
			mac1_in1 <= 0;
			mac1_in2 <= 0;
			mac2_in1 <= 0;
			mac2_in2 <= 0;
		end
		else if (input_counter>=1) begin
			mac1_in1 <= U_FIFO[0];
			mac2_in1 <= W_FIFO[0];
			mac2_in2 <= data_h_temp[0];
			if (x_counter==0) 
				mac1_in2 <= data_x1_temp[0];
			else if (x_counter==1)
				mac1_in2 <= data_x2_temp[0];
			else
				mac1_in2 <= data_x3_temp[0];
		end
	end
end
always @(*) begin
	if (cal_h_flag==1|cal_y_flag==1) begin
		mac1_in3 = acc_Ux;
		mac2_in3 = acc_Wh;
	end
	else begin
		mac1_in3 = 0;
		mac2_in3 = 0;
	end
end
always @(posedge clk) begin
	if (cal_h_flag==1|cal_y_flag==1) begin
		add1_in1 <= mac1_out;
		add1_in2 <= mac2_out;
	end
	else begin
		add1_in1 <= 0;
		add1_in2 <= 0;
	end
end


always @(posedge clk) begin
	if (cal_y_flag) begin
		mac3_in1 <= V_FIFO[8];
		mac3_in2 <= h[row_counter_h][col_counter_h];
	end
	else begin
		mac3_in1 <= 0;
		mac3_in2 <= 0;
	end
end

assign mac3_in3 = acc_Vh;

always @(posedge clk) begin
	if (next_state==IDLE) begin
		acc_Vh <= 0;
	end
	else if (cal_y_flag) begin
		if(row_counter_h==0)
			acc_Vh <= 0;
		else
			acc_Vh <= mac3_out;
	end
end
always @(posedge clk) begin
	if (row_counter_h==2&row_counter_y!=0) begin
		y[row_counter_y-1][col_counter_y] <= recip1_out;
	end
	else if (output_counter==4) begin
		y[1][2] <= mac1_out;
		y[2][2] <= mac2_out;
	end
end

always @(posedge clk or negedge rst_n) begin
	if (!rst_n)
		exp1_in1 <= 0;
	else if (cal_y_flag) begin
		if (row_counter_h==0)
			exp1_in1[31:0] <= {~mac3_out[31],mac3_out[30:0]};
		if (row_counter_h==1)
			exp1_in1[31:0] <= {~y[1][2][31],y[1][2][30:0]};
		if (row_counter_h==2)
			exp1_in1[31:0] <= {~y[2][2][31],y[2][2][30:0]};
	end
end
always @(posedge clk or negedge rst_n) begin
	if (!rst_n)
		add2_in1 <= 0;
	else
		add2_in1[31:0] <= exp1_out;		
end


//IP
DW_fp_add  #(inst_sig_width, inst_exp_width, 0) add1(.a(add1_in1), .b(add1_in2), .rnd(3'b0), .z(add1_out));
DW_fp_mult #(inst_sig_width, inst_exp_width, 0) MULT1(.a(mult1_in1), .b(mult1_in2), .rnd(3'b0), .z(mult1_out));
DW_fp_exp  #(inst_sig_width, inst_exp_width, 0, 2) exp1(.a(exp1_in1), .z(exp1_out));
DW_fp_add  #(inst_sig_width, inst_exp_width, 0) add2(.a(add2_in1), .b(32'b00111111100000000000000000000000), .rnd(3'b0), .z(add2_out));
DW_fp_recip  recip1(.a(add2_out), .rnd(3'b0), .z(recip1_out));


DW_fp_mult #(inst_sig_width, inst_exp_width, 0) MULT3(.a(mac1_in1), .b(mac1_in2), .rnd(3'b0), .z(mult3_out));
DW_fp_add  #(inst_sig_width, inst_exp_width, 0) add3(.a(mult3_out), .b(mac1_in3), .rnd(3'b0), .z(mac1_out));

DW_fp_mult #(inst_sig_width, inst_exp_width, 0) MULT4(.a(mac2_in1), .b(mac2_in2), .rnd(3'b0), .z(mult4_out));
DW_fp_add  #(inst_sig_width, inst_exp_width, 0) add4(.a(mult4_out), .b(mac2_in3), .rnd(3'b0), .z(mac2_out));

DW_fp_mult #(inst_sig_width, inst_exp_width, 0) MULT5(.a(mac3_in1), .b(mac3_in2), .rnd(3'b0), .z(mult5_out));
DW_fp_add  #(inst_sig_width, inst_exp_width, 0) add5(.a(mult5_out), .b(mac3_in3), .rnd(3'b0), .z(mac3_out));
//flags
assign cal_h_flag = (next_state==STATE1|next_state==OUT_STATE)? 1:0;
always @(posedge clk) cal_y_flag <= (next_state==IDLE)? 0: (input_counter==10)? 1: cal_y_flag; 


endmodule