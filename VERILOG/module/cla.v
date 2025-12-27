// 5 bit CLA with gate keepers with Cin = 0

// CLA - Combinational

module cla_combinational (

    input [4:0] a,
    input [4:0] b,

    output [4:0] s,
    output c_out

);

    wire [5:1] c;
    wire [4:0] p;
    wire [4:0] g;

    assign p = a | b;
    assign g = a & b;

    assign c[1] = g[0];
    assign c[2] = g[1] | (p[1] & g[0]);
    assign c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]);
    assign c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]);
    assign c[5] = g[4] | (p[4] & g[3]) | (p[4] & p[3] & g[2]) | (p[4] & p[3] & p[2] & g[1]) | (p[4] & p[3] & p[2] & p[1] & g[0]);

    assign c_out = c[5];

    assign s[0] = a[0] ^ b[0];
    assign s[4:1] = a[4:1] ^ b[4:1] ^ c[4:1]; 


endmodule

// Gate Keeper flops

module d_Ff (
    
    input clk,
    input d,

    output reg q

);

    always @(posedge clk) begin
        q <= d;
    end
    
endmodule

// CLA - Combinational + Gate Keepers

module cla_5bit (

    input clk,
    input [4:0] a,
    input [4:0] b,

    output [4:0] s,
    output c_out

);

    wire [4:0] qa;
    wire [4:0] qb;
    wire [4:0] comb_s;
    wire qc_out;

    d_Ff block1_bit4a (.clk(clk), .d(a[4]), .q(qa[4]));
    d_Ff block1_bit3a (.clk(clk), .d(a[3]), .q(qa[3]));
    d_Ff block1_bit2a (.clk(clk), .d(a[2]), .q(qa[2]));
    d_Ff block1_bit1a (.clk(clk), .d(a[1]), .q(qa[1]));
    d_Ff block1_bit0a (.clk(clk), .d(a[0]), .q(qa[0]));

    d_Ff block1_bit4b (.clk(clk), .d(b[4]), .q(qb[4]));
    d_Ff block1_bit3b (.clk(clk), .d(b[3]), .q(qb[3]));
    d_Ff block1_bit2b (.clk(clk), .d(b[2]), .q(qb[2]));
    d_Ff block1_bit1b (.clk(clk), .d(b[1]), .q(qb[1]));
    d_Ff block1_bit0b (.clk(clk), .d(b[0]), .q(qb[0]));
    
    cla_combinational block2 (.a(qa), .b(qb), .s(comb_s), .c_out(qc_out));

    d_Ff block3_bitc (.clk(clk), .d(qc_out), .q(c_out));

    d_Ff block3_bit4s (.clk(clk), .d(comb_s[4]), .q(s[4]));
    d_Ff block3_bit3s (.clk(clk), .d(comb_s[3]), .q(s[3]));
    d_Ff block3_bit2s (.clk(clk), .d(comb_s[2]), .q(s[2]));
    d_Ff block3_bit1s (.clk(clk), .d(comb_s[1]), .q(s[1]));
    d_Ff block3_bit0s (.clk(clk), .d(comb_s[0]), .q(s[0]));

endmodule