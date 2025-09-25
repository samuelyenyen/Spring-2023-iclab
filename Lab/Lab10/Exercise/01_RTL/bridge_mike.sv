module bridge(input clk, INF.bridge_inf inf);
//THIS IS FINAL VERSION OF MY DESIGN
enum logic [2:0] {
	IDLE			= 3'd0,
	WAIT_IN 		= 3'd1,
	READ_ADDR 		= 3'd2,
	WRITE_ADDR 		= 3'd3,
	READ_DATA		= 3'd4,
	WRITE_DATA 		= 3'd5,
	WAIT_BVALID		= 3'd6,
	OUT 			= 3'd7

} current_state, next_state;


logic[16:0] real_addr;
logic[0:0] action_read;
logic[63:0] tmp_out_read, tmp_write_data;
assign real_addr = (inf.C_addr * 8) + 17'b10000000000000000;


//next_state
always_comb begin
	case (current_state)
		IDLE: next_state = WAIT_IN;
		WAIT_IN:begin
			if(inf.C_in_valid == 1)begin
				if(inf.C_r_wb == 1) next_state = READ_ADDR;
				else next_state = WRITE_ADDR;
			end else next_state = WAIT_IN;
		end
		READ_ADDR: next_state = (inf.AR_READY == 1) ? READ_DATA : READ_ADDR;
		READ_DATA: next_state = (inf.R_VALID == 1) ? OUT : READ_DATA;
		OUT: next_state = WAIT_IN;
		
		
		WRITE_ADDR: next_state = (inf.AW_READY == 1) ? WRITE_DATA : WRITE_ADDR;
		WRITE_DATA: next_state = (inf.W_READY == 1) ? WAIT_BVALID : WRITE_DATA;
		WAIT_BVALID:next_state = (inf.B_VALID == 1) ? OUT : WAIT_BVALID;
		
		default	 : next_state = IDLE; 
	endcase
end

//current_state
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) current_state <= IDLE;
	else current_state <= next_state;
end

//---------------READ_SECTION--------------------READ_SECTION-----------------READ_SECTION-----------------------READ_SECTION-----------

//AR_ADDR
always_ff @(posedge clk or negedge inf.rst_n) begin
	if(!inf.rst_n) inf.AR_ADDR <= 0;
	else if(/* current_state == WAIT_IN && */ next_state == READ_ADDR) inf.AR_ADDR <= real_addr;
	else inf.AR_ADDR <= 0;
end




//AR_VALID
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.AR_VALID <= 0;
	else if(next_state == READ_ADDR) inf.AR_VALID <= 1;
	else inf.AR_VALID <= 0;
end


//R_READY
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.R_READY <= 0;
	else if(current_state == READ_DATA && next_state != OUT) inf.R_READY <= 1;
	else inf.R_READY <= 0;
end


//C_out_valid
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.C_out_valid <= 0;
	else if(next_state == OUT) inf.C_out_valid <= 1;
	else inf.C_out_valid <= 0;
end


//C_data_r
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.C_data_r <= 0;
	else if(next_state == OUT && action_read == 1) inf.C_data_r <= inf.R_DATA;
	else inf.C_data_r <= 0;
end

//tmp_out_read
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) tmp_out_read <= 0;
	else if(current_state == READ_DATA && inf.R_VALID == 1) tmp_out_read <= inf.R_DATA;
	else tmp_out_read <= tmp_out_read;
end


//action_read
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) action_read <= 0;
	else if(current_state == WAIT_IN) action_read <= 0;
	else if(current_state == READ_ADDR) action_read <= 1;
	else action_read <= action_read;
end






//---------------WRITE_SECTION--------------------WRITE_SECTION-----------------WRITE_SECTION-----------------------WRITE_SECTION-----------


//AW_ADDR
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.AW_ADDR <= 0;
	else if(next_state == WRITE_ADDR) inf.AW_ADDR <= real_addr;
	else inf.AW_ADDR <= 0;
end

//AW_VALID
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.AW_VALID <= 0;
	else if(next_state == WRITE_ADDR) inf.AW_VALID <= 1;
	else inf.AW_VALID <= 0;
end


//W_VALID
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.W_VALID <= 0;
	else if(next_state == WRITE_DATA ) inf.W_VALID <= 1;
	else inf.W_VALID <= 0;
end


//W_DATA
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.W_DATA <= 0;
	else if(next_state == WRITE_DATA ) inf.W_DATA <= inf.C_data_w;
	else inf.W_DATA <= 0;
end

//tmp_write_data
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) tmp_write_data <= 0;
	else if(current_state == WAIT_IN && next_state == WRITE_ADDR) tmp_write_data <= inf.C_data_w;
	else tmp_write_data <= tmp_write_data;
end


//B_READY
always_ff @(posedge clk or negedge inf.rst_n) begin
	if (!inf.rst_n) inf.B_READY <= 0;
	else if(next_state == WRITE_DATA || next_state == WAIT_BVALID) inf.B_READY <= 1;
	else inf.B_READY <= 0;
end



endmodule