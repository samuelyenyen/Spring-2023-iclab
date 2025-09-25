module CC(  in_s0,  in_s1,  in_s2,  in_s3,  in_s4,  in_s5,  in_s6,  opt,  a,  b,
            s_id0,  s_id1,  s_id2,  s_id3,  s_id4,  s_id5,  s_id6,  out);
input [3:0]in_s0, in_s1, in_s2, in_s3, in_s4, in_s5, in_s6; 
input [2:0]opt;input [1:0]a;input [2:0]b;
output reg [2:0] s_id0, s_id1, s_id2, s_id3, s_id4, s_id5, s_id6;
output [2:0] out; 
//==================================================================
// reg & wire
//==================================================================
wire [6:0] com_s0, com_s1, com_s2, com_s3, com_s4, com_s5, com_s6;
wire signed [4:0] s0_ex, s1_ex, s2_ex, s3_ex ,s4_ex ,s5_ex, s6_ex;
wire [2:0] s_out0, s_out1, s_out2, s_out3, s_out4, s_out5, s_out6;
reg signed [7:0] ad_s0_t, ad_s1_t, ad_s2_t, ad_s3_t, ad_s4_t, ad_s5_t, ad_s6_t;
wire signed [7:0] sum;
wire signed [4:0] avg;
wire signed [4:0] a_extend;
wire signed [4:0] ps;
wire signed [4:0] b_extend;
wire p0, p1, p2, p3, p4, p5, p6;
wire [2:0] psum;
//wire signed [7:0] temp1,temp2;
//==================================================================
// design
//==================================================================
assign com_s0 = {3'd0,in_s0[3:0]};
assign com_s1 = {3'd1,in_s1[3:0]};
assign com_s2 = {3'd2,in_s2[3:0]};
assign com_s3 = {3'd3,in_s3[3:0]};
assign com_s4 = {3'd4,in_s4[3:0]};
assign com_s5 = {3'd5,in_s5[3:0]};
assign com_s6 = {3'd6,in_s6[3:0]};

sorting my_sorting (.in0(com_s0), .in1(com_s1), .in2(com_s2), .in3(com_s3), .in4(com_s4), .in5(com_s5), .in6(com_s6), .op(opt),
                    .i0(s_out0), .i1(s_out1), .i2(s_out2), .i3(s_out3), .i4(s_out4), .i5(s_out5), .i6(s_out6));
always @(*) begin
    if(opt[1]) begin
        s_id0 = s_out6;
        s_id1 = s_out5;
        s_id2 = s_out4;
        s_id3 = s_out3;
        s_id4 = s_out2;
        s_id5 = s_out1;
        s_id6 = s_out0; end
    else begin
        s_id0 = s_out0;
        s_id1 = s_out1;
        s_id2 = s_out2;
        s_id3 = s_out3;
        s_id4 = s_out4;
        s_id5 = s_out5;
        s_id6 = s_out6; end
end

assign s0_ex = (opt[0])? {in_s0[3],in_s0}: {1'b0,in_s0};
assign s1_ex = (opt[0])? {in_s1[3],in_s1}: {1'b0,in_s1};
assign s2_ex = (opt[0])? {in_s2[3],in_s2}: {1'b0,in_s2};
assign s3_ex = (opt[0])? {in_s3[3],in_s3}: {1'b0,in_s3};
assign s4_ex = (opt[0])? {in_s4[3],in_s4}: {1'b0,in_s4};
assign s5_ex = (opt[0])? {in_s5[3],in_s5}: {1'b0,in_s5};
assign s6_ex = (opt[0])? {in_s6[3],in_s6}: {1'b0,in_s6};
assign sum = s0_ex+s1_ex+s2_ex+s3_ex+s4_ex+s5_ex+s6_ex;

//assign temp1 = {{3{sum[7]}},sum[7:3]};
//assign temp2 = {{6{sum[7]}},sum[7:6]};
//assign avg = temp1+temp2;
assign avg = sum/7;

assign a_extend = {3'b0,a};
assign b_extend = {2'b0,b};
assign ps = avg - a_extend;

always @(*) begin 
    case (a)
        2'b00 : begin
               ad_s0_t = s0_ex;
               ad_s1_t = s1_ex;
               ad_s2_t = s2_ex;
               ad_s3_t = s3_ex;
               ad_s4_t = s4_ex;
               ad_s5_t = s5_ex;
               ad_s6_t = s6_ex; end
        2'b01 : begin
               ad_s0_t = (s0_ex[4])? ((s0_ex[0]==1)? (s0_ex>>>1)+1: s0_ex>>>1): s0_ex+s0_ex;
               ad_s1_t = (s1_ex[4])? ((s1_ex[0]==1)? (s1_ex>>>1)+1: s1_ex>>>1): s1_ex+s1_ex;
               ad_s2_t = (s2_ex[4])? ((s2_ex[0]==1)? (s2_ex>>>1)+1: s2_ex>>>1): s2_ex+s2_ex;
               ad_s3_t = (s3_ex[4])? ((s3_ex[0]==1)? (s3_ex>>>1)+1: s3_ex>>>1): s3_ex+s3_ex;
               ad_s4_t = (s4_ex[4])? ((s4_ex[0]==1)? (s4_ex>>>1)+1: s4_ex>>>1): s4_ex+s4_ex;
               ad_s5_t = (s5_ex[4])? ((s5_ex[0]==1)? (s5_ex>>>1)+1: s5_ex>>>1): s5_ex+s5_ex;
               ad_s6_t = (s6_ex[4])? ((s6_ex[0]==1)? (s6_ex>>>1)+1: s6_ex>>>1): s6_ex+s6_ex; end
        2'b10 : begin
               ad_s0_t = (s0_ex[4])? ((s0_ex[2:0]==3'b100 | s0_ex[2:0]==3'b011 | s0_ex[2:0]==3'b101)? 8'b11111111: (s0_ex[2]==1'b0)? 8'b11111110: 8'd0): s0_ex+s0_ex+s0_ex;
               ad_s1_t = (s1_ex[4])? ((s1_ex[2:0]==3'b100 | s1_ex[2:0]==3'b011 | s1_ex[2:0]==3'b101)? 8'b11111111: (s1_ex[2]==1'b0)? 8'b11111110: 8'd0): s1_ex+s1_ex+s1_ex;
               ad_s2_t = (s2_ex[4])? ((s2_ex[2:0]==3'b100 | s2_ex[2:0]==3'b011 | s2_ex[2:0]==3'b101)? 8'b11111111: (s2_ex[2]==1'b0)? 8'b11111110: 8'd0): s2_ex+s2_ex+s2_ex;
               ad_s3_t = (s3_ex[4])? ((s3_ex[2:0]==3'b100 | s3_ex[2:0]==3'b011 | s3_ex[2:0]==3'b101)? 8'b11111111: (s3_ex[2]==1'b0)? 8'b11111110: 8'd0): s3_ex+s3_ex+s3_ex;
               ad_s4_t = (s4_ex[4])? ((s4_ex[2:0]==3'b100 | s4_ex[2:0]==3'b011 | s4_ex[2:0]==3'b101)? 8'b11111111: (s4_ex[2]==1'b0)? 8'b11111110: 8'd0): s4_ex+s4_ex+s4_ex;
               ad_s5_t = (s5_ex[4])? ((s5_ex[2:0]==3'b100 | s5_ex[2:0]==3'b011 | s5_ex[2:0]==3'b101)? 8'b11111111: (s5_ex[2]==1'b0)? 8'b11111110: 8'd0): s5_ex+s5_ex+s5_ex;
               ad_s6_t = (s6_ex[4])? ((s6_ex[2:0]==3'b100 | s6_ex[2:0]==3'b011 | s6_ex[2:0]==3'b101)? 8'b11111111: (s6_ex[2]==1'b0)? 8'b11111110: 8'd0): s6_ex+s6_ex+s6_ex; end    
        default : begin
               ad_s0_t = (s0_ex[4])? ((s0_ex[0]|s0_ex[1])? (s0_ex>>>2)+1: s0_ex>>>2) : s0_ex+s0_ex+s0_ex+s0_ex;
               ad_s1_t = (s1_ex[4])? ((s1_ex[0]|s1_ex[1])? (s1_ex>>>2)+1: s1_ex>>>2) : s1_ex+s1_ex+s1_ex+s1_ex;
               ad_s2_t = (s2_ex[4])? ((s2_ex[0]|s2_ex[1])? (s2_ex>>>2)+1: s2_ex>>>2) : s2_ex+s2_ex+s2_ex+s2_ex;
               ad_s3_t = (s3_ex[4])? ((s3_ex[0]|s3_ex[1])? (s3_ex>>>2)+1: s3_ex>>>2) : s3_ex+s3_ex+s3_ex+s3_ex;
               ad_s4_t = (s4_ex[4])? ((s4_ex[0]|s4_ex[1])? (s4_ex>>>2)+1: s4_ex>>>2) : s4_ex+s4_ex+s4_ex+s4_ex;
               ad_s5_t = (s5_ex[4])? ((s5_ex[0]|s5_ex[1])? (s5_ex>>>2)+1: s5_ex>>>2) : s5_ex+s5_ex+s5_ex+s5_ex;
               ad_s6_t = (s6_ex[4])? ((s6_ex[0]|s6_ex[1])? (s6_ex>>>2)+1: s6_ex>>>2) : s6_ex+s6_ex+s6_ex+s6_ex; end  
    endcase
end

assign p0 = ad_s0_t+b_extend>=ps; 
assign p1 = ad_s1_t+b_extend>=ps; 
assign p2 = ad_s2_t+b_extend>=ps; 
assign p3 = ad_s3_t+b_extend>=ps; 
assign p4 = ad_s4_t+b_extend>=ps; 
assign p5 = ad_s5_t+b_extend>=ps; 
assign p6 = ad_s6_t+b_extend>=ps; 
assign psum = p0+p1+p2+p3+p4+p5+p6;
assign out = (opt[2])? 7-psum: psum;

endmodule


module sorting (input [6:0] in0, in1, in2, in3, in4, in5, in6,
                input [2:0]      op,
               output [2:0] i0, i1, i2, i3, i4, i5, i6);

wire [6:0] w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14, w15, w16, w17, w18, w19, w20, w21, w22, w23, w24, w25, w26, w27, w28, w29, w30, w31, w32, w33, in7;
////////////////////////////////////////////////////////////
wire [6:0] out0, out1, out2, out3, out4, out5, out6;
//wire [3:0] v0, v1, v2, v3, v4, v5, v6;
assign i0 = out0[6:4];
assign i1 = out1[6:4];
assign i2 = out2[6:4];
assign i3 = out3[6:4];
assign i4 = out4[6:4];
assign i5 = out5[6:4];
assign i6 = out6[6:4];
//assign v0 = out0[3:0];
//assign v1 = out1[3:0];
//assign v2 = out2[3:0];
//assign v3 = out3[3:0];
//assign v4 = out4[3:0];
//assign v5 = out5[3:0];
//assign v6 = out6[3:0];
////////////////////////////////////////////////////////////
assign in7 = (op[0])? {3'b111,4'b0111}: {3'b111,4'd15};
assign out6 = w32;

comparator cp1 (.in0(in0), .in1(in1), .op(op), 
                .w1(w1), .w2(w2));
comparator cp2 (.in0(in2), .in1(in3), .op(op), 
                .w1(w3), .w2(w4));                
comparator cp3 (.in0(in4), .in1(in5), .op(op), 
                .w1(w5), .w2(w6));   
comparator cp4 (.in0(in6), .in1(in7), .op(op), 
                .w1(w7), .w2(w8));  
comparator cp5 (.in0(w1), .in1(w3), .op(op), 
                .w1(w10), .w2(w11));  
comparator cp6 (.in0(w2), .in1(w4), .op(op), 
                .w1(w12), .w2(w13));  
comparator cp7 (.in0(w5), .in1(w7), .op(op), 
                .w1(w14), .w2(w15));  
comparator cp8 (.in0(w6), .in1(w8), .op(op), 
                .w1(w16), .w2(w17));  
comparator cp9 (.in0(w11), .in1(w12), .op(op), 
                .w1(w18), .w2(w19));  
comparator cp10 (.in0(w15), .in1(w16), .op(op), 
                .w1(w20), .w2(w21));  
comparator cp11 (.in0(w10), .in1(w14), .op(op), 
                .w1(out0), .w2(w22));  
comparator cp12 (.in0(w19), .in1(w21), .op(op), 
                .w1(w23), .w2(w24));  
comparator cp13 (.in0(w18), .in1(w20), .op(op), 
                .w1(w25), .w2(w26));
comparator cp14 (.in0(w13), .in1(w17), .op(op), 
                .w1(w27), .w2(w33));  
comparator cp15 (.in0(w22), .in1(w23), .op(op), 
                .w1(w28), .w2(w29));  
comparator cp16 (.in0(w26), .in1(w27), .op(op), 
                .w1(w30), .w2(w31));
comparator cp17 (.in0(w28), .in1(w25), .op(op), 
                .w1(out1), .w2(out2));                   
comparator cp18 (.in0(w29), .in1(w30), .op(op), 
                .w1(out3), .w2(out4));                   
comparator cp19 (.in0(w24), .in1(w31), .op(op), 
                .w1(out5), .w2(w32));   

endmodule


module comparator (input [6:0] in0, in1,
                   input [2:0] op,
                   output reg [6:0] w1, w2);

always @(*) begin
    if(op[0])
        if(in0[3]>in1[3]) begin
            w1 = in0;
            w2 = in1; end
        else if (in0[3]<in1[3]) begin
            w1 = in1;
            w2 = in0; end
        else if (in0[2:0]>in1[2:0]) begin    
            w1 = in1;
            w2 = in0; end
        else if (in0[2:0]==in1[2:0]) begin
            if (in0[6:4]==7) begin
                w1 = in1;
                w2 = in0;
            end
            else if (in1[6:4]==7) begin
                w1 = in0;
                w2 = in1;
            end            
            else if (in0[6:4]>in1[6:4]) begin
                if (op[1]) begin
                    w1 = in0;
                    w2 = in1; end
                else begin
                    w1 = in1;
                    w2 = in0; end end
            else begin
                if (op[1]) begin
                    w1 = in1;
                    w2 = in0; end
                else begin
                    w1 = in0;
                    w2 = in1; end end end
        else begin
            w1 = in0;
            w2 = in1; end
    else begin
        if (in0[3:0]>in1[3:0]) begin
            w1 = in1;
            w2 = in0; end
        else if (in0[3:0]==in1[3:0]) begin
            if (in0[6:4]==7) begin
                w1 = in1;
                w2 = in0;
            end
            else if (in1[6:4]==7) begin
                w1 = in0;
                w2 = in1;
            end               
            else if (in0[6:4]>in1[6:4]) begin
                if (op[1]) begin
                    w1 = in0;
                    w2 = in1; end
                else begin
                    w1 = in1;
                    w2 = in0; end end
            else begin
                if (op[1]) begin
                    w1 = in1;
                    w2 = in0; end
                else begin
                    w1 = in0;
                    w2 = in1; end end end
        else begin
            w1 = in0;
            w2 = in1; end end
end

endmodule               
      
      