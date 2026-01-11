module regfileTB;

reg clk;
reg reset;

reg  [1:0] ra1, ra2;
wire [7:0] rd1, rd2;

reg  [1:0] wa;
reg  [7:0] wd;
reg        we;

regfile dut (
    .clk(clk),
    .reset(reset),
    .ra1(ra1), .ra2(ra2),
    .rd1(rd1), .rd2(rd2),
    .wa(wa), .wd(wd), .we(we)
);

always #5 clk = ~clk;

initial begin
    $dumpfile("regfile.vcd");
    $dumpvars(0, regfileTB);

    clk = 0;
    reset = 1;
    we = 0;

    ra1 = 0; ra2 = 1;
    wa  = 0; wd  = 8'h00;

    #12;
    reset = 0;

    // Write 0xAA into R2
    wa = 2; wd = 8'hAA; we = 1;
    #10;
    we = 0;

    // Write 0x55 into R1
    wa = 1; wd = 8'h55; we = 1;
    #10;
    we = 0;

    // Read back
    ra1 = 2; ra2 = 1;
    #20;

    $finish;
end

endmodule
