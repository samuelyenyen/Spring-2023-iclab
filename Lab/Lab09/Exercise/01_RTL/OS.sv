module OS(input clk, INF.OS_inf inf);
import usertype::*;

enum logic [5:0] {
	IDLE			= 6'd0,
	WAIT_ACT		= 6'd1,
	BUY				= 6'd2,
	BUY_RD1			= 6'd8,
	BUY_RD2			= 6'd9,
	BUY_WR1			= 6'd10,
	BUY_WR2			= 6'd25,
	BUY_WAIT 		= 6'd26,
	OUT_BUY1		= 6'd11,
	OUT_BUY2		= 6'd12,
	OUT_BUY3		= 6'd13,
	OUT_BUY4		= 6'd14,
	CHECK			= 6'd3,
	CHECK_RD_S		= 6'd19,
	CHECK_RD_U		= 6'd20,
	CHECK_RD_S_T	= 6'd21,
	OUT_CHECK1		= 6'd22,
	OUT_CHECK2		= 6'd23,
	DEPOSIT			= 6'd4,
	DEPOSIT_RD		= 6'd15,
	DEPOSIT_WAIT	= 6'd24,
	DEPOSIT_WR		= 6'd16,
	OUT_DEPOSIT1    = 6'd17,
	OUT_DEPOSIT2    = 6'd18,
	RETURN			= 6'd5,
	RETURN_RD1		= 6'd6,
	RETURN_RD2		= 6'd33,
	OUT_RETURN1		= 6'd7,
	OUT_RETURN2		= 6'd27,
	OUT_RETURN3		= 6'd28,
	OUT_RETURN4		= 6'd29,
	OUT_RETURN5		= 6'd30,
	RETURN_WR1		= 6'd31,
	RETURN_WR2		= 6'd32
} curr_state, next_state;
logic [7:0]  id_t1,id_t2;
logic [1:0]  item_t;
logic [5:0]  item_num_t;
logic [15:0] money_t;
logic 		 return_qua   [255:0];
logic [8:0]	 sell_history_array [255:0];
logic		 user_history_array [255:0];
integer i,j,k;
logic        id_flag;
logic [14:0] price,price_t;
logic [6:0]  delivery_fee;
logic [15:0] total_fee;
logic        full,lack;
logic [15:0] user_money;
logic [1:0]  user_level;
logic [16:0] deposit_money;
logic [2:0]  check_count;
logic [15:0] user_money_ab;
logic [16:0] sell_money_ab;
logic [15:0] sell_money_abb;
logic [5:0]  stock_ab1,stock_ab2;
logic [17:0] stocks_sell_ab,stocks_user_ab;
logic [17:0] user_stocks;
logic [17:0] sell_stocks;
logic [15:0] user_money_b;
logic [15:0] sell_money_b;
logic [1:0]  user_level_b;
logic [1:0]  sell_level_b;
logic [15:0] user_history;
logic [15:0] sell_history;
logic [11:0] user_exp;
logic [12:0] user_exp_ab;
logic [12:0] user_exp_abb;
logic [11:0] sell_exp;
logic [1:0]  user_level_ab;

logic [5:0]  small_stock,md_stock,lg_stock;
logic [17:0] user_r_stocks,sell_r_stocks;
logic [15:0] user_r_money,sell_r_money;
logic [5:0]  stocks_temp1,stocks_temp2;

always_comb begin
	case (curr_state)
		IDLE      : next_state = (inf.id_valid)? WAIT_ACT: IDLE;
		WAIT_ACT  : if (inf.act_valid) begin
				 		if (inf.D[0])
				 			next_state = BUY;
				 		else if (inf.D[1])
				 			next_state = CHECK;
				 		else if (inf.D[2])
				 			next_state = DEPOSIT;
				 		else
				 			next_state = RETURN;
				    end else next_state = WAIT_ACT;
		BUY		  :   next_state = (inf.id_valid)? BUY_RD1: BUY;
		BUY_RD1	  :   next_state = (inf.C_out_valid)? ((full)? OUT_BUY1: BUY_RD2): BUY_RD1;
		BUY_RD2   :   next_state = (inf.C_out_valid)? ((lack)? OUT_BUY2: (total_fee>user_money_b)? OUT_BUY3: BUY_WAIT): BUY_RD2;
		BUY_WAIT  :   next_state = BUY_WR1;
		BUY_WR1	  :   next_state = (inf.C_out_valid)? BUY_WR2: BUY_WR1;
		BUY_WR2   :   next_state = (inf.C_out_valid)? OUT_BUY4: BUY_WR2;
		CHECK	  :   next_state = (inf.id_valid)? CHECK_RD_S_T: (check_count==7)? CHECK_RD_U: CHECK;
		CHECK_RD_S_T: next_state = CHECK_RD_S;
		CHECK_RD_S:   next_state = (inf.C_out_valid)? OUT_CHECK1: CHECK_RD_S;
		CHECK_RD_U:	  next_state = (inf.C_out_valid)? OUT_CHECK2: CHECK_RD_U;
		DEPOSIT   :   next_state = (inf.amnt_valid)? DEPOSIT_RD :DEPOSIT;
		DEPOSIT_RD:   next_state = (inf.C_out_valid)? DEPOSIT_WAIT: DEPOSIT_RD;
		DEPOSIT_WAIT: next_state = (deposit_money<=16'd65535)? DEPOSIT_WR: OUT_DEPOSIT1;
		DEPOSIT_WR:   next_state = (inf.C_out_valid)? OUT_DEPOSIT2: DEPOSIT_WR;
		RETURN	  :   next_state = (inf.id_valid)? RETURN_RD1: RETURN;
		RETURN_RD1:   next_state = (inf.C_out_valid)? ((return_qua[id_t1]==0)? OUT_RETURN1: ((id_t2!=inf.C_data_r[7:0])|(sell_history_array[id_t2]!=id_t1))? OUT_RETURN2: (item_num_t!=inf.C_data_r[13:8])? OUT_RETURN3: (item_t!=inf.C_data_r[15:14])? OUT_RETURN4: RETURN_RD2): RETURN_RD1;
		RETURN_RD2:   next_state = (inf.C_out_valid)? RETURN_WR1 :RETURN_RD2;
		RETURN_WR1:   next_state = (inf.C_out_valid)? RETURN_WR2: RETURN_WR1;
		RETURN_WR2:   next_state = (inf.C_out_valid)? OUT_RETURN5: RETURN_WR2;
		OUT_RETURN1,OUT_RETURN2,OUT_RETURN3,OUT_RETURN4,OUT_RETURN5,OUT_BUY1,OUT_BUY2,OUT_BUY3,OUT_BUY4,OUT_DEPOSIT1,OUT_DEPOSIT2,OUT_CHECK1,OUT_CHECK2: next_state = WAIT_ACT;
		default	  :   next_state = IDLE; 
	endcase
end

always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) curr_state <= IDLE;
	else curr_state <= next_state;
end

always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		inf.C_addr     <= 0;
	end
	else begin
		case (next_state)
			RETURN_RD1,BUY_RD1,DEPOSIT_RD,DEPOSIT_WR,CHECK_RD_U,BUY_WR1,RETURN_WR1: inf.C_addr <= id_t1;
			BUY_RD2,CHECK_RD_S,BUY_WR2,RETURN_RD2,RETURN_WR2: inf.C_addr <= id_t2;
		endcase
	end
end
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		inf.C_r_wb     <= 0;
	end
	else begin
		case (next_state)
			RETURN_RD1,BUY_RD1,DEPOSIT_RD,CHECK_RD_U,CHECK_RD_S,RETURN_RD2: inf.C_r_wb <= 1;
			DEPOSIT_WR,BUY_WR1,BUY_WR2,RETURN_WR1,RETURN_WR2: inf.C_r_wb <= 0;
			default   : inf.C_r_wb <= 1;
		endcase
	end
end
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		inf.C_in_valid <= 0;
	end
	else begin
		case (next_state)
			RETURN_RD1: inf.C_in_valid <= (curr_state==RETURN)?     1: 0;
			RETURN_RD2: inf.C_in_valid <= (curr_state==RETURN_RD1)? 1: 0;
			BUY_RD1   : inf.C_in_valid <= (curr_state==BUY)?        1: 0;
			BUY_RD2   : inf.C_in_valid <= (curr_state==BUY_RD1)?    1: 0;
			DEPOSIT_RD: inf.C_in_valid <= (curr_state==DEPOSIT)?    1: 0;
			DEPOSIT_WR: inf.C_in_valid <= (curr_state==DEPOSIT_WAIT)? 1: 0;
			CHECK_RD_S: inf.C_in_valid <= (curr_state==CHECK_RD_S_T)? 1: 0;
			CHECK_RD_U: inf.C_in_valid <= (curr_state==CHECK)? 1: 0;
			BUY_WR1   : inf.C_in_valid <= (curr_state==BUY_WAIT)? 1: 0;
			BUY_WR2   : inf.C_in_valid <= (curr_state==BUY_WR1)? 1: 0;
			RETURN_WR1: inf.C_in_valid <= (curr_state==RETURN_RD2)?     1: 0;
			RETURN_WR2: inf.C_in_valid <= (curr_state==RETURN_WR1)?     1: 0;
		endcase
	end
end
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		inf.C_data_w   <= 0;
	end
	else begin
		case (next_state)
			DEPOSIT_WR: inf.C_data_w[63:0] <= {user_stocks[17:0],user_level_b[1:0],user_exp[11:0],deposit_money[15:0],user_history[15:0]};
			BUY_WR1	  : inf.C_data_w[63:0] <= {stocks_user_ab[17:0],user_level_ab[1:0],user_exp_abb[11:0],user_money_ab[15:0],item_t[1:0],item_num_t[5:0],id_t2[7:0]};
			BUY_WR2	  : inf.C_data_w[63:0] <= {stocks_sell_ab[17:0],sell_level_b[1:0],sell_exp[11:0],sell_money_abb[15:0],sell_history[15:0]};
			RETURN_WR1: inf.C_data_w[63:0] <= {user_r_stocks[17:0],user_level_b[1:0],user_exp[11:0],user_r_money[15:0],user_history[15:0]};
			RETURN_WR2: inf.C_data_w[63:0] <= {sell_r_stocks[17:0],sell_level_b[1:0],sell_exp[11:0],sell_r_money[15:0],sell_history[15:0]};
		endcase
	end
end
always_comb begin
	case (user_history[15:14])
		2'd0   : begin
					stocks_temp1 <= 0;
					stocks_temp2 <= 0;
					user_r_stocks<= 0;
					sell_r_stocks<= 0;
				 end
		2'd1   : begin
					stocks_temp1 <= user_stocks[17:12]-user_history[13:8];
					stocks_temp2 <= sell_stocks[17:12]+user_history[13:8];
					user_r_stocks<= {stocks_temp1[5:0],user_stocks[11:0]}; 					
					sell_r_stocks<= {stocks_temp2[5:0],sell_stocks[11:0]}; 
				 end
		2'd2   : begin
					stocks_temp1 <= user_stocks[11:6]-user_history[13:8];
					stocks_temp2 <= sell_stocks[11:6]+user_history[13:8];
					user_r_stocks<= {user_stocks[17:12],stocks_temp1[5:0],user_stocks[5:0]};
					sell_r_stocks<= {sell_stocks[17:12],stocks_temp2[5:0],sell_stocks[5:0]};
				 end
		default: begin
					stocks_temp1 <= user_stocks[5:0]-user_history[13:8];
					stocks_temp2 <= sell_stocks[5:0]+user_history[13:8];
					user_r_stocks<= {user_stocks[17:6],stocks_temp1[5:0]};
					sell_r_stocks<= {sell_stocks[17:6],stocks_temp2[5:0]};
				 end
	endcase
end
assign sell_r_money = sell_money_b - price_t;
assign user_r_money = user_money_b + price_t;
always_comb begin
	case (user_history[15:14])
		2'd0   : price_t = 0;
		2'd1   : price_t = 300*user_history[13:8];
		2'd2   : price_t = 200*user_history[13:8];
		default: price_t = 100*user_history[13:8];
	endcase
end
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		for (i=0;i<256;i=i+1)
			return_qua[i] <= 0;
	end
	else begin
		if (next_state==OUT_BUY4) begin
			return_qua[id_t2] <= 0;
			return_qua[id_t1] <= 1;
			if (sell_history_array[id_t1]==sell_history_array[id_t2])
			  	return_qua[sell_history_array[id_t1]] <=(sell_history_array[id_t1]==id_t2 | sell_history_array[id_t2]==id_t1)? 0: (sell_history_array[sell_history_array[id_t1]]==id_t1 | sell_history_array[sell_history_array[id_t2]]==id_t2)? 0: return_qua[sell_history_array[id_t1]];
			else begin
				return_qua[sell_history_array[id_t1]] <=(sell_history_array[id_t1]==id_t2)? 0:(sell_history_array[sell_history_array[id_t1]]==id_t1)? 0: return_qua[sell_history_array[id_t1]];
				return_qua[sell_history_array[id_t2]] <=(sell_history_array[id_t2]==id_t1)? 1: (sell_history_array[sell_history_array[id_t2]]==id_t2)? 0: return_qua[sell_history_array[id_t2]];
			end
		end
		else if(next_state==OUT_RETURN5) begin
			return_qua[id_t2] <= 0;
			return_qua[id_t1] <= 0;
			if (sell_history_array[id_t1]==sell_history_array[id_t2])
			  	return_qua[sell_history_array[id_t1]] <=(sell_history_array[id_t1]==id_t2 | sell_history_array[id_t2]==id_t1)? 0: (sell_history_array[sell_history_array[id_t1]]==id_t1 | sell_history_array[sell_history_array[id_t2]]==id_t2)? 0: return_qua[sell_history_array[id_t1]];
			else begin
				return_qua[sell_history_array[id_t1]] <=(sell_history_array[id_t1]==id_t2)? 0: (sell_history_array[sell_history_array[id_t1]]==id_t1)? 0: return_qua[sell_history_array[id_t1]];
				return_qua[sell_history_array[id_t2]] <=(sell_history_array[id_t2]==id_t1)? 0: (sell_history_array[sell_history_array[id_t2]]==id_t2)? 0: return_qua[sell_history_array[id_t2]];
			end
		end
		else if(next_state==OUT_CHECK1) begin
			return_qua[id_t2] <= 0;
			return_qua[id_t1] <= 0;
			if (sell_history_array[id_t1]==sell_history_array[id_t2])
			  	return_qua[sell_history_array[id_t1]] <=(sell_history_array[id_t1]==id_t2 | sell_history_array[id_t2]==id_t1)? 0: (sell_history_array[sell_history_array[id_t1]]==id_t1 | sell_history_array[sell_history_array[id_t2]]==id_t2)? 0: return_qua[sell_history_array[id_t1]];
			else begin
				return_qua[sell_history_array[id_t1]] <=(sell_history_array[id_t1]==id_t2)? 0: (sell_history_array[sell_history_array[id_t1]]==id_t1)? 0: return_qua[sell_history_array[id_t1]];
				return_qua[sell_history_array[id_t2]] <=(sell_history_array[id_t2]==id_t1)? 0: (sell_history_array[sell_history_array[id_t2]]==id_t2)? 0: return_qua[sell_history_array[id_t2]];
			end
		end
		else if(next_state==OUT_DEPOSIT2|next_state==OUT_CHECK2) begin
			return_qua[id_t1] <= 0;
			return_qua[sell_history_array[id_t1]] <=(sell_history_array[sell_history_array[id_t1]]==id_t1)? 0: return_qua[sell_history_array[id_t1]];
		end
	end 
end
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		for (j=0;j<256;j=j+1)
			sell_history_array[j] <= 256;
	end
	else begin
		if (next_state==OUT_BUY4) begin
			sell_history_array[id_t2] <= id_t1;
			sell_history_array[id_t1] <= id_t2;
		end
		else if(next_state==OUT_RETURN5) begin
			sell_history_array[id_t2] <= 256;
		end
	end
end
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		for (k=0;k<256;k=k+1)
			user_history_array[k] <= 0;
	end
	else begin
		if (next_state==OUT_BUY4) begin
			user_history_array[id_t1]<= 1;
		end
	end
end
always_ff @(posedge clk) id_t1      <= ((inf.id_valid&id_flag==0)&next_state!=CHECK_RD_S_T)? inf.D[7:0]: id_t1;
always_ff @(posedge clk) id_t2      <= ((inf.id_valid&id_flag==1)|next_state==CHECK_RD_S_T)? inf.D[7:0]: id_t2;
always_ff @(posedge clk) item_t     <= (inf.item_valid)? inf.D[1:0]: item_t;
always_ff @(posedge clk) item_num_t <= (inf.num_valid)? inf.D[5:0]: item_num_t;
always_ff @(posedge clk) id_flag    <= (next_state==IDLE)? 0: (inf.num_valid)? 1: (inf.id_valid)? 0: id_flag;
always_ff @(posedge clk) user_money <= (inf.C_out_valid)? inf.C_data_r[31:16]: user_money;
always_ff @(posedge clk) user_level <= (inf.C_out_valid)? inf.C_data_r[45:44]: user_level;


always_ff @(posedge clk) begin 
	if ((inf.C_out_valid&next_state==BUY_RD2)|next_state==DEPOSIT_WAIT|(inf.C_out_valid&next_state==RETURN_RD2)) begin
		user_stocks  <= inf.C_data_r[63:46];
		user_money_b <= inf.C_data_r[31:16];
		user_level_b <= inf.C_data_r[45:44];
		user_history <= inf.C_data_r[15:0];
		user_exp     <= inf.C_data_r[43:32];
	end
end
always_ff @(posedge clk) begin 
	if (inf.C_out_valid&next_state==BUY_WAIT|(inf.C_out_valid&next_state==RETURN_WR1)) begin
		sell_stocks  <= inf.C_data_r[63:46];
		sell_money_b <= inf.C_data_r[31:16];
		sell_level_b <= inf.C_data_r[45:44];
		sell_history <= inf.C_data_r[15:0];
		sell_exp     <= inf.C_data_r[43:32];
	end
end

always_ff @(posedge clk) money_t    <= (inf.amnt_valid)? inf.D: money_t; 
always_ff @(posedge clk) check_count<= (next_state==CHECK)? check_count+1: 0;


always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		inf.err_msg    <= No_Err;
		inf.complete   <= 0;
		inf.out_info   <= 0;
	end
	else begin
		case (next_state)
		OUT_RETURN1: begin
			inf.err_msg <= Wrong_act;
			inf.complete<= 0;
			inf.out_info<= 0;
		end
		OUT_RETURN2: begin
			inf.err_msg <= Wrong_ID;
			inf.complete<= 0;
			inf.out_info<= 0;
		end
		OUT_RETURN3: begin
			inf.err_msg <= Wrong_Num;
			inf.complete<= 0;
			inf.out_info<= 0;
		end
		OUT_RETURN4: begin
			inf.err_msg <= Wrong_Item;
			inf.complete<= 0;
			inf.out_info<= 0;
		end
		OUT_RETURN5: begin
			inf.err_msg <= No_Err;
			inf.complete<= 1;
			inf.out_info[31:0]<= {14'd0,user_r_stocks[17:0]};
		end
		OUT_BUY1: begin
			inf.err_msg <= INV_Full;
			inf.complete<= 0;
			inf.out_info<= 0;
		end
		OUT_BUY2: begin
			inf.err_msg <= INV_Not_Enough;
			inf.complete<= 0;
			inf.out_info<= 0;
		end
		OUT_BUY3: begin
			inf.err_msg <= Out_of_money;
			inf.complete<= 0;
			inf.out_info<= 0;
		end
		OUT_BUY4: begin
			inf.err_msg <= No_Err;
			inf.complete<= 1;
			inf.out_info[31:0]<= {user_money_ab[15:0],item_t[1:0],item_num_t[5:0],id_t2[7:0]};
		end
		OUT_DEPOSIT2: begin
			inf.err_msg <= No_Err;
			inf.complete<= 1;
			inf.out_info[31:0]<= {16'd0,deposit_money[15:0]};
		end
		OUT_CHECK1: begin
			inf.err_msg <= No_Err;
			inf.complete<= 1;
			inf.out_info[31:0]<= {14'd0,inf.C_data_r[63:46]};
		end
		OUT_CHECK2: begin
			inf.err_msg <= No_Err;
			inf.complete<= 1;
			inf.out_info[31:0]<= {16'd0,inf.C_data_r[31:16]};
		end	
		OUT_DEPOSIT1: begin
			inf.err_msg <= Wallet_is_Full;
			inf.complete<= 0;
			inf.out_info[31:0]<= 0;
		end
		default: begin
			inf.err_msg    <= No_Err;
			inf.complete   <= 0;
			inf.out_info   <= 0;
		end
		endcase
	end
end


always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) begin
		inf.out_valid  <= 0;
	end
	else begin
		if (next_state==OUT_RETURN1|next_state==OUT_RETURN2|next_state==OUT_RETURN3|next_state==OUT_RETURN4|next_state==OUT_RETURN5|next_state==OUT_BUY1|next_state==OUT_BUY2|next_state==OUT_BUY3|next_state==OUT_BUY4|next_state==OUT_DEPOSIT1|next_state==OUT_DEPOSIT2|next_state==OUT_CHECK1|next_state==OUT_CHECK2) begin
			inf.out_valid <= 1;
		end
		else begin
			inf.out_valid  <= 0;
		end
	end
end


always_comb begin
	case (item_t)
		2'd0   : price = 0;
		2'd1   : price = 300*item_num_t;
		2'd2   : price = 200*item_num_t;
		default: price = 100*item_num_t;
	endcase
end
always_comb begin
	case (user_level_b)
		2'd0   : begin
				 	delivery_fee = 10;
				 	user_exp_abb = 0;
				 	user_level_ab= 0;
				 end
		2'd1   : begin	
					delivery_fee = 30;
					if (user_exp_ab>=4000) begin
						user_level_ab = 0;
						user_exp_abb  = 0;
					end
					else  begin
						user_level_ab = 1;
						user_exp_abb  = user_exp_ab;
					end
				 end
		2'd2   : begin	
					delivery_fee = 50;
					if (user_exp_ab>=2500) begin
						user_level_ab = 1;
						user_exp_abb  = 0;
					end
					else  begin
						user_level_ab = 2;
						user_exp_abb  = user_exp_ab;
					end
				 end
		default: begin
					delivery_fee = 70;
					if (user_exp_ab>=1000) begin
						user_level_ab = 2;
						user_exp_abb  = 0;
					end
					else  begin
						user_level_ab = 3;
						user_exp_abb  = user_exp_ab;
					end
				 end
	endcase
end
assign total_fee = delivery_fee+price;
always_comb begin
	case (item_t)
		2'd0   : full = 0;
		2'd1   : full = ((inf.C_data_r[63:58]+item_num_t)>63)? 1:0;
		2'd2   : full = ((inf.C_data_r[57:52]+item_num_t)>63)? 1:0;
		default: full = ((inf.C_data_r[51:46]+item_num_t)>63)? 1:0;
	endcase
end
always_comb begin
	case (item_t)
		2'd0   : begin  lack = 0;
						stock_ab1 = 0; 
						stock_ab2 = 0;

						stocks_sell_ab=0; 
						stocks_user_ab=0;
						user_exp_ab   =0; 
				 end
		2'd1   : begin  lack = ((inf.C_data_r[63:58]<item_num_t))? 1:0;
						stock_ab1 = sell_stocks[17:12]-item_num_t;
						stock_ab2 = user_stocks[17:12]+item_num_t;

						stocks_sell_ab[17:0]    = {stock_ab1[5:0],sell_stocks[11:0]}; 
						stocks_user_ab[17:0]    = {stock_ab2[5:0],user_stocks[11:0]}; 
						user_exp_ab   			= user_exp + item_num_t*60;
				 end
		2'd2   : begin  lack = ((inf.C_data_r[57:52]<item_num_t))? 1:0;
						stock_ab1 = sell_stocks[11:6]-item_num_t;
						stock_ab2 = user_stocks[11:6]+item_num_t;

						stocks_sell_ab[17:0]    = {sell_stocks[17:12],stock_ab1[5:0],sell_stocks[5:0]}; 
						stocks_user_ab[17:0]    = {user_stocks[17:12],stock_ab2[5:0],user_stocks[5:0]}; 
						user_exp_ab   			= user_exp + item_num_t*40;
				 end
		default: begin  lack = ((inf.C_data_r[51:46]<item_num_t))? 1:0;
						stock_ab1 = sell_stocks[5:0]-item_num_t; 
						stock_ab2 = user_stocks[5:0]+item_num_t;

						stocks_sell_ab[17:0]    = {sell_stocks[17:6],stock_ab1[5:0]}; 
						stocks_user_ab[17:0]    = {user_stocks[17:6],stock_ab2[5:0]}; 
						user_exp_ab   			= user_exp + item_num_t*20;
				 end
	endcase
end
assign deposit_money = user_money+money_t;
assign user_money_ab = user_money_b - total_fee;
assign sell_money_ab = sell_money_b + price;
assign sell_money_abb= (sell_money_ab[16])? 65535: sell_money_ab;  
assign lg_stock    = inf.C_data_r[63:58];
assign md_stock    = inf.C_data_r[57:52];
assign small_stock = inf.C_data_r[51:46];

endmodule