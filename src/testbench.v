`timescale 1ns/1ps

module tb_simple_alu;

    reg  [3:0] A;
    reg  [3:0] B;
    reg        op;
    wire [4:0] Y;

    // Hubungkan testbench dengan RTL
    simple_alu dut (
        .A(A),
        .B(B),
        .op(op),
        .Y(Y)
    );

    initial begin

        // Membuat file VCD
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_simple_alu);

        // Test 1: ADD
        A = 5;
        B = 3;
        op = 0;

        #10;

        // Test 2: ADD
        A = 7;
        B = 2;
        op = 0;

        #10;

        // Test 3: SUB
        A = 9;
        B = 4;
        op = 1;

        #10;

        // Test 4: SUB
        A = 6;
        B = 5;
        op = 1;

        #10;

        $finish;
    end

endmodule
