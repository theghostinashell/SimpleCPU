module datapath (
    input        clk,
    input        reset,

    input  [1:0] ra1,
    input  [1:0] ra2,
    input  [1:0] wa,
    input        we,
    input  [2:0] alu_op,

    
    output [7:0] rd1,
    output [7:0] rd2,
    output [7:0] alu_result,
    output       zero
);

wire [7:0] reg_rd1;
wire [7:0] reg_rd2;

regfile rf (
    .clk(clk),
    .reset(reset),
    .ra1(ra1),
    .ra2(ra2),
    .rd1(reg_rd1),
    .rd2(reg_rd2),
    .wa(wa),
    .wd(alu_result),  //writing the alu result back
    .we(we)
);

alu u_alu (
    .a(reg_rd1),
    .b(reg_rd2),
    .alu_op(alu_op),
    .result(alu_result),
    .zero(zero)
);

 
assign rd1 = reg_rd1;
assign rd2 = reg_rd2;

endmodule
