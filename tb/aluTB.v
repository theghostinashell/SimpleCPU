module aluTB;

reg  [7:0] a, b;
reg  [2:0] alu_op;
wire [7:0] result;
wire zero;

alu dut (
    .a(a), .b(b),
    .alu_op(alu_op),
    .result(result),
    .zero(zero)
);

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, aluTB);

    a = 8'd10; 
    b = 8'd5;

    alu_op = 3'b000; #10; // add
    alu_op = 3'b001; #10; // sub
    alu_op = 3'b010; #10; // and
    alu_op = 3'b011; #10; // or

    $finish;
end

endmodule

