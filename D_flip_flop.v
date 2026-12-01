module D_flip_flop
(
    input D,
    input clock,
    input Default,
    input reset,
    output reg Q,
    output Qnot
);

assign Qnot = ~Q;

initial begin
Q <= Default;
end

always @(posedge clock) begin
if (reset) begin
Q <= Default;
end
else
Q <= D;
end

endmodule