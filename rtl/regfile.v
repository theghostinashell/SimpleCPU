module regfile (
    input        clk,
    input        reset,

    input  [1:0] ra1,   // read address 1
    input  [1:0] ra2,   // read address 2
    output [7:0] rd1,   // read data 1
    output [7:0] rd2,   // read data 2

    input  [1:0] wa,    // write address
    input  [7:0] wd,    // write data
    input        we     // write enable
);

reg [7:0] regs [0:3];

assign rd1 = regs[ra1];
assign rd2 = regs[ra2];

integer i;
always @(posedge clk) begin
    if (reset) begin
        for (i = 0; i < 4; i = i + 1)
            regs[i] <= 8'b0;
    end else if (we) begin
        regs[wa] <= wd;
    end
end

endmodule
