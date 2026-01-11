module regfile (
    input        clk,
    input        reset,

    // reading
    input  [1:0] ra1,   
    input  [1:0] ra2,   
    output [7:0] rd1,   
    output [7:0] rd2,   

    // writing
    input  [1:0] wa,    
    input  [7:0] wd,    
    input        we     
);

reg [7:0] regs [0:3];


//this is the temp simple seed for simulation only 
initial begin
    regs[0] = 8'd0;
    regs[1] = 8'd10;
    regs[2] = 8'd5;
    regs[3] = 8'd0;
end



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
