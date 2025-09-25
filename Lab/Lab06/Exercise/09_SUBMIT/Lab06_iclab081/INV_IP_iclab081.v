//############################################################################
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//    (C) Copyright Optimum Application-Specific Integrated System Laboratory
//    All Right Reserved
//		Date		: 2023/03
//		Version		: v1.0
//   	File Name   : INV_IP.v
//   	Module Name : INV_IP
//++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
//############################################################################

module INV_IP #(parameter IP_WIDTH = 6) (
    // Input signals
    IN_1, IN_2,
    // Output signals
    OUT_INV
);

// ===============================================================
// Declaration
// ===============================================================
input  [IP_WIDTH-1:0] IN_1, IN_2;
output reg [IP_WIDTH-1:0] OUT_INV;


reg  [IP_WIDTH-1:0] prime, inv, a;
wire  signed [IP_WIDTH:0]   s_prime;
reg  [IP_WIDTH-1:0] divide_result [0:9];
reg  [IP_WIDTH-1:0] divide_result_t [0:9];
reg  [3:0]          times; 

assign s_prime[IP_WIDTH:0] = {prime [IP_WIDTH-1],prime [IP_WIDTH-1:0]};
always @ (*) begin
    if (IN_1 > IN_2) begin
        prime = IN_1;
        inv   = IN_2;
    end
    else begin
        prime = IN_2;
        inv   = IN_1;
    end
end

genvar i;
generate
for (i=0; i< 10; i=i+1) begin : loop_1
    wire [IP_WIDTH-1:0] div_out,div_in1,div_in2;
    if (i==0) begin
        assign div_out = (inv==0)? 0: prime%inv;
        assign div_in1 = prime;
        assign div_in2 = inv;
    end
    else begin
        assign div_out = (loop_1[i-1].div_out==0)? 0: (loop_1[i-1].div_in2)%(loop_1[i-1].div_out);
        assign div_in1 = loop_1[i-1].div_in2;
        assign div_in2 = loop_1[i-1].div_out;
    end
end
endgenerate
always @(*) begin
    divide_result_t[0] = loop_1[0].div_in1/loop_1[0].div_in2;
    divide_result_t[1] = loop_1[1].div_in1/loop_1[1].div_in2;
    divide_result_t[2] = loop_1[2].div_in1/loop_1[2].div_in2;
    divide_result_t[3] = loop_1[3].div_in1/loop_1[3].div_in2;
    divide_result_t[4] = loop_1[4].div_in1/loop_1[4].div_in2;
    divide_result_t[5] = loop_1[5].div_in1/loop_1[5].div_in2;
    divide_result_t[6] = loop_1[6].div_in1/loop_1[6].div_in2;
    divide_result_t[7] = loop_1[7].div_in1/loop_1[7].div_in2;
    divide_result_t[8] = loop_1[8].div_in1/loop_1[8].div_in2;
    divide_result_t[9] = loop_1[9].div_in1/loop_1[9].div_in2;
end
always @(*) begin
    if (loop_1[0].div_out==0) begin
        a = loop_1[0].div_in2;
        divide_result[0] = divide_result_t[0];
        divide_result[1] = 0;
        divide_result[2] = 0;
        divide_result[3] = 0;
        divide_result[4] = 0;
        divide_result[5] = 0;
        divide_result[6] = 0;
        divide_result[7] = 0;
        divide_result[8] = 0;
        divide_result[9] = 0;
        OUT_INV = (loop_2[1].t[IP_WIDTH])? loop_2[1].t+s_prime: loop_2[1].t;
    end
    else if (loop_1[1].div_out==0) begin
        a = loop_1[1].div_in2;
        divide_result[0] = divide_result_t[1];
        divide_result[1] = divide_result_t[0];
        divide_result[2] = 0;
        divide_result[3] = 0;
        divide_result[4] = 0;
        divide_result[5] = 0;
        divide_result[6] = 0;
        divide_result[7] = 0;
        divide_result[8] = 0;
        divide_result[9] = 0;
        OUT_INV = (loop_2[2].t[IP_WIDTH])? loop_2[2].t+s_prime: loop_2[2].t;
    end
    else if (loop_1[2].div_out==0)begin
        a = loop_1[2].div_in2;
        divide_result[0] = divide_result_t[2];
        divide_result[1] = divide_result_t[1];
        divide_result[2] = divide_result_t[0];
        divide_result[3] = 0;
        divide_result[4] = 0;
        divide_result[5] = 0;
        divide_result[6] = 0;
        divide_result[7] = 0;
        divide_result[8] = 0;
        divide_result[9] = 0;
        OUT_INV = (loop_2[3].t[IP_WIDTH])? loop_2[3].t+s_prime: loop_2[3].t;
    end
    else if (loop_1[3].div_out==0)begin
        a = loop_1[3].div_in2;
        divide_result[0] = divide_result_t[3];
        divide_result[1] = divide_result_t[2];
        divide_result[2] = divide_result_t[1];
        divide_result[3] = divide_result_t[0];
        divide_result[4] = 0;
        divide_result[5] = 0;
        divide_result[6] = 0;
        divide_result[7] = 0;
        divide_result[8] = 0;
        divide_result[9] = 0;
        OUT_INV = (loop_2[4].t[IP_WIDTH])? loop_2[4].t+s_prime: loop_2[4].t;
    end
    else if (loop_1[4].div_out==0)begin
        a = loop_1[4].div_in2;
        divide_result[0] = divide_result_t[4];
        divide_result[1] = divide_result_t[3];
        divide_result[2] = divide_result_t[2];
        divide_result[3] = divide_result_t[1];
        divide_result[4] = divide_result_t[0];
        divide_result[5] = 0;
        divide_result[6] = 0;
        divide_result[7] = 0;
        divide_result[8] = 0;
        divide_result[9] = 0;
        OUT_INV = (loop_2[5].t[IP_WIDTH])? loop_2[5].t+s_prime: loop_2[5].t;
    end
    else if (loop_1[5].div_out==0)begin
        a = loop_1[5].div_in2;
        divide_result[0] = divide_result_t[5];
        divide_result[1] = divide_result_t[4];
        divide_result[2] = divide_result_t[3];
        divide_result[3] = divide_result_t[2];
        divide_result[4] = divide_result_t[1];
        divide_result[5] = divide_result_t[0];
        divide_result[6] = 0;
        divide_result[7] = 0;
        divide_result[8] = 0;
        divide_result[9] = 0;
        OUT_INV = (loop_2[6].t[IP_WIDTH])? loop_2[6].t+s_prime: loop_2[6].t;
    end
    else if (loop_1[6].div_out==0)begin
        a = loop_1[6].div_in2;
        divide_result[0] = divide_result_t[6];
        divide_result[1] = divide_result_t[5];
        divide_result[2] = divide_result_t[4];
        divide_result[3] = divide_result_t[3];
        divide_result[4] = divide_result_t[2];
        divide_result[5] = divide_result_t[1];
        divide_result[6] = divide_result_t[0];
        divide_result[7] = 0;
        divide_result[8] = 0;
        divide_result[9] = 0;
        OUT_INV = (loop_2[7].t[IP_WIDTH])? loop_2[7].t+s_prime: loop_2[7].t;
    end
    else if (loop_1[7].div_out==0)begin
        a = loop_1[7].div_in2;
        divide_result[0] = divide_result_t[7];
        divide_result[1] = divide_result_t[6];
        divide_result[2] = divide_result_t[5];
        divide_result[3] = divide_result_t[4];
        divide_result[4] = divide_result_t[3];
        divide_result[5] = divide_result_t[2];
        divide_result[6] = divide_result_t[1];
        divide_result[7] = divide_result_t[0];
        divide_result[8] = 0;
        divide_result[9] = 0;
        OUT_INV = (loop_2[8].t[IP_WIDTH])? loop_2[8].t+s_prime: loop_2[8].t;
    end
    else if (loop_1[8].div_out==0)begin
        a = loop_1[8].div_in2;
        divide_result[0] = divide_result_t[8];
        divide_result[1] = divide_result_t[7];
        divide_result[2] = divide_result_t[6];
        divide_result[3] = divide_result_t[5];
        divide_result[4] = divide_result_t[4];
        divide_result[5] = divide_result_t[3];
        divide_result[6] = divide_result_t[2];
        divide_result[7] = divide_result_t[1];
        divide_result[8] = divide_result_t[0];
        divide_result[9] = 0;
        OUT_INV = (loop_2[9].t[IP_WIDTH])? loop_2[9].t+s_prime: loop_2[9].t;
    end
    else begin
        a = loop_1[9].div_in2;
        divide_result[0] = divide_result_t[9];
        divide_result[1] = divide_result_t[8];
        divide_result[2] = divide_result_t[7];
        divide_result[3] = divide_result_t[6];
        divide_result[4] = divide_result_t[5];
        divide_result[5] = divide_result_t[4];
        divide_result[6] = divide_result_t[3];
        divide_result[7] = divide_result_t[2];
        divide_result[8] = divide_result_t[1];
        divide_result[9] = divide_result_t[0];
        OUT_INV = (loop_2[10].t[IP_WIDTH])? loop_2[10].t+s_prime: loop_2[10].t;
    end
end

genvar j;
generate
for (j=0; j< 11; j=j+1) begin : loop_2
    wire signed [IP_WIDTH:0] d,s,t;
    if (j==0) begin
        assign d[IP_WIDTH:0] = {a[IP_WIDTH-1],a[IP_WIDTH-1:0]};
        assign s = 1;
        assign t = 0;
    end
    else begin
        assign d = loop_2[j-1].d;
        assign s = loop_2[j-1].t;
        assign t = loop_2[j-1].s - divide_result[j-1]*loop_2[j-1].t;
    end
end
endgenerate

endmodule