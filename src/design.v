module simple_alu (
    input  [3:0] A,
    input  [3:0] B,
    input        op,
    output [4:0] Y
);

    // op = 0 → ADD
    // op = 1 → SUB
    assign Y = (op == 1'b0) ? (A + B) : (A - B);

endmodule
