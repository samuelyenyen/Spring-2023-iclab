`include "AFIFO.v"

module CDC #(parameter DSIZE = 8,
			   parameter ASIZE = 4)(
	//Input Port
	rst_n,
	clk1,
    clk2,
	in_valid,
    doraemon_id,
    size,
    iq_score,
    eq_score,
    size_weight,
    iq_weight,
    eq_weight,
    //Output Port
	ready,
    out_valid,
	out,
    
); 
//---------------------------------------------------------------------
//   INPUT AND OUTPUT DECLARATION
//---------------------------------------------------------------------
output reg  [7:0] out;
output reg	out_valid,ready;

input rst_n, clk1, clk2, in_valid;
input  [4:0]doraemon_id;
input  [7:0]size;
input  [7:0]iq_score;
input  [7:0]eq_score;
input [2:0]size_weight,iq_weight,eq_weight;
//---------------------------------------------------------------------
//   WIRE AND REG DECLARATION
//---------------------------------------------------------------------
wire  rempty, wfull;
wire  [DSIZE-1:0] rdata;
reg   [DSIZE-1:0] wdata;
reg               winc;
reg               rinc;
reg   [28:0] doraemon_data_temp [0:4];
reg   [2:0]  in_counter;
wire         start_flag;
wire  [20:0] cmp_lv1_1,cmp_lv1_2,cmp_lv1_3,cmp_lv1_4,cmp_lv1_5;
wire  [12:0] cal_out_1,cal_out_2,cal_out_3,cal_out_4,cal_out_5;
wire  [20:0] cmp_lv2_1,cmp_lv2_2;
wire         cmp_12,cmp_13,cmp_23;
wire  [20:0] cmp_lv3;
reg   [2:0]  size_weight_r,iq_weight_r,eq_weight_r;
parameter IDLE = 4'd0, STORE1 = 4'd1, FULL = 4'd2, COM1 = 4'd3, STORE2 = 4'd4, TEMP = 4'd5, STORE3 = 4'd6, WAIT = 4'd7;
reg   [3:0]  next_state, curr_state;
reg          in_valid_r;
reg   [7:0]  w_data_temp1, w_data_temp2, w_data_temp3;
reg   [2:0]  cmp_temp;
reg   [1:0]  com_counter;
reg   [12:0] out_counter;
reg  	     done_flag;
always @(posedge clk1 or negedge rst_n) curr_state <= (!rst_n)? IDLE: next_state;
always @(*) begin
    case (curr_state)
        IDLE      : next_state = (in_valid) ?       STORE1 : IDLE;
        STORE1    : next_state = (in_counter==5)?   STORE2 : STORE1;
        STORE2    : next_state = (wfull)?           TEMP   : STORE2;
        TEMP      : next_state = FULL;
        FULL      : next_state = (rempty)?          COM1   : FULL;
        WAIT      : next_state = (in_valid)?        STORE3 : WAIT;
        COM1      : next_state = (com_counter==2)?  WAIT   : COM1;
        STORE3    : next_state = (wfull)?           TEMP   : STORE3;
        default   : next_state = IDLE;
    endcase 
end

always @(posedge clk1) w_data_temp1 <= (next_state==TEMP)? wdata: w_data_temp1;
always @(posedge clk1) w_data_temp2 <= (next_state==TEMP)? cmp_lv3[20:13]: w_data_temp2;
always @(posedge clk1) w_data_temp3 <= (curr_state==TEMP)? cmp_lv3[20:13]: w_data_temp3;
always @(posedge clk1) cmp_temp     <= (curr_state==TEMP)? cmp_lv3[20:18]: cmp_temp;

always @(posedge clk1) com_counter  <= (curr_state==COM1)? com_counter+1: 0;
always @(posedge clk2 or negedge rst_n ) out_counter  <= (!rst_n)? 0: (out_counter==5995)? out_counter: (out_valid)? out_counter+1: out_counter;


always @(posedge clk1 or negedge rst_n) in_valid_r <= (!rst_n)? 0: in_valid;
assign cmp_lv2_1 = (cmp_lv1_1[12:0]>=cmp_lv1_2[12:0])? cmp_lv1_1: cmp_lv1_2;
assign cmp_12    = (cmp_lv1_3[12:0]>=cmp_lv1_4[12:0])? 1:0;
assign cmp_13    = (cmp_lv1_3[12:0]>=cmp_lv1_5[12:0])? 1:0;
assign cmp_23    = (cmp_lv1_4[12:0]>=cmp_lv1_5[12:0])? 1:0;
assign cmp_lv2_2 = (cmp_12&cmp_13)? cmp_lv1_3: (cmp_12==0&cmp_23==1)? cmp_lv1_4: cmp_lv1_5;
assign cmp_lv3   = (cmp_lv2_1[12:0]>=cmp_lv2_2[12:0])? cmp_lv2_1: cmp_lv2_2;

assign cal_out_1 = doraemon_data_temp[0][23:16]*size_weight_r+doraemon_data_temp[0][15:8]*iq_weight_r+doraemon_data_temp[0][7:0]*eq_weight_r;
assign cal_out_2 = doraemon_data_temp[1][23:16]*size_weight_r+doraemon_data_temp[1][15:8]*iq_weight_r+doraemon_data_temp[1][7:0]*eq_weight_r;
assign cal_out_3 = doraemon_data_temp[2][23:16]*size_weight_r+doraemon_data_temp[2][15:8]*iq_weight_r+doraemon_data_temp[2][7:0]*eq_weight_r;
assign cal_out_4 = doraemon_data_temp[3][23:16]*size_weight_r+doraemon_data_temp[3][15:8]*iq_weight_r+doraemon_data_temp[3][7:0]*eq_weight_r;
assign cal_out_5 = doraemon_data_temp[4][23:16]*size_weight_r+doraemon_data_temp[4][15:8]*iq_weight_r+doraemon_data_temp[4][7:0]*eq_weight_r;

assign cmp_lv1_1[20:0] = {3'd0,doraemon_data_temp[0][28:24],cal_out_1[12:0]};
assign cmp_lv1_2[20:0] = {3'd1,doraemon_data_temp[1][28:24],cal_out_2[12:0]};
assign cmp_lv1_3[20:0] = {3'd2,doraemon_data_temp[2][28:24],cal_out_3[12:0]};
assign cmp_lv1_4[20:0] = {3'd3,doraemon_data_temp[3][28:24],cal_out_4[12:0]};
assign cmp_lv1_5[20:0] = {3'd4,doraemon_data_temp[4][28:24],cal_out_5[12:0]};


always @(posedge clk1) size_weight_r <= size_weight;
always @(posedge clk1) iq_weight_r <= iq_weight;
always @(posedge clk1) eq_weight_r <= eq_weight;


always @(posedge clk1 or negedge rst_n) begin
    if (!rst_n)
        winc <= 0;
    else if (next_state==STORE2)
        winc <= 1;
    else if (curr_state==COM1)
        winc <= 1;
    else if (curr_state==STORE3&next_state==STORE3)
        winc <= 1;
    else
        winc <= 0;
end 
always @(*) begin
    rinc  = ~rempty;
end
always @(posedge clk1 or negedge rst_n) begin
    if (!rst_n)
        wdata <= 0;
    else if (next_state==STORE2)
        wdata <= cmp_lv3[20:13];
    else if (curr_state==COM1) begin
        if (com_counter==0)
            wdata <= w_data_temp1;
        else if (com_counter==1)
            wdata <= w_data_temp2;
        else if (com_counter==2)
            wdata <= w_data_temp3;
    end
    else if (curr_state==STORE3)
        wdata <= cmp_lv3[20:13];
    else begin
        wdata <= 0;
    end
end

AFIFO #(DSIZE, ASIZE) AFIFO (.rst_n(rst_n), .rclk(clk2), .rinc(rinc), 
    .wclk(clk1), .winc(winc), .wdata(wdata), 
    .rempty(rempty), .rdata(rdata), .wfull(wfull)); 

always @(posedge clk1) begin
    if (in_valid) begin
        if (next_state==STORE1) begin
            doraemon_data_temp [in_counter][28:24] <= doraemon_id[4:0];
            doraemon_data_temp [in_counter][23:16] <= size[7:0];
            doraemon_data_temp [in_counter][15:8]  <= iq_score[7:0];
            doraemon_data_temp [in_counter][7:0]   <= eq_score[7:0];
        end
        else if (next_state==STORE3&curr_state==WAIT) begin
            doraemon_data_temp [cmp_temp][28:24] <= doraemon_id[4:0];
            doraemon_data_temp [cmp_temp][23:16] <= size[7:0];
            doraemon_data_temp [cmp_temp][15:8]  <= iq_score[7:0];
            doraemon_data_temp [cmp_temp][7:0]   <= eq_score[7:0];
        end
        else if (next_state==STORE2|curr_state==STORE2| next_state==STORE3|curr_state==STORE3) begin
            doraemon_data_temp [cmp_lv3[20:18]][28:24] <= doraemon_id[4:0];
            doraemon_data_temp [cmp_lv3[20:18]][23:16] <= size[7:0];
            doraemon_data_temp [cmp_lv3[20:18]][15:8]  <= iq_score[7:0];
            doraemon_data_temp [cmp_lv3[20:18]][7:0]   <= eq_score[7:0];
        end
    end
end
always @(posedge clk1 or negedge rst_n) begin
    if (!rst_n)
    	in_counter <= 0;
    else if (next_state==IDLE)
        in_counter <= 0;
    else if (in_valid) begin
        in_counter <= (in_counter==5)? 5: in_counter+1;
    end
end

always @(posedge clk2 or negedge rst_n) begin
    if (!rst_n) begin
        out <= 0;
        out_valid <= 0;
        done_flag <= 0;
    end
    else begin
    	if (done_flag) begin
    		out <= 0;
            out_valid <= 0;
    	end
        else if (out_counter==5995&out_valid==1)begin
            out <= 0;
            out_valid <= 0;
            done_flag <= 1;
        end
        else if (rinc==1)begin
            out <= rdata;
            out_valid <= 1;
        end
        else begin
            out <= 0;
            out_valid <= 0;
        end   
    end
end

always @(posedge clk1 or negedge rst_n) begin
    if (!rst_n) 
        ready <= 0;
    else if (out_counter==5995)
        ready <= 0;
    else if (next_state==STORE1|next_state==STORE2|next_state==STORE3)
        ready <= 1;
    else if (next_state==WAIT)
        ready <= 1;
    else
        ready <= 0;
end
assign start_flag = in_counter==5;


endmodule