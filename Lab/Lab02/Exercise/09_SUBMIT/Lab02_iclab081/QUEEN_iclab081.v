module QUEEN(
    //Input Port
    clk,
    rst_n,

    in_valid,
    col,
    row,

    in_valid_num,
    in_num,

    out_valid,
    out,

    );

input               clk, rst_n, in_valid,in_valid_num;
input       [3:0]   col,row;
input       [2:0]   in_num;

output reg          out_valid;
output reg  [3:0]   out;

//==============================================//
//             Parameter and Integer            //
//==============================================//
parameter[2:0]  IDLE = 3'd0, STORE = 3'd1, COMB = 3'd2, PUT = 3'd3, RST1 = 3'd4, RST2 = 3'd5, RST3 = 3'd6, ANS = 3'd7;
integer i;
//==============================================//
//                 reg declaration              //
//==============================================//
reg[2:0]    current_state, next_state;
reg[11:0]   flags [0:11];
reg[3:0]    store_count;
reg[3:0]    pos [0:11];
reg[2:0]    in_num_r;
reg[11:0]   rows;
wire[4:0]   rac;
reg[11:0]   cross0, cross1, cross2, cross3, cross4, cross5, cross6, cross7, cross8, cross9, cross10, cross11;
reg[3:0]    idx_r, idx_c, idx_r_ori, idx_c_ori, idx_r_t, idx_c_t;
reg[1:0]    myself;
reg[3:0]    my_row, my_col;
wire[3:0]   my_num;
wire[11:0]  curr_col;
wire        given;
reg         given_r;
reg[3:0]    col_back [0:11];
reg[3:0]    row_back [0:11];
reg[3:0]    rst_count,rst_count1,out_count;
wire[11:0]  c_ok;
reg[3:0]    col_num;
wire        GG;
reg         meGG;
reg         dont;
wire        thanksgod;
reg[11:0]   in_map;
wire        back;
reg         back_r;
reg         queen_1,queen_2;
reg         backback;
wire		former,forformer;
wire[3:0]	sum;
wire		myself2;
//==============================================//
//            FSM State Declaration             //
//==============================================//
always@(*)begin
    case(current_state)
        IDLE: next_state = (in_valid)? STORE: IDLE;
        STORE: next_state = (store_count==my_num)? COMB: STORE;
        COMB:  next_state = PUT;
        PUT: next_state = (thanksgod)? ANS: (GG)? RST1: (idx_r==12)? RST3: (given_r==0)? STORE: PUT;
        RST3: next_state = RST1;
        RST1: next_state = (rst_count==12)? RST2: RST1;
        RST2: next_state = STORE;
        ANS:  next_state = (out_count==12)? IDLE: ANS;
        default: next_state = IDLE;
    endcase
end

always@(posedge clk or negedge rst_n) current_state <= (!rst_n)? IDLE: next_state;
//==============================================//
//                  Input Block                 //
//==============================================//
always@(posedge clk or negedge rst_n) meGG <= (!rst_n)? 0: (next_state==IDLE|next_state==RST2)? 0: (idx_r==12)? 1: meGG;
assign GG = ((pos[0]==15&flags[0]==4095)|(pos[1]==15&flags[1]==4095)|(pos[2]==15&flags[2]==4095)|(pos[3]==15&flags[3]==4095)|(pos[4]==15&flags[4]==4095)|(pos[5]==15&flags[5]==4095)|(pos[6]==15&flags[6]==4095)|(pos[7]==15&flags[7]==4095)|(pos[8]==15&flags[8]==4095)|(pos[9]==15&flags[9]==4095)|(pos[10]==15&flags[10]==4095)|(pos[11]==15&flags[11]==4095));
always @(*) begin
    if (myself==1) begin
        my_row = idx_r;
        my_col = idx_c;
    end
    else if (myself==2) begin
        my_row = row_back[store_count];
        my_col = col_back[store_count];     
    end
    else begin
        my_row = row;
        my_col = col;   
    end
end
assign my_num = (myself==1)? 1: (myself==2)? col_num-1: in_num_r;
always@(posedge clk or negedge rst_n) myself <= (!rst_n)? 0: (next_state==IDLE)? 0: (next_state==PUT)? 1:(next_state==RST1)? 2: myself;
always@(posedge clk or negedge rst_n) out <= (!rst_n)? 4'd0: (next_state==IDLE)? 4'd0: (next_state==ANS)? pos[out_count]: out;
always@(posedge clk or negedge rst_n) out_valid <= (!rst_n)? 4'd0: (next_state==IDLE)? 4'd0: (next_state==ANS)? 1: out_valid;
always@(posedge clk or negedge rst_n) out_count <= (!rst_n)? 4'd0: (next_state==ANS)? out_count+1: 4'd0;
always@(posedge clk or negedge rst_n) begin 
    if (!rst_n)
        for (i=0; i<12; i=i+1)
            flags[i] <= 12'd0;
    else if (next_state==IDLE|next_state==RST2)
        for (i=0; i<12; i=i+1)
            flags[i] <= 12'd0;
    else if (next_state==STORE)
        flags[my_col] <= 12'd4095;
    else if (next_state==COMB) begin
        flags[0] <=  rows|flags[0]|cross0;
        flags[1] <=  rows|flags[1]|cross1;
        flags[2] <=  rows|flags[2]|cross2;
        flags[3] <=  rows|flags[3]|cross3;
        flags[4] <=  rows|flags[4]|cross4;
        flags[5] <=  rows|flags[5]|cross5;
        flags[6] <=  rows|flags[6]|cross6;
        flags[7] <=  rows|flags[7]|cross7;
        flags[8] <=  rows|flags[8]|cross8;
        flags[9] <=  rows|flags[9]|cross9;
        flags[10] <= rows|flags[10]|cross10;
        flags[11] <= rows|flags[11]|cross11;        
    end
end
always@(posedge clk or negedge rst_n) begin
    if (!rst_n)
        in_map <= 12'd0;
    else if (next_state==IDLE)
        in_map <= 12'd0;
    else if (next_state==STORE&myself==0)
        in_map[col] <= 1;
end 
always@(posedge clk or negedge rst_n) store_count <= (!rst_n)? 0: (next_state==STORE)? store_count+1: 0;
always@(posedge clk or negedge rst_n) begin 
    if (!rst_n)
        for (i=0; i<12; i=i+1)
            pos[i] <= 4'd0;
    else if (next_state==IDLE|next_state==RST2)
        for (i=0; i<12; i=i+1)
            pos[i] <= 4'd15;
    else if (next_state==STORE)
        pos[my_col] <= my_row;
end
always@(posedge clk or negedge rst_n) in_num_r <= (!rst_n)? 0: (next_state==IDLE)? 0: (in_valid_num)? in_num: in_num_r;
always@(posedge clk or negedge rst_n) begin
    if (!rst_n)
        rows <= 12'd0;
    else if (next_state==IDLE|next_state==RST2)
        rows <= 12'd0;
    else if (next_state==STORE)
        rows[my_row] <= 1;
end
assign rac = my_row+my_col;
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross0 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row>=my_col)
            cross0[my_row-my_col] <= 1;
        if (rac<=11)
            cross0[rac] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross1 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+1>=my_col)
            cross1[my_row+1-my_col] <= 1;
        if (rac<=12)
            cross1[rac-1] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross2 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+2>=my_col)
            cross2[my_row+2-my_col] <= 1;
        if (rac<=13)
            cross2[rac-2] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross3 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+3>=my_col)
            cross3[my_row+3-my_col] <= 1;
        if (rac<=14)
            cross3[rac-3] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross4 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+4>=my_col)
            cross4[my_row+4-my_col] <= 1;
        if (rac<=15)
            cross4[rac-4] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross5 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+5>=my_col)
            cross5[my_row+5-my_col] <= 1;
        if (rac<=16)
            cross5[rac-5] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross6 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+6>=my_col)
            cross6[my_row+6-my_col] <= 1;
        if (rac<=17)
            cross6[rac-6] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross7 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+7>=my_col)
            cross7[my_row+7-my_col] <= 1;
        if (rac<=18)
            cross7[rac-7] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross8 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+8>=my_col)
            cross8[my_row+8-my_col] <= 1;
        if (rac<=19)
            cross8[rac-8] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross9 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+9>=my_col)
            cross9[my_row+9-my_col] <= 1;
        if (rac<=20)
            cross9[rac-9] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross10 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+10>=my_col)
            cross10[my_row+10-my_col] <= 1;
        if (rac<=21)
            cross10[rac-10] <= 1;
    end
end
always@(posedge clk) begin
    if (next_state==IDLE|next_state==RST2)
        cross11 <= 12'd0;
    else if (next_state==STORE) begin
        if (my_row+11>=my_col)
            cross11[my_row+11-my_col] <= 1;
        if (rac<=22)
            cross11[rac-11] <= 1;
    end
end
always@(posedge clk or negedge rst_n) begin
    if (!rst_n)
        idx_c <= 0;
    else if (next_state==IDLE)
        idx_c <= 4'd15;
    else if (next_state==PUT&GG==1)
        idx_c <= idx_c_ori;
    else if (next_state==COMB&myself==2)
        idx_c <= idx_c;
    else if (next_state==COMB)
        idx_c <= idx_c+1;
    else if (given==1) begin
        if(backback)
            idx_c <= idx_c-1;
        else
            idx_c <= idx_c+1;
    end
    else if (next_state==RST1&meGG==1&former) begin
        if (in_map[rst_count]==1)
            idx_c <= rst_count-1;
        else
            idx_c <= rst_count;
    end
end
assign myself2 = myself==2;
assign curr_col = flags[idx_c];
always@(posedge clk or negedge rst_n) begin
    if (!rst_n)
        idx_r <=0;
    else if (next_state==IDLE)
        idx_r <=0;
    else if (next_state==PUT) begin
        if (GG)
            idx_r <= idx_r_ori;     
        else if (given)
            idx_r <=0;
        else if (curr_col[0]==0 & (myself2==0|(myself2==1&idx_r<0)))
                idx_r <=0;
        else if (curr_col[1]==0 & (myself2==0|(myself2==1&idx_r<1)))
                idx_r <=1;
        else if (curr_col[2]==0 & (myself2==0|(myself2==1&idx_r<2)))
                idx_r <=2;
        else if (curr_col[3]==0 & (myself2==0|(myself2==1&idx_r<3)))
                idx_r <=3;
        else if (curr_col[4]==0 & (myself2==0|(myself2==1&idx_r<4)))
                idx_r <=4;
        else if (curr_col[5]==0 & (myself2==0|(myself2==1&idx_r<5)))
                idx_r <=5;
        else if (curr_col[6]==0 & (myself2==0|(myself2==1&idx_r<6)))
                idx_r <=6;          
        else if (curr_col[7]==0 & (myself2==0|(myself2==1&idx_r<7)))
                idx_r <=7;
        else if (curr_col[8]==0 & (myself2==0|(myself2==1&idx_r<8)))
                idx_r <=8;
        else if (curr_col[9]==0 & (myself2==0|(myself2==1&idx_r<9)))
                idx_r <=9;
        else if (curr_col[10]==0 & (myself2==0|(myself2==1&idx_r<10)))
                idx_r <=10;
        else if (curr_col[11]==0 & (myself2==0|(myself2==1&idx_r<11)))
                idx_r <=11;
        else
            idx_r <=12;
    end
    else if (next_state==COMB)
        idx_r <=  (myself2)? idx_r: 0;
    else if (next_state==RST1&meGG==1&former)
        idx_r <= (in_map[rst_count]==1)? pos[rst_count-1]: pos[rst_count];
end
assign former =  (idx_c_ori>=1)? (rst_count==idx_c_ori-1): 0;
assign forformer = (idx_c_ori>=2)? (rst_count==idx_c_ori-2): 0;

assign given = (next_state==PUT & in_map[idx_c]==1)? 1: 0;
always @(posedge clk or negedge rst_n) given_r <= (!rst_n)? 0: given;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        idx_c_ori <= 0;
        idx_r_ori <= 0;
    end
    else if(next_state==COMB & current_state==STORE) begin
        idx_c_ori <= idx_c;
        idx_r_ori <= idx_r;
    end
end
always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin
        for (i=0;i<12;i=i+1)
            col_back[i] <= 0;
            row_back[i] <= 0;
    end
    else if (next_state==RST1) begin
        if (dont==0) begin
            col_back[rst_count1] <= rst_count;
            row_back[rst_count1] <= pos[rst_count];
        end
    end
end
always @(posedge clk or negedge rst_n) rst_count <= (!rst_n)? 0: (next_state==RST1)? rst_count+1: 0;
always @(posedge clk or negedge rst_n) rst_count1 <= (!rst_n)? 0: (next_state==RST1)? ((dont)? rst_count1: rst_count1+1): 0;
always @(posedge clk or negedge rst_n) idx_c_t <= (!rst_n)? 0: (next_state==IDLE)? 0: (next_state==RST1)? idx_c_ori: idx_c_t;
always @(posedge clk or negedge rst_n) idx_r_t <= (!rst_n)? 0: (next_state==IDLE)? 0: (next_state==RST1)? idx_r_ori: idx_r_t;
always @(*) begin
    if (c_ok[rst_count]!=1)
        dont = 1;
    else if (meGG==1) begin
        if (back==0) begin
            if (former)
                dont = 1;
            else
                dont = 0;
        end
        else begin
            if (former)
                dont = 0;
            else if (forformer) begin
                if (queen_2)
                    dont = 0;
                else
                    dont = 1;
            end
            else
                dont = 0;
        end
    end
    else if (rst_count==idx_c_ori)
        dont = 1;
    else 
        dont = 0;
end
assign c_ok[0] = pos[0]!=15;
assign c_ok[1] = pos[1]!=15;
assign c_ok[2] = pos[2]!=15;
assign c_ok[3] = pos[3]!=15;
assign c_ok[4] = pos[4]!=15;
assign c_ok[5] = pos[5]!=15;
assign c_ok[6] = pos[6]!=15;
assign c_ok[7] = pos[7]!=15;
assign c_ok[8] = pos[8]!=15;
assign c_ok[9] = pos[9]!=15;
assign c_ok[10] = pos[10]!=15;
assign c_ok[11] = pos[11]!=15;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        col_num <=0;
    else if (next_state==RST2|next_state==COMB) begin
        if (queen_2)
            col_num <= sum+1;
        else
            col_num <= sum;
    end
end
assign sum = c_ok[0]+c_ok[1]+c_ok[2]+c_ok[3]+c_ok[4]+c_ok[5]+c_ok[6]+c_ok[7]+c_ok[8]+c_ok[9]+c_ok[10]+c_ok[11];
assign thanksgod = col_num==12;
assign back = (meGG==1 & in_map[idx_c_ori-1]==1);
always @(posedge clk or negedge rst_n) back_r <= (!rst_n)? 0: back;
always @(posedge clk or negedge rst_n) queen_1 <= (!rst_n)? 0: (next_state==STORE)? 0: (idx_c_ori==0)? queen_1: (next_state==RST1&back==1&in_map[idx_c_ori-1]==1)? 1: queen_1;
always @(posedge clk or negedge rst_n) queen_2 <= (!rst_n)? 0: (next_state==STORE)? 0: (idx_c_ori<=1)? queen_2: (next_state==RST1&back==1&in_map[idx_c_ori-2]==1)? 1: queen_2;
always @(posedge clk or negedge rst_n) backback <= (!rst_n)? 0: (next_state==RST3)? 0: (idx_c_ori<=1)? backback:(next_state==RST1&back==1&in_map[idx_c_ori-2]==1)? 1: backback;

endmodule 
