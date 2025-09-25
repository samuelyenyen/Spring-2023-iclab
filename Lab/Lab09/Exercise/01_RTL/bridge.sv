module bridge(input clk, INF.bridge_inf inf);

enum logic [2:0] {
	IDLE			= 3'd0,
	WR_ADDR			= 3'd1,
	RD_ADDR			= 3'd2,
	WAIT 			= 3'd3,
	WR_DATA			= 3'd4,
	OUT_W 			= 3'd5,
	RD_DATA			= 3'd6,
	OUT_R 			= 3'd7

} curr_state, next_state;
logic [16:0] Dram_addr;
// logic [63:0] C_data_w_t;
// logic [63:0] C_data_r_t;
assign Dram_addr = inf.C_addr*8+17'd10000000000000000;//need modify
// assign Dram_addr = 17'd10000000000000000;
// assign C_data_w_t[63:0] = {inf.C_data_w[7:0],inf.C_data_w[15:8],inf.C_data_w[23:16],inf.C_data_w[31:24],inf.C_data_w[39:32],inf.C_data_w[47:40],inf.C_data_w[55:48],inf.C_data_w[63:56]};
// assign inf.C_data_r[63:0]   = {C_data_r_t[7:0],C_data_r_t[15:8],C_data_r_t[23:16],C_data_r_t[31:24],C_data_r_t[39:32],C_data_r_t[47:40],C_data_r_t[55:48],C_data_r_t[63:56]};

always_comb begin
	case (curr_state)
		IDLE     : next_state = (inf.C_in_valid)? ((inf.C_r_wb)? RD_ADDR: WR_ADDR): IDLE;
		RD_ADDR  : next_state = (inf.AR_READY)? RD_DATA: RD_ADDR;
		RD_DATA  : next_state = (inf.R_VALID)?  OUT_R  : RD_DATA;
		WR_ADDR	 : next_state = (inf.AW_READY)? WR_DATA: WR_ADDR;
		WR_DATA  : next_state = (inf.W_READY)?  OUT_W: WR_DATA;
		WAIT 	 : next_state = (inf.AR_READY)? IDLE: (inf.AW_READY)? IDLE: WAIT;
		OUT_W 	 : next_state = (inf.C_out_valid)? IDLE: OUT_W;
		OUT_R 	 : next_state = IDLE;
		default	 : next_state = IDLE; 
	endcase
end

always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) curr_state <= IDLE;
	else curr_state <= next_state;
end




always_ff @(posedge clk or negedge inf.rst_n) begin
	if(~inf.rst_n) begin
		inf.C_out_valid <= 0;
		inf.C_data_r    <= 0;
	end else begin
		if (next_state==OUT_W) begin
			inf.C_out_valid <= (inf.B_VALID)? 1: 0;
			inf.C_data_r    <= 0;
		end
		else if (next_state==OUT_R) begin
			inf.C_out_valid <= 1;
			inf.C_data_r    <= inf.R_DATA;
		end  
		else begin
			inf.C_out_valid <= 0;
			inf.C_data_r    <= 0;
		end
	end
end

always_ff @(posedge clk or negedge inf.rst_n) begin
	if(~inf.rst_n) begin
		inf.AR_VALID <= 0;
		inf.AR_ADDR  <= 0;
	end else begin
		if (next_state==RD_ADDR) begin 
			inf.AR_ADDR  <= Dram_addr;
			inf.AR_VALID <= 1;
		end
		else begin
			inf.AR_ADDR  <= 0;
			inf.AR_VALID <= 0;
		end
	end
end
always_ff @(posedge clk or negedge inf.rst_n) begin
	if(~inf.rst_n) begin
		inf.R_READY	 <= 0;
	end else begin
		if (curr_state==RD_DATA) begin 
			inf.R_READY	 <= (next_state==OUT_R)? 0: 1;
		end
		else begin
			inf.R_READY	 <= 0;
		end
	end
end


always_ff @(posedge clk or negedge inf.rst_n) begin
	if(~inf.rst_n) begin
		inf.B_READY	 <= 0;
	end else begin
		if (next_state==WR_DATA&curr_state==WR_ADDR) begin
			inf.B_READY	<=1;
		end
		else if (inf.B_VALID==1)
			inf.B_READY <=0;
	end
end

always_ff @(posedge clk or negedge inf.rst_n) begin
	if(~inf.rst_n) begin
		inf.AW_VALID <= 0;
		inf.AW_ADDR	 <= 0;
	end else begin
		if (next_state==WR_ADDR) begin
			inf.AW_VALID <=1; 
			inf.AW_ADDR  <=Dram_addr;
		end
		else begin
			inf.AW_VALID <=0;
			inf.AW_ADDR  <=0;
		end
	end
end
always_ff @(posedge clk or negedge inf.rst_n) begin
	if(~inf.rst_n) begin
		inf.W_VALID	 <= 0;
		inf.W_DATA	 <= 0;
	end else begin
		if (next_state==WR_DATA) begin
			inf.W_VALID <=1; 
			inf.W_DATA  <=inf.C_data_w;
		end
		else begin
			inf.W_VALID <=0;
			inf.W_DATA  <=0;
		end
	end
end



endmodule