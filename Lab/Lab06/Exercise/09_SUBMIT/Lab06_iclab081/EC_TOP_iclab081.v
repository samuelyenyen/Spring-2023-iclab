//############################################################################
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//    (C) Copyright Optimum Application-Specific Integrated System Laboratory
//    All Right Reserved
//		Date		: 2023/03
//		Version		: v1.0
//   	File Name   : EC_TOP.v
//   	Module Name : EC_TOP
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//############################################################################

//synopsys translate_off
`include "INV_IP.v"
//synopsys translate_on

module EC_TOP(
    // Input signals
    clk, rst_n, in_valid,
    in_Px, in_Py, in_Qx, in_Qy, in_prime, in_a,
    // Output signals
    out_valid, out_Rx, out_Ry
);

// ===============================================================
// Input & Output Declaration
// ===============================================================
input clk, rst_n, in_valid;
input [6-1:0] in_Px, in_Py, in_Qx, in_Qy, in_prime, in_a;
output reg out_valid;
output reg [6-1:0] out_Rx, out_Ry;

//---------------------------------------------------------------------
//   PARAMETER
//---------------------------------------------------------------------
parameter IDLE = 3'd0, IN = 3'd1, S1 = 3'd3, S2 = 3'd2, XR = 3'd6, ANS = 3'd7;

//---------------------------------------------------------------------
//   WIRE AND REG DECLARATION
//---------------------------------------------------------------------
reg         [2:0] 			   next_state, curr_state;
reg  signed [6:0]               Px, Py, Qx, Qy, a;
reg  signed [6:0]               prime;
reg  signed [6:0]               s_u,s,s_b;
wire        [5:0]               OUT_INV;
reg  signed [6:0]               x_r;
wire signed [6:0]               s_u_1,s_b_1,s_b_in;
wire                            s_mode;
wire signed [6:0]               out_Ry_t;
wire signed [13:0]              mult_temp,xr_temp,yr_temp;
wire signed [6:0]               xr_temp1;
//---------------------------------------------------------------------
//   DESIGN
//---------------------------------------------------------------------
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
always @(posedge clk or negedge rst_n) curr_state <= (!rst_n)? IDLE: next_state;
always @(*) begin
	case (curr_state)
		IDLE      : next_state = (in_valid) ? IN : IDLE;
		IN        : next_state = S1;
		S1        : next_state = S2;
		S2        : next_state = XR;
		XR        : next_state = ANS;
		ANS       : next_state = IDLE;		
		default   : next_state = IDLE;
	endcase 
end
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
always @(posedge clk) begin 
    if (next_state==IN) begin
        Px    [6:0]    <= {1'b0,in_Px[5:0]};
        Py    [6:0]    <= {1'b0,in_Py[5:0]};
        Qx    [6:0]    <= {1'b0,in_Qx[5:0]};
        Qy    [6:0]    <= {1'b0,in_Qy[5:0]};
        a     [6:0]    <= {1'b0,in_a [5:0]};
        prime [6:0]    <= {1'b0,in_prime[5:0]};
    end
end
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
assign s_u_1  = (Qy - Py)%prime;
assign s_mode = (Qx==Px & Qy==Py);
always @(posedge clk) begin 
    if (next_state==S1) begin
        s_u <= (s_mode)? (3*Px*Px+a)%prime: ((s_u_1[6])? s_u_1+prime: s_u_1);
    end
end
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
assign s_b_1  = (Qx - Px)%prime;
assign s_b_in    = (s_mode)? (Py*2)%prime: ((s_b_1[6])? s_b_1+prime: s_b_1);
INV_IP #(.IP_WIDTH(6)) I_INV_IP ( .IN_1(s_b_in[5:0]), .IN_2(prime[5:0]), .OUT_INV(OUT_INV));
always @(posedge clk) begin 
    if (next_state==S1) begin
        s_b[6:0] <= {1'b0,OUT_INV[5:0]};
    end
end
assign mult_temp = s_b*s_u;
always @(posedge clk) begin 
    if (next_state==S2) begin
        s <= mult_temp%prime;
    end
end
assign xr_temp = s*s-Px-Qx;
assign xr_temp1 = xr_temp%prime;
always @(posedge clk) begin 
    if (curr_state==S2) begin
        x_r <= xr_temp1;
    end
    else begin
        x_r <= x_r;
    end
end
assign yr_temp = s*(Px-x_r)-Py;
assign out_Ry_t = yr_temp%prime;
always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin
        out_Rx <= 0;
        out_Ry <= 0;
        out_valid <= 0;
    end
    else if (next_state==ANS) begin
        out_Rx <= (x_r[6])? x_r+prime: x_r;
        out_Ry <= (out_Ry_t[6])? out_Ry_t+prime: out_Ry_t;
        out_valid <= 1;
    end
    else begin
        out_Rx <= 0;
        out_Ry <= 0;
        out_valid <= 0;
    end
end


endmodule

