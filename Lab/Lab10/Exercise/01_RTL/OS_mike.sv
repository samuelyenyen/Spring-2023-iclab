module OS(input clk, INF.OS_inf inf);
import usertype::*;

//------------THIS IS THE REG AND WIRE I DECLARE----------------
User_id 		user_id, seller_id;
Item_num		item_num;
Money			deposit_money;				
Action 			current_action;
Item_id			item_id;
User_Level		user_level;
logic[7:0] 		addr_user, addr_seller;
logic[63:0]		user_info;
logic[63:0]		seller_info;
logic[3:0]		tmp_err_msg;
logic[16:0]		total_money;
logic[8:0]		return_flag[255:0];
logic[31:0]		tmp_out_info;
logic[63:0]		dram_data_trans;
logic[15:0]		money_spent;
logic[6:0]		deliver_fee;
logic[11:0]		exp_get;
logic[0:0]		up_grade, buy_exe_done;
logic[5:0]		left_small, left_large, left_medi, earn_large, earn_medi, earn_small;
logic[15:0]		left_money, earn_money;
logic[15:0]		returned_money_total;
logic[15:0]		returned_money_total_seller;
logic[0:0]		last_sad, from_user_check;
logic[2:0]		cnt_check;
//--------------------------------------------------------------


//------------THIS IS THE INTEGER I DECLARE----------------
integer i;


//THIS IS FINAL VERSION OF MY DESIGN





assign dram_data_trans = {inf.C_data_r[7:0], inf.C_data_r[15:8], inf.C_data_r[23:16], inf.C_data_r[31:24], inf.C_data_r[39:32], inf.C_data_r[47:40], inf.C_data_r[55:48], inf.C_data_r[63:56]};
assign user_level = user_info[45:44];
enum logic [4:0] {
	IDLE 						= 5'd0,
	WAIT_INPUT 					= 5'd1,
	SAME_USER   				= 5'd2,
	DIFF_USER   				= 5'd3,
	DIFF_BUY    				= 5'd4,
	SELLER_INFO 				= 5'd5,
	BUY_EXE     				= 5'd6,
	RENEW_RETURN_ARRAY_BUY_1 	= 5'd7,
	WRITE_BACK_USER   			= 5'd8,
	WRITE_BACK_SELLER  			= 5'd9,
	OUT 				   		= 5'd10,
	DIFF_DEPOSIT		   		= 5'd11,
	DEPOSIT_EXE 		   		= 5'd12,
	RENEW_RETURN_ARRAY_DEPOSIT 	= 5'd13,
	CHECK_SELLER			   	= 5'd14,
	RENEW_RETURN_ARRAY_CHECK   	= 5'd15,
	CHECK_SAME_USER			   	= 5'd16,
	CHECK_USER				   	= 5'd17,
	CHECK_RETURN_ARRAY_SAME    	= 5'd18,
	CHECK_RETURN_ARRAY_DIFF    	= 5'd19,
	GET_USER_INFO			   	= 5'd20,
	GET_SELLER_INFO			   	= 5'd21,
	RETURN_EXE				   	= 5'd22,
	RENEW_RETURN_ARRAY_RETURN  	= 5'd23,
	WAIT_WRITE_USER				= 5'd24,
	WAIT_SELLER					= 5'd25,
	RENEW_RETURN_ARRAY_BUY_2    = 5'd26,
	RENEW_RETURN_ARRAY_BUY_3	= 5'd27,
	WAIT_WRITE_SELLER			= 5'd28,
	WAIT_SELLER_RETURN			= 5'd29,
	CHECK_WHICH					= 5'd30,
	WAIT_CHECK					= 5'd31

} current_state, next_state;


//current_state
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) current_state <= IDLE;
	else current_state <= next_state;
end


//last_sad
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) last_sad <= 0;
	else begin
		if(inf.out_valid == 1 && inf.err_msg != No_Err)last_sad <= 1;
		else if(current_state == CHECK_SELLER)last_sad <= 1;
		else if (current_state == DIFF_USER) last_sad <= 0;
		else last_sad<= last_sad;

	end
end



//next_state
always_comb begin
	case(current_state)
		IDLE: next_state = WAIT_INPUT;
		//WAIT_INPUT: next_state = (inf.id_valid == 1 ) ? DIFF_USER : (inf.act_valid == 1 && last_sad == 1) ? DIFF_USER : (inf.act_valid == 1 && last_sad == 0) ? SAME_USER : WAIT_INPUT;
		WAIT_INPUT:begin
			if(inf.id_valid == 1) next_state = DIFF_USER;
			else if(inf.act_valid == 1 && inf.D.d_act[0] == Check) next_state = CHECK_WHICH;
			else if(inf.act_valid == 1 && last_sad == 1) next_state = DIFF_USER;
			else if(inf.act_valid == 1 && last_sad == 0) next_state = SAME_USER;
			else next_state = WAIT_INPUT;
		end
		
		CHECK_WHICH:begin
			if(cnt_check < 6 && inf.id_valid == 1) next_state = CHECK_SELLER;
			else if(cnt_check == 6) next_state = CHECK_USER;
			else next_state = CHECK_WHICH;
		end
		
		CHECK_USER: next_state = WAIT_CHECK;
		CHECK_SELLER: next_state = WAIT_CHECK;
		WAIT_CHECK:  next_state =(inf.C_out_valid == 1) ? OUT : WAIT_CHECK;
		
		SAME_USER:begin
			if(inf.amnt_valid) next_state = DEPOSIT_EXE;
			else if(inf.id_valid && current_action == Buy) next_state = SELLER_INFO;
			else if(inf.id_valid && current_action == Return) next_state = CHECK_RETURN_ARRAY_SAME;
			else next_state = SAME_USER;
		end
		DIFF_USER:begin
			if(current_action == Check) begin 
				if(cnt_check < 6 && inf.id_valid == 1) next_state = CHECK_SELLER;
				else if(cnt_check == 6) next_state = CHECK_USER;
				else next_state = DIFF_USER;
			
			end else begin
				if(inf.amnt_valid) next_state = DIFF_DEPOSIT;
				//else if(inf.act_valid && inf.D.d_act[0] == Check) next_state = CHECK_USER;
				else if(inf.id_valid && current_action == Buy) next_state = DIFF_BUY;
				else if(inf.id_valid && current_action == Return) next_state = CHECK_RETURN_ARRAY_DIFF;
				else next_state = DIFF_USER;
			end
		end
		
		CHECK_RETURN_ARRAY_SAME: next_state = (return_flag[user_id][8] == 0) ? OUT : GET_SELLER_INFO;
		CHECK_RETURN_ARRAY_DIFF: next_state = (return_flag[user_id][8] == 0) ? OUT : GET_USER_INFO;
		
		GET_USER_INFO: next_state = (inf.C_out_valid == 1) ? GET_SELLER_INFO : GET_USER_INFO;
		GET_SELLER_INFO: next_state = WAIT_SELLER_RETURN;
		WAIT_SELLER_RETURN: next_state = (inf.C_out_valid == 1) ? RETURN_EXE : WAIT_SELLER_RETURN;
		
		
		RETURN_EXE:begin
			if(user_info[7:0] != seller_id) next_state = OUT;
			else if(user_info[13:8] != item_num) next_state = OUT;
			else if(user_info[15:14] != item_id) next_state = OUT;
			else next_state = RENEW_RETURN_ARRAY_RETURN;
		
		end
		
		RENEW_RETURN_ARRAY_RETURN:next_state = WRITE_BACK_USER;
		
		
		
		DIFF_BUY: next_state = (inf.C_out_valid == 1) ? SELLER_INFO : DIFF_BUY;
		SELLER_INFO: next_state = WAIT_SELLER;
		WAIT_SELLER: next_state = (inf.C_out_valid == 1) ? BUY_EXE : WAIT_SELLER;
		
		BUY_EXE: next_state = (buy_exe_done == 1) ? RENEW_RETURN_ARRAY_BUY_1 : BUY_EXE;
		RENEW_RETURN_ARRAY_BUY_1:begin
			case(item_id)
				Large: next_state = (user_info[63:58] + item_num > 63) ? OUT : RENEW_RETURN_ARRAY_BUY_2;
				Medium: next_state = (user_info[57:52] + item_num > 63) ? OUT : RENEW_RETURN_ARRAY_BUY_2;
				Small: next_state = (user_info[51:46] + item_num > 63) ? OUT : RENEW_RETURN_ARRAY_BUY_2;
				default:next_state = RENEW_RETURN_ARRAY_BUY_2;
			endcase
		end
		
		RENEW_RETURN_ARRAY_BUY_3:begin
			if(user_info[31:16] < money_spent) next_state = OUT;
			else next_state = WRITE_BACK_USER;
		end
		
		RENEW_RETURN_ARRAY_BUY_2:begin
			case(item_id)
				Large: next_state = (seller_info[63:58] < item_num) ? OUT : RENEW_RETURN_ARRAY_BUY_3;
				Medium: next_state = (seller_info[57:52] < item_num) ? OUT : RENEW_RETURN_ARRAY_BUY_3;
				Small: next_state = (seller_info[51:46] < item_num) ? OUT : RENEW_RETURN_ARRAY_BUY_3;
				default:next_state = RENEW_RETURN_ARRAY_BUY_3;
			endcase
		
		
		
		end
		
		
		DIFF_DEPOSIT: next_state = (inf.C_out_valid == 1) ? DEPOSIT_EXE : DIFF_DEPOSIT;
		DEPOSIT_EXE: next_state = RENEW_RETURN_ARRAY_DEPOSIT;
		RENEW_RETURN_ARRAY_DEPOSIT: next_state = (total_money > 65535) ? OUT : WRITE_BACK_USER; 
		WRITE_BACK_USER:begin
			//if(current_action == Deposit) next_state = WAIT_WRITE_USER; 
			next_state = WAIT_WRITE_USER;
		end
		
		WAIT_WRITE_USER:begin
			if(current_action == Deposit && inf.C_out_valid == 1) next_state = OUT;
			else if((current_action == Buy || current_action == Return ) && inf.C_out_valid == 1)next_state = WRITE_BACK_SELLER;
			else next_state = WAIT_WRITE_USER;
		end
		
		WRITE_BACK_SELLER: next_state = WAIT_WRITE_SELLER;
		WAIT_WRITE_SELLER: next_state = (inf.C_out_valid == 1) ? OUT : WAIT_WRITE_SELLER;
		OUT: next_state = IDLE;


		
		default: next_state = IDLE;
	endcase
end

//cnt_check
always_ff@(posedge clk)begin
	if(current_state == IDLE)cnt_check <= 0;
	else if(current_state == CHECK_WHICH) cnt_check <= cnt_check + 1;
	else if(current_state == DIFF_USER && current_action == Check) cnt_check <= cnt_check + 1;
	else cnt_check <= 0;
end

//from_user_check
always_ff@(posedge clk)begin
	if(current_state == IDLE)from_user_check <= 0;
	else if(current_state == CHECK_USER) from_user_check <= 1;
	else from_user_check <= from_user_check;
end



//inf.err_msg
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) inf.err_msg <= No_Err;
	else if(current_state == OUT) inf.err_msg <= tmp_err_msg;
	else inf.err_msg <= No_Err;
end

//inf.complete
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) inf.complete <= 0;
	else if(current_state == OUT && tmp_err_msg == No_Err) inf.complete <= 1;
	else inf.complete <= 0;
end

//inf.out_valid
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) inf.out_valid <= 0;
	else if(current_state == OUT) inf.out_valid <= 1;
	else inf.out_valid <= 0;
end

//inf.out_info
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) inf.out_info <= 0;
	else if(current_state == OUT)begin
		if(tmp_err_msg != No_Err) inf.out_info <= 0;
		else inf.out_info <= tmp_out_info;
	end else inf.out_info <= 0;
end




//user_id
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) user_id <= 0;
	else if(current_state == WAIT_INPUT && inf.id_valid == 1) user_id <= inf.D.d_id[0];
	else if(current_state == CHECK_WHICH && next_state == CHECK_USER && inf.id_valid) user_id <= inf.D.d_id[0];
	else user_id <= user_id;
end

//seller_id
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) seller_id <= 0;
	else if( (current_state == DIFF_USER || current_state == SAME_USER) && inf.id_valid == 1) seller_id <= inf.D.d_id[0];
	else if(current_state == CHECK_WHICH && next_state == CHECK_SELLER && inf.id_valid) seller_id <= inf.D.d_id[0];
	else if(current_state == DIFF_USER && next_state == CHECK_SELLER && inf.id_valid) seller_id <= inf.D.d_id[0];
	else seller_id <= seller_id;
end

//deposit_money
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) deposit_money <= 0;
	else if(inf.amnt_valid == 1) deposit_money <= inf.D.d_money;
	//else deposit_money <= deposit_money;
end


//item_num
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) item_num <= 0;
	else if(inf.num_valid == 1) item_num <= inf.D.d_item_num[5:0];
	else item_num <= item_num;
end

//item_id
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) item_id <= 0;
	else if(inf.item_valid == 1) item_id <= inf.D.d_item[0];
	else item_id <= item_id;
end

//current_action
always_ff@(posedge clk)begin
	if(current_state == IDLE) current_action <= No_action;
	else if(inf.act_valid == 1) current_action <= inf.D.d_act[0];
	else current_action <= current_action;
end


//total_money
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) total_money <= 0;
	else if(current_state == DEPOSIT_EXE) total_money <= deposit_money + user_info[31:16];
	
end

logic[15:0] check, check_2;
logic[5:0]  check_3;
assign left_large = user_info[63:58] + item_num;
assign left_medi = user_info[57:52] + item_num;
assign left_small = user_info[51:46] + item_num;
assign left_money = user_info[31:16] - money_spent;
assign check = user_info[31:16];
assign check_2 = seller_info[31:16];
assign check_3 = user_info[57:52];
//user_info
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) user_info <= 0;
	else if(current_state == DIFF_DEPOSIT || current_state == DIFF_BUY || current_state == GET_USER_INFO) user_info <= dram_data_trans;
	//else if(current_state == DIFF_BUY) user_info <= dram_data_trans;
	else if(current_state == RENEW_RETURN_ARRAY_DEPOSIT && total_money <= 65535) user_info[31:16] <= total_money;
	else if(current_state == RENEW_RETURN_ARRAY_BUY_3 && next_state != OUT)begin
		if(up_grade == 1)begin
			case(item_id)
				Large: user_info <= {left_large, user_info[57:46], (user_info[45:44] - 2'd1), 12'd0, left_money, item_id, item_num, seller_id};
				Medium: user_info <= {user_info[63:58],left_medi, user_info[51:46], (user_info[45:44] - 2'd1), 12'd0, left_money, item_id, item_num, seller_id};
				Small: user_info <= {user_info[63:52],left_small, (user_info[45:44] - 2'd1), 12'd0, left_money, item_id, item_num, seller_id};
				default: user_info <= user_info;
			endcase
		end else begin
			case(item_id)
				Large: user_info <= {left_large, user_info[57:46], (user_info[45:44]), user_info[43:32] + exp_get, left_money, item_id, item_num, seller_id};
				Medium: user_info <= {user_info[63:58], left_medi, user_info[51:46], (user_info[45:44]), user_info[43:32] + exp_get, left_money, item_id, item_num, seller_id};
				Small: user_info <= {user_info[63:52],left_small, (user_info[45:44]), user_info[43:32] + exp_get, left_money, item_id, item_num, seller_id};
				default: user_info <= user_info;
			endcase
		end
	end //else if(current_state == GET_USER_INFO) user_info <= dram_data_trans;
	else if(current_state == RENEW_RETURN_ARRAY_RETURN && next_state != OUT)begin
		case(item_id)
			Large: user_info <= {(user_info[63:58] - item_num), user_info[57:32], returned_money_total, user_info[15:0]};
			Medium: user_info <= {user_info[63:58], (user_info[57:52] - item_num), user_info[51:32], returned_money_total, user_info[15:0]};
			Small: user_info <= {user_info[63:52], (user_info[51:46] - item_num), user_info[45:32], returned_money_total, user_info[15:0]};
			default: user_info <= user_info;
		endcase

	end
	else if(current_state == WAIT_CHECK && from_user_check == 1 && inf.C_out_valid == 1)  user_info <= dram_data_trans;
	
end


//returned_money_total
always_ff@(posedge clk)begin
	if(current_state == IDLE) returned_money_total <= 0;
	else begin
		if(current_state == RETURN_EXE && next_state != OUT)begin
			case(item_id)
				Large: returned_money_total <= (user_info[31:16] + (item_num * 300) > 65535) ? 16'd65535 : (user_info[31:16] + (item_num * 300));
				Medium: returned_money_total <= (user_info[31:16] + (item_num * 200) > 65535) ? 16'd65535 : (user_info[31:16] + (item_num * 200));
				Small: returned_money_total <= (user_info[31:16] + (item_num * 100) > 65535) ? 16'd65535 : (user_info[31:16] + (item_num * 100));
				default: returned_money_total <= 0;
			endcase
		end

	end
end



//returned_money_total_seller
always_ff@(posedge clk)begin
	if(current_state == IDLE) returned_money_total_seller <= 0;
	else begin
		if(current_state == RETURN_EXE && next_state != OUT)begin
			case(item_id)
				Large: returned_money_total_seller <= seller_info[31:16] - (item_num * 300);
				Medium: returned_money_total_seller <= seller_info[31:16] - (item_num * 200);
				Small: returned_money_total_seller <= seller_info[31:16] - (item_num * 100);
				default: returned_money_total_seller <= 0;
			endcase
		end

	end
end



assign earn_large = seller_info[63:58] - item_num;
assign earn_medi = seller_info[57:52] - item_num;
assign earn_small = seller_info[51:46] - item_num;
assign earn_money = ((seller_info[31:16] + money_spent - deliver_fee) >= 65535) ? 16'd65535 : (seller_info[31:16] + money_spent - deliver_fee);


//seller_info
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) seller_info <= 0;
	else begin
		if(current_state == WAIT_SELLER || current_state == WAIT_SELLER_RETURN) seller_info <= dram_data_trans;
		if(current_state == RENEW_RETURN_ARRAY_BUY_3 && next_state != OUT)begin
			case(item_id)
				Large: seller_info <= {earn_large, seller_info[57:32], earn_money, seller_info[15:0]};
				Medium: seller_info <= {seller_info[63:58], earn_medi, seller_info[51:32], earn_money, seller_info[15:0]};
				Small: seller_info <= {seller_info[63:52],earn_small, seller_info[45:32], earn_money, seller_info[15:0]};
				default: seller_info <= seller_info;
			endcase
		end //else if(current_state == WAIT_SELLER_RETURN) seller_info <= dram_data_trans;
		else if(current_state == RENEW_RETURN_ARRAY_RETURN)begin
			case(item_id)
				Large: seller_info <= {(seller_info[63:58] + item_num), seller_info[57:32], returned_money_total_seller, seller_info[15:0]};
				Medium: seller_info <= {seller_info[63:58], (seller_info[57:52] + item_num), seller_info[51:32], returned_money_total_seller, seller_info[15:0]};
				Small: seller_info <= {seller_info[63:52], (seller_info[51:46] + item_num), seller_info[45:32], returned_money_total_seller, seller_info[15:0]};
				default: seller_info <= seller_info;
			endcase
		
		end
	end
end

//money_spent
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) money_spent <= 0;
	else if(current_state == BUY_EXE)begin
		case(item_id)
			Large: money_spent <= 300*item_num + deliver_fee;
			Medium: money_spent <= 200*item_num + deliver_fee;
			Small: money_spent <= 100*item_num + deliver_fee;
			default:money_spent <= 0;
		endcase
	end
end


//deliver_fee
//assign deliver_fee = (user_level == Platinum) ? 7'd10 : (user_level == Gold) ? 7'd30 : (user_level == Silver) ? 7'd50 : 7'd70;
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) deliver_fee <= 0;
	else begin
		if(user_level == Platinum) deliver_fee <= 7'd10;
		else if(user_level == Gold) deliver_fee <= 7'd30;
		else if(user_level == Silver) deliver_fee <= 7'd50;
		else deliver_fee <= 7'd70;
	end
end




//exp_get
always_ff@(posedge clk)begin
	if(current_state == IDLE) exp_get <= 0;
	else if(current_state == BUY_EXE)begin
		if(user_level == Platinum) exp_get <= 0;
		else begin
			case(item_id)
				Large: exp_get <= item_num * 60;
				Medium: exp_get <= item_num * 40;
				Small: exp_get <= item_num * 20;
				default:exp_get <= 0;
			endcase
		end
	end
end


//up_grade
always_ff@(posedge clk)begin
	if(current_state == IDLE) up_grade <= 0;
	else if(current_state == BUY_EXE)begin
		case(user_level)
			Copper: if(exp_get + user_info[43:32] >= 1000) up_grade <= 1;
			Silver: if(exp_get + user_info[43:32] >= 2500) up_grade <= 1;
			Gold:   if(exp_get + user_info[43:32] >= 4000) up_grade <= 1;
			default:up_grade <= 0;
		endcase
	end
end

//buy_exe_done
always_ff@(posedge clk)begin
	if(current_state == IDLE) buy_exe_done <= 0;
	else if(current_state == BUY_EXE) buy_exe_done <= 1;
	else buy_exe_done <= 0;
end



//tmp_err_msg
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) tmp_err_msg <= No_Err;
	else if(current_state == RENEW_RETURN_ARRAY_DEPOSIT && total_money > 65535) tmp_err_msg <= Wallet_is_Full;
	else if(current_state == RENEW_RETURN_ARRAY_BUY_1)begin
		if(next_state == OUT) tmp_err_msg <= INV_Full;
		//else tmp_err_msg <= No_Err;
/* 		case(item_id)
			Large: if(user_info[63:58] + item_num > 63) tmp_err_msg <= INV_Full;
			Medium: if(user_info[57:52] + item_num > 63) tmp_err_msg <= INV_Full;
			Small: if(user_info[51:46] + item_num > 63) tmp_err_msg <= INV_Full;
			default:tmp_err_msg <= No_Err;
		endcase */
	end else if(current_state == RENEW_RETURN_ARRAY_BUY_2)begin
		if(next_state == OUT) tmp_err_msg <= INV_Not_Enough;
		//else tmp_err_msg <= No_Err;
/* 		case(item_id)
			Large: if(seller_info[63:58] < item_num) tmp_err_msg <= INV_Not_Enough;
			Medium: if(seller_info[57:52] < item_num) tmp_err_msg <= INV_Not_Enough;
			Small: if(seller_info[51:46] < item_num) tmp_err_msg <= INV_Not_Enough;
			default:tmp_err_msg <= No_Err;
		endcase */
	
	
	end else if(current_state == RENEW_RETURN_ARRAY_BUY_3)begin
		//if(user_info[31:16] < money_spent) tmp_err_msg <= Out_of_money;
		if(next_state == OUT) tmp_err_msg <= Out_of_money;
		//else tmp_err_msg <= No_Err;
	end 
	
	else if(current_state == CHECK_RETURN_ARRAY_SAME || current_state == CHECK_RETURN_ARRAY_DIFF)begin
		if(next_state == OUT) tmp_err_msg <= Wrong_act;
		//else tmp_err_msg <= No_Err;
	end
	
	else if(current_state == RETURN_EXE)begin
		if(user_info[7:0] != seller_id) tmp_err_msg <= Wrong_ID;
		else if(user_info[13:8] != item_num) tmp_err_msg <= Wrong_Num;
		else if(user_info[15:14] != item_id) tmp_err_msg <= Wrong_Item;
		//else tmp_err_msg <= No_Err;	
	end
	
	
	
	else tmp_err_msg <= No_Err;
end



//tmp_out_info
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) tmp_out_info <= No_Err;
	else if(current_state == RENEW_RETURN_ARRAY_DEPOSIT && total_money <= 65535) tmp_out_info <= {16'd0, total_money};
	else if(current_state == WRITE_BACK_USER && current_action == Buy) tmp_out_info <= {user_info};
	else if(current_state == WRITE_BACK_USER && current_action == Return) tmp_out_info <= {14'd0, user_info[63:46]};
	else if(from_user_check == 1 && current_state == WAIT_CHECK && inf.C_out_valid == 1) tmp_out_info <= {16'd0, dram_data_trans[31:16]};
	else if(from_user_check == 0 && current_state == WAIT_CHECK && inf.C_out_valid == 1) tmp_out_info <= {14'd0, dram_data_trans[63:46]};
end


//return_flag
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n)begin
		for(i=0;i<256;i=i+1)begin
			return_flag[i] <= 0;
		end
	end else begin
		if(current_state == RENEW_RETURN_ARRAY_DEPOSIT && next_state == WRITE_BACK_USER)begin
			for(i=0;i<256;i=i+1)begin
				if(i == user_id) return_flag[i][8] <= 0;
				else if(return_flag[i][7:0] == user_id) return_flag[i][8] <= 0;
			end
		end 
		
		else if(current_state == RENEW_RETURN_ARRAY_BUY_3 && next_state != OUT)begin
			for(i=0;i<256;i=i+1)begin
				if(i == user_id) return_flag[i] <= {1'b1, seller_id};
				else if(i == seller_id) return_flag[i][8] <= 0;
				else if(return_flag[i][7:0] == user_id || return_flag[i][7:0] == seller_id) return_flag[i][8] <= 0;
			end
		end
		
		else if(current_state == RENEW_RETURN_ARRAY_RETURN)begin
			for(i=0;i<256;i=i+1)begin
				if(i == seller_id || i == user_id) return_flag[i][8] <= 0;
				else if(return_flag[i][7:0] == user_id || return_flag[i][7:0] == seller_id) return_flag[i][8] <= 0;
			end
		end
		
		else if(current_state == WAIT_CHECK)begin
			for(i=0;i<256;i=i+1)begin
/* 				if(from_user_check == 1 &&  i == user_id) return_flag[i][8] <= 0;
				else if(from_user_check == 0)begin
					if(i == seller_id || i == user_id) return_flag[i][8] <= 0;
				end 
				
				
				
				else if(return_flag[i][7:0] == user_id || return_flag[i][7:0] == seller_id) return_flag[i][8] <= 0; */
				
				if(from_user_check == 1)begin
					if(i == user_id) return_flag[i][8] <= 0;
					else if(return_flag[i][7:0] == user_id) return_flag[i][8] <= 0;
					
				
				end else begin
					if(i == seller_id || i == user_id) return_flag[i][8] <= 0;
					else if(return_flag[i][7:0] == user_id || return_flag[i][7:0] == seller_id) return_flag[i][8] <= 0;
				
				end
				
			end
		end
	
	
	
	end
	
end





//-------------------------exchange message with bridge.sv------------------------
logic[0:0] control;
//control
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) control <= 0;
	else if(inf.C_in_valid == 1) control <= 1;
	else if(inf.C_out_valid == 1) control <= 0;
	else control <= control;
end 





//inf.C_in_valid
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) inf.C_in_valid <= 0;
	else if(inf.C_in_valid == 1) inf.C_in_valid <= 0;
	else if(current_state == DIFF_USER && (inf.id_valid || inf.amnt_valid) && current_action != Return) inf.C_in_valid <= 1;
	//else if(current_state == DIFF_USER && inf.amnt_valid) inf.C_in_valid <= 1;
	else if(current_state == WRITE_BACK_USER || current_state == WRITE_BACK_SELLER || current_state == CHECK_SELLER || current_state == CHECK_USER || current_state == SELLER_INFO || current_state == GET_SELLER_INFO) inf.C_in_valid <= 1;
	//else if(current_state == SELLER_INFO || current_state == GET_SELLER_INFO) inf.C_in_valid <= 1;
	else if(current_state == CHECK_RETURN_ARRAY_DIFF  && next_state != OUT ) inf.C_in_valid <= 1;
	//else if() inf.C_in_valid <= 1;
	else inf.C_in_valid <= 0;
	
end

//inf.C_r_wb
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) inf.C_r_wb <= 0;
	else if(current_state == WRITE_BACK_USER || current_state == WRITE_BACK_SELLER) inf.C_r_wb <= 0;
	else inf.C_r_wb <= 1;
	
end

//inf.C_addr
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) inf.C_addr <= 0;
	//else if(current_state == DIFF_USER) inf.C_addr <= addr_user;
	else if(current_state == WRITE_BACK_USER || current_state == CHECK_USER /* || current_state == CHECK_RETURN_ARRAY_DIFF */ || current_state == DIFF_USER ) inf.C_addr <= user_id;
	//else inf.C_addr <= seller_id;
	else if(current_state == SELLER_INFO  || current_state == GET_SELLER_INFO || current_state == WRITE_BACK_SELLER || current_state == CHECK_SELLER) inf.C_addr <= seller_id;
	//else inf.C_addr <= user_id;
	//else if(current_state == WRITE_BACK_SELLER || current_state == CHECK_SELLER) inf.C_addr <= addr_seller;
	//else if(current_state == CHECK_RETURN_ARRAY_DIFF ) inf.C_addr <= addr_user;
	
end


//inf.C_data_w
always_ff@(posedge clk or negedge inf.rst_n)begin
	if(!inf.rst_n) inf.C_data_w <= 0;
	else if(current_state == WRITE_BACK_USER) inf.C_data_w <= {user_info[7:0], user_info[15:8], user_info[23:16], user_info[31:24], user_info[39:32], user_info[47:40], user_info[55:48], user_info[63:56]};
	else if(current_state == WAIT_WRITE_SELLER) inf.C_data_w <= {seller_info[7:0], seller_info[15:8], seller_info[23:16], seller_info[31:24], seller_info[39:32], seller_info[47:40], seller_info[55:48], seller_info[63:56]};
end




//addr_user, addr_seller
//assign addr_user = 17'd65536 + user_id * 8;
assign addr_user = user_id;
assign addr_seller = seller_id;




endmodule