`timescale 1ns/1ps
// Logical Right Barrel Shifter (8-bit)
module barrelShifter (
    input  [7:0] in,
    input  [2:0] shift,
    output reg [7:0] out
);

always @(*) begin
    out = in >> shift;
end

endmodule
