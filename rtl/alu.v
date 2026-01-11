module alu (
    input  [7:0] a,
    input  [7:0] b,
    input  [2:0] alu_op,
    output reg [7:0] result,
    output zero
);

always @(*) begin
    case (alu_op)
        3'b000: result = a + b;   // add
        3'b001: result = a - b;   // sub
        3'b010: result = a & b;   // and
        3'b011: result = a | b;   // or
        default: result = 8'b0;
    endcase
end

assign zero = (result == 8'b0);

endmodule
