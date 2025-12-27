`timescale 1ns/1ps

module testbench;

    reg clk;
    reg [4:0] a,b;

    wire cout;
    wire [4:0] s;

    cla_5bit uut (.clk(clk), .a(a), .b(b), .s(s), .c_out(cout));

    initial begin

        clk = 0;
        forever #5 clk = ~clk;

    end

    initial begin

        $dumpfile("cla_5bit.vcd");
        $dumpvars(0, testbench);

        // ---- 10 TEST CASES ----
        
        a = 5'b00000; b = 5'b00000; #10;  // 0 + 0
        a = 5'b00001; b = 5'b00001; #10;  // 1 + 1
        a = 5'b00011; b = 5'b00101; #10;  // 3 + 5
        a = 5'b01111; b = 5'b00001; #10;  // 15 + 1
        a = 5'b11111; b = 5'b00001; #10;  // 31 + 1
        a = 5'b10101; b = 5'b01010; #10;  // 21 + 10
        a = 5'b01101; b = 5'b00111; #10;  // 13 + 7
        a = 5'b10000; b = 5'b10000; #10;  // 16 + 16
        a = 5'b11100; b = 5'b00111; #10;  // 28 + 7
        a = 5'b01010; b = 5'b01010; #10;  // 10 + 10

        #20;

        $finish;

    end



endmodule