module datapathTB;

reg clk;
reg reset;

reg  [1:0] ra1, ra2;
reg  [1:0] wa;
reg        we;
reg  [2:0] alu_op;

wire [7:0] rd1, rd2;
wire [7:0] alu_result;
wire       zero;

datapath dut (
    .clk(clk),
    .reset(reset),
    .ra1(ra1),
    .ra2(ra2),
    .wa(wa),
    .we(we),
    .alu_op(alu_op),
    .rd1(rd1),
    .rd2(rd2),
    .alu_result(alu_result),
    .zero(zero)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("datapath.vcd");
    $dumpvars(0, datapathTB);

    clk = 0;
    reset = 0; // IMPORTANT: keep reset low so the regfile initial seed values don't get cleared

    ra1 = 0; ra2 = 0;
    wa  = 0; we  = 0;
    alu_op = 3'b000;

    #10;

    // "ADD R3, R1, R2"  -> R3 = 10 + 5 = 15 (0x0F)
    ra1 = 1; ra2 = 2; alu_op = 3'b000;
    wa = 3; we = 1;
    #10;
    we = 0;

    // Read back R3
    ra1 = 3; ra2 = 0;
    #20;

    $finish;
end

endmodule
