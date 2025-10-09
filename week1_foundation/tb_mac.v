// tb_mac_seq.v
`timescale 1ns/1ps

module tb_mac_seq;
    // Parameters
    parameter WIDTH = 8;

    // Test signals
    reg clk;
    reg rst;
    reg [WIDTH-1:0] a, b;
    wire [2*WIDTH-1:0] acc;

    // Instantiate the Unit Under Test (UUT)
    MAC #(WIDTH) uut (
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .acc(acc)
    );

    // Clock generation: toggle every 5ns → 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test procedure
    initial begin
        // Initialize inputs
        rst = 1;
        a = 0; b = 0;
        #10;              // hold reset for a while
        rst = 0;

        // Apply test vectors (1st cycle)
        a = 3; b = 2;     // acc = 0 + 3*2 = 6
        #10;

        // (2nd cycle)
        a = 4; b = 2;     // acc = 6 + 8 = 14
        #10;

        // (3rd cycle)
        a = 5; b = 3;     // acc = 14 + 15 = 29
        #10;

        // End simulation
        $finish;
    end

    // Monitor results
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_mac_seq);
        $monitor("Time=%0t | a=%d b=%d | acc=%d", $time, a, b, acc);
    end
endmodule
