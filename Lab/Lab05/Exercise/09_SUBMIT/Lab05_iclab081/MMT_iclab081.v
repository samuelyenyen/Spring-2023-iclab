module MMT(
// input signals
    clk,
    rst_n,
    in_valid,
	in_valid2,
    matrix,
	matrix_size,
    matrix_idx,
    mode,
	
// output signals
    out_valid,
    out_value
);
//---------------------------------------------------------------------
//   INPUT AND OUTPUT DECLARATION
//---------------------------------------------------------------------
input        clk, rst_n, in_valid, in_valid2;
input [7:0]  matrix;
input [1:0]  matrix_size,mode;
input [4:0]  matrix_idx;

output reg       	     out_valid;
output reg signed [49:0] out_value;
//---------------------------------------------------------------------
//   PARAMETER
//---------------------------------------------------------------------
parameter IDLE = 4'd0, STORE = 4'd1, WAIT = 4'd3, STORE2 = 4'd2, COMPUTE = 4'd4, LOAD_A = 4'd5, LOAD_B = 4'd6;
parameter COMAB_LOADC = 4'd7, COMABC_LOADA = 4'd8, OUT_ST = 4'd9, ADD = 4'd10, LOAD_B1 = 4'd11;
//---------------------------------------------------------------------
//   WIRE AND REG DECLARATION
//---------------------------------------------------------------------
reg  signed [127:0]			 	 w_data;
reg         [8:0]				 addr;
reg         				  	 w_r;
reg         [3:0] 				 next_state,curr_state;
reg         [3:0]				 input_counter1;
reg         [7:0]				 input_counter2;
reg         [1:0]				 input_counter3;
wire        [127:0]				 r_data;
reg         [4:0]				 matrix_num;
reg         [3:0]			     row_idx;
reg         [1:0]				 matrix_size_temp;
reg         [127:0]				 r_data_temp;
reg         [1:0]			 	 mode_temp;
reg         [4:0]				 first_matrix,second_matrix,third_matrix;
reg         [4:0]				 idx_A,idx_B;
reg         [3:0]				 idx_C,idx_C1,idx_B1;
reg         [3:0]				 wait_counter;
reg 		[127:0]				 B_temp;
reg  		[4:0]			 	 load_b1_counter;
reg 		[7:0]				 b_wire;

reg  signed [19:0]				 add_result;
reg  signed [7:0]				 mult_in1;
wire signed [19:0]				 mult_in2;
wire signed [27:0]				 mult_out;

reg  signed [7:0]				 mult1_in1,mult2_in1,mult3_in1,mult4_in1,mult5_in1,mult6_in1,mult7_in1,mult8_in1,mult9_in1,mult10_in1,mult11_in1,mult12_in1,mult13_in1,mult14_in1,mult15_in1,mult16_in1;
reg  signed [7:0]				 mult1_in2,mult2_in2,mult3_in2,mult4_in2,mult5_in2,mult6_in2,mult7_in2,mult8_in2,mult9_in2,mult10_in2,mult11_in2,mult12_in2,mult13_in2,mult14_in2,mult15_in2,mult16_in2;
reg  signed [15:0]				 mult1_out,mult2_out,mult3_out,mult4_out,mult5_out,mult6_out,mult7_out,mult8_out,mult9_out,mult10_out,mult11_out,mult12_out,mult13_out,mult14_out,mult15_out,mult16_out;
//---------------------------------------------------------------------
//   DESIGN
//---------------------------------------------------------------------
/////////////////////////////////////////////////////////////////////////////STATE MACHINE
always @(posedge clk or negedge rst_n) curr_state <= (!rst_n)? IDLE: next_state;
always @(*) begin
	case (curr_state)
		IDLE        : next_state = (in_valid) ?  STORE   : IDLE  ;
		STORE        : next_state = (!in_valid)?  WAIT    : STORE ;
		WAIT         : next_state = (in_valid2)?  STORE2  : WAIT  ; 
		STORE2       : next_state = (!in_valid2)? COMPUTE : STORE2;
		COMPUTE      : next_state = LOAD_A;
		LOAD_A       : next_state = (mode_temp==0)? LOAD_B1: LOAD_B;
		LOAD_B1		 : begin
					       case (matrix_size_temp) 
						       2'd0: next_state = (load_b1_counter==3)?  COMAB_LOADC: LOAD_B1;
						       2'd1: next_state = (load_b1_counter==5)?  COMAB_LOADC: LOAD_B1;
						       2'd2: next_state = (load_b1_counter==9)?  COMAB_LOADC: LOAD_B1;
						       2'd3: next_state = (load_b1_counter==17)? COMAB_LOADC: LOAD_B1;
						   endcase
					   end
		LOAD_B       : next_state = COMAB_LOADC;
		COMAB_LOADC  : next_state = ADD;
		ADD 		 : next_state = COMABC_LOADA;
		COMABC_LOADA : begin
					       case (matrix_size_temp) 
						       2'd0: next_state = (idx_B==2)?  ((idx_A==2)?  OUT_ST: LOAD_A): ((mode_temp==0)? LOAD_B1: LOAD_B);
						       2'd1: next_state = (idx_B==4)?  ((idx_A==4)?  OUT_ST: LOAD_A): ((mode_temp==0)? LOAD_B1: LOAD_B);
						       2'd2: next_state = (idx_B==8)?  ((idx_A==8)?  OUT_ST: LOAD_A): ((mode_temp==0)? LOAD_B1: LOAD_B);
						       2'd3: next_state = (idx_B==16)? ((idx_A==16)? OUT_ST: LOAD_A): ((mode_temp==0)? LOAD_B1: LOAD_B);
						   endcase
					   end
		OUT_ST       : next_state = (wait_counter==9)? IDLE: WAIT;		
		default      : next_state = IDLE;
	endcase 
end
/////////////////////////////////////////////////////////////////////////////STORE INPUT
always @(posedge clk) begin
	if (in_valid) begin
		if (curr_state==0) 
			input_counter1 <= input_counter1+1;
		else begin
			case (matrix_size_temp)
				2'd0: input_counter1 <= (input_counter1==1) ? 0: input_counter1+1;
				2'd1: input_counter1 <= (input_counter1==3) ? 0: input_counter1+1;
				2'd2: input_counter1 <= (input_counter1==7) ? 0: input_counter1+1;
				2'd3: input_counter1 <= (input_counter1==15)? 0: input_counter1+1;
			endcase
		end
	end 
	else begin 
		input_counter1 <= 0;
	end
end
always @(posedge clk) begin
	if (next_state==IDLE)
		row_idx <= 0;
	else if (in_valid==1 & curr_state!=0) begin
		case (matrix_size_temp)
			2'd0: row_idx <= (input_counter1==1) ? ((row_idx==1) ? 0: row_idx+1): row_idx;
			2'd1: row_idx <= (input_counter1==3) ? ((row_idx==3) ? 0: row_idx+1): row_idx;
			2'd2: row_idx <= (input_counter1==7) ? ((row_idx==7) ? 0: row_idx+1): row_idx;
			2'd3: row_idx <= (input_counter1==15)? ((row_idx==15)? 0: row_idx+1): row_idx;
		endcase
	end
end
always @(posedge clk) begin
	if (in_valid) begin
		if (curr_state==0) 
			input_counter2 <= input_counter2+1;
		else begin
			case (matrix_size_temp)
				2'd0: input_counter2 <= (input_counter2==3)  ? 0: input_counter2+1;
				2'd1: input_counter2 <= (input_counter2==15) ? 0: input_counter2+1;
				2'd2: input_counter2 <= (input_counter2==63) ? 0: input_counter2+1;
				2'd3: input_counter2 <= (input_counter2==255)? 0: input_counter2+1;
			endcase
		end
	end 
	else begin 
		input_counter2 <= 0;
	end
end

always @(posedge clk) matrix_size_temp <= (next_state==IDLE)? 0: (curr_state==IDLE&in_valid==1)? matrix_size: matrix_size_temp;
always @(posedge clk) begin
	if (next_state==IDLE)
		matrix_num <= 0;
	else if (in_valid==1 & curr_state!=0) begin
		case (matrix_size_temp)
			2'd0: matrix_num <= (input_counter2==3)  ? matrix_num+1: matrix_num;
			2'd1: matrix_num <= (input_counter2==15) ? matrix_num+1: matrix_num;
			2'd2: matrix_num <= (input_counter2==63) ? matrix_num+1: matrix_num;
			2'd3: matrix_num <= (input_counter2==255)? matrix_num+1: matrix_num;
		endcase
	end
end
always @(posedge clk) begin
	if (next_state==IDLE)
		w_data <= 128'd0;
	else if (in_valid) begin
		case (input_counter1)
			4'd0:  w_data[7:0]     <= matrix[7:0];
			4'd1:  w_data[15:8]    <= matrix[7:0];
			4'd2:  w_data[23:16]   <= matrix[7:0];
			4'd3:  w_data[31:24]   <= matrix[7:0];
			4'd4:  w_data[39:32]   <= matrix[7:0];
			4'd5:  w_data[47:40]   <= matrix[7:0];
			4'd6:  w_data[55:48]   <= matrix[7:0];
			4'd7:  w_data[63:56]   <= matrix[7:0];
			4'd8:  w_data[71:64]   <= matrix[7:0];
			4'd9:  w_data[79:72]   <= matrix[7:0];
			4'd10: w_data[87:80]   <= matrix[7:0];
			4'd11: w_data[95:88]   <= matrix[7:0];
			4'd12: w_data[103:96]  <= matrix[7:0];
			4'd13: w_data[111:104] <= matrix[7:0];
			4'd14: w_data[119:112] <= matrix[7:0];
			4'd15: w_data[127:120] <= matrix[7:0];
		endcase
	end
	else if (next_state==WAIT)
		w_data <= 128'd0;
	else if (curr_state==COMABC_LOADA)
		w_data <= mult_out+w_data;
end
assign mult_out = mult_in1*mult_in2;
assign mult_in2 = add_result;
always @(*) begin
	case (idx_C1)
		5'd0:  mult_in1 = r_data[7:0]    ;
		5'd1:  mult_in1 = r_data[15:8]   ;
		5'd2:  mult_in1 = r_data[23:16]  ;
		5'd3:  mult_in1 = r_data[31:24]  ;
		5'd4:  mult_in1 = r_data[39:32]  ;
		5'd5:  mult_in1 = r_data[47:40]  ;
		5'd6:  mult_in1 = r_data[55:48]  ;
		5'd7:  mult_in1 = r_data[63:56]  ;
		5'd8:  mult_in1 = r_data[71:64]  ;
		5'd9:  mult_in1 = r_data[79:72]  ;
		5'd10: mult_in1 = r_data[87:80]  ;
		5'd11: mult_in1 = r_data[95:88]  ;
		5'd12: mult_in1 = r_data[103:96] ;
		5'd13: mult_in1 = r_data[111:104];
		5'd14: mult_in1 = r_data[119:112];
		5'd15: mult_in1 = r_data[127:120];
	endcase
end
/////////////////////////////////////////////////////////////////////////////my_SRAM
my_SRAM my_SRAM(.A(addr),.D(w_data),.CLK(clk),.CEN(1'd0),.WEN(w_r),.OEN(1'd0),.Q(r_data));
/////////////////////////////////////////////////////////////////////////////SRAM_CONTROL
always @(posedge clk) begin
	if (next_state==IDLE) begin
		addr <= 0;
	end
	else if (in_valid) begin
		addr <= matrix_num*16+row_idx;
	end
	else if (next_state==LOAD_A|next_state==COMABC_LOADA) begin
		addr <= idx_A+16*first_matrix;
	end
	else if (next_state==LOAD_B) begin
		addr <= idx_B+16*second_matrix;
	end
	else if (next_state==LOAD_B1) begin
		addr <= load_b1_counter+16*second_matrix;
	end	
	else if (next_state==COMAB_LOADC) begin
		addr <= idx_C+16*third_matrix;
	end	
end
always @(posedge clk) begin
	if (in_valid) begin
		case (matrix_size_temp)
			2'd0: w_r <= (input_counter1==1) ? 0: 1;
			2'd1: w_r <= (input_counter1==3) ? 0: 1;
			2'd2: w_r <= (input_counter1==7) ? 0: 1;
			2'd3: w_r <= (input_counter1==15)? 0: 1;
		endcase
	end
	else begin
		w_r <= 1;
	end
end
/////////////////////////////////////////////////////////////////////////////CAL tr
always @(posedge clk) mode_temp <= (in_valid2==1&curr_state==WAIT)? mode: mode_temp;
always @(posedge clk) input_counter3 <= (next_state==STORE2)? input_counter3+1: 0;  
always @(posedge clk) begin
	if (in_valid2==1&input_counter3==0)
		first_matrix <= matrix_idx;
	else if (input_counter3==3)
		first_matrix <= (mode_temp==3)? second_matrix: (mode_temp==1)? third_matrix: first_matrix;
end
always @(posedge clk) begin
	if (in_valid2==1&input_counter3==1)
		second_matrix <= matrix_idx;
	else if (input_counter3==3)
		second_matrix <= (mode_temp==3)? third_matrix: (mode_temp==1)? first_matrix: second_matrix;	
end
always @(posedge clk) begin
	if (in_valid2==1&input_counter3==2)
		third_matrix <= matrix_idx;
	else if (input_counter3==3)
		third_matrix <= (mode_temp==3)? first_matrix: (mode_temp==1)? second_matrix: third_matrix;
end
always @(posedge clk)  begin
	if (next_state==STORE2)
		idx_A <= 0;
	else if (next_state==COMABC_LOADA) begin
		case (matrix_size_temp) 
	       2'd0: idx_A <= (idx_B==1)?  idx_A+1: idx_A;
	       2'd1: idx_A <= (idx_B==3)?  idx_A+1: idx_A;
	       2'd2: idx_A <= (idx_B==7)?  idx_A+1: idx_A;
	       2'd3: idx_A <= (idx_B==15)? idx_A+1: idx_A;
	    endcase
	end
end
always @(posedge clk) idx_B <= (next_state==LOAD_A)? 0: (curr_state==COMAB_LOADC)? idx_B+1: idx_B;
always @(posedge clk) wait_counter <= (next_state==IDLE)? 0: (curr_state==OUT_ST&next_state==WAIT)? wait_counter+1: wait_counter;
always @(posedge clk) idx_C <= (curr_state==COMABC_LOADA&(next_state==LOAD_B|next_state==LOAD_B1))? idx_C+1: (next_state==LOAD_A)? 0: idx_C;
always @(posedge clk) idx_C1<= (curr_state==COMABC_LOADA&next_state==LOAD_A)? idx_C1+1: (next_state==COMPUTE)? 0: idx_C1;
always @(posedge clk) idx_B1<= (next_state==LOAD_A)? 0: (next_state==LOAD_B1&curr_state==COMABC_LOADA)? idx_B1+1: idx_B1;
always @(posedge clk) r_data_temp <= (curr_state==LOAD_B1&load_b1_counter!=1)? r_data_temp: r_data;
/////////////////////////////////////////////////////////////////////////////MATRIX MULT
always @(posedge clk) begin
	if (curr_state==ADD) begin
		add_result <= mult1_out+mult2_out+mult3_out+mult4_out+mult5_out+mult6_out+mult7_out+mult8_out+mult9_out+mult10_out+mult11_out+mult12_out+mult13_out+mult14_out+mult15_out+mult16_out;
	end
end


always @(posedge clk) begin
	if (curr_state==COMAB_LOADC) begin
		mult1_out  <=  mult1_in1 *  mult1_in2;
		mult2_out  <=  mult2_in1 *  mult2_in2;
		mult3_out  <=  mult3_in1 *  mult3_in2;
		mult4_out  <=  mult4_in1 *  mult4_in2;
		mult5_out  <=  mult5_in1 *  mult5_in2;
		mult6_out  <=  mult6_in1 *  mult6_in2;
		mult7_out  <=  mult7_in1 *  mult7_in2;
		mult8_out  <=  mult8_in1 *  mult8_in2;
		mult9_out  <=  mult9_in1 *  mult9_in2;
		mult10_out <= mult10_in1 * mult10_in2;
		mult11_out <= mult11_in1 * mult11_in2;
		mult12_out <= mult12_in1 * mult12_in2;
		mult13_out <= mult13_in1 * mult13_in2;
		mult14_out <= mult14_in1 * mult14_in2;
		mult15_out <= mult15_in1 * mult15_in2;
		mult16_out <= mult16_in1 * mult16_in2;
	end
end
always @(*) begin
	mult1_in1  = r_data_temp[7:0]    ;
	mult2_in1  = r_data_temp[15:8]   ;
	mult3_in1  = r_data_temp[23:16]  ;
	mult4_in1  = r_data_temp[31:24]  ;
	mult5_in1  = r_data_temp[39:32]  ;
	mult6_in1  = r_data_temp[47:40]  ;
	mult7_in1  = r_data_temp[55:48]  ;
	mult8_in1  = r_data_temp[63:56]  ;
	mult9_in1  = r_data_temp[71:64]  ;
	mult10_in1 = r_data_temp[79:72]  ;
	mult11_in1 = r_data_temp[87:80]  ;
	mult12_in1 = r_data_temp[95:88]  ;
	mult13_in1 = r_data_temp[103:96] ;
	mult14_in1 = r_data_temp[111:104];
	mult15_in1 = r_data_temp[119:112];
	mult16_in1 = r_data_temp[127:120];
end
always @(*) begin
	mult1_in2  = (mode_temp==0)? B_temp[7:0]    : r_data[7:0]    ;
	mult2_in2  = (mode_temp==0)? B_temp[15:8]   : r_data[15:8]   ;
	mult3_in2  = (mode_temp==0)? B_temp[23:16]  : r_data[23:16]  ;
	mult4_in2  = (mode_temp==0)? B_temp[31:24]  : r_data[31:24]  ;
	mult5_in2  = (mode_temp==0)? B_temp[39:32]  : r_data[39:32]  ;
	mult6_in2  = (mode_temp==0)? B_temp[47:40]  : r_data[47:40]  ;
	mult7_in2  = (mode_temp==0)? B_temp[55:48]  : r_data[55:48]  ;
	mult8_in2  = (mode_temp==0)? B_temp[63:56]  : r_data[63:56]  ;
	mult9_in2  = (mode_temp==0)? B_temp[71:64]  : r_data[71:64]  ;
	mult10_in2 = (mode_temp==0)? B_temp[79:72]  : r_data[79:72]  ;
	mult11_in2 = (mode_temp==0)? B_temp[87:80]  : r_data[87:80]  ;
	mult12_in2 = (mode_temp==0)? B_temp[95:88]  : r_data[95:88]  ;
	mult13_in2 = (mode_temp==0)? B_temp[103:96] : r_data[103:96] ;
	mult14_in2 = (mode_temp==0)? B_temp[111:104]: r_data[111:104];
	mult15_in2 = (mode_temp==0)? B_temp[119:112]: r_data[119:112];
	mult16_in2 = (mode_temp==0)? B_temp[127:120]: r_data[127:120];
end
always @(posedge clk) load_b1_counter <= (next_state==LOAD_B1)? load_b1_counter+1: 0;
always @(posedge clk) begin
	if (next_state==WAIT) begin
		B_temp <= 128'd0;
	end
	else if (curr_state==LOAD_B1) begin
		case (load_b1_counter)
			5'd2:  B_temp[7:0]    <= b_wire;
			5'd3:  B_temp[15:8]   <= b_wire;
			5'd4:  B_temp[23:16]  <= b_wire;
			5'd5:  B_temp[31:24]  <= b_wire;
			5'd6:  B_temp[39:32]  <= b_wire;
			5'd7:  B_temp[47:40]  <= b_wire;
			5'd8:  B_temp[55:48]  <= b_wire;
			5'd9:  B_temp[63:56]  <= b_wire;
			5'd10: B_temp[71:64]  <= b_wire;
			5'd11: B_temp[79:72]  <= b_wire;
			5'd12: B_temp[87:80]  <= b_wire;
			5'd13: B_temp[95:88]  <= b_wire;
			5'd14: B_temp[103:96] <= b_wire;
			5'd15: B_temp[111:104]<= b_wire;
			5'd16: B_temp[119:112]<= b_wire;
			5'd17: B_temp[127:120]<= b_wire;
		endcase
	end
end
always @(*) begin
	case (idx_B1)
		5'd0:  b_wire = r_data[7:0]    ;
		5'd1:  b_wire = r_data[15:8]   ;
		5'd2:  b_wire = r_data[23:16]  ;
		5'd3:  b_wire = r_data[31:24]  ;
		5'd4:  b_wire = r_data[39:32]  ;
		5'd5:  b_wire = r_data[47:40]  ;
		5'd6:  b_wire = r_data[55:48]  ;
		5'd7:  b_wire = r_data[63:56]  ;
		5'd8:  b_wire = r_data[71:64]  ;
		5'd9:  b_wire = r_data[79:72]  ;
		5'd10: b_wire = r_data[87:80]  ;
		5'd11: b_wire = r_data[95:88]  ;
		5'd12: b_wire = r_data[103:96] ;
		5'd13: b_wire = r_data[111:104];
		5'd14: b_wire = r_data[119:112];
		5'd15: b_wire = r_data[127:120];
	endcase
end
/////////////////////////////////////////////////////////////////////////////OUTPUT
always @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		out_valid <= 0;
	end
	else if (curr_state==OUT_ST) begin
		out_valid <= 1;
	end
	else begin
		out_valid <= 0;
	end
end
always @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		out_value <= 50'd0;
	end
	else if (curr_state==OUT_ST) begin
		out_value[49:0] <= {w_data[127],w_data[48:0]};
	end
	else begin
		out_value <= 50'd0;
	end
end


endmodule
