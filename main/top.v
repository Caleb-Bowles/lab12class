module top
(
    input sw,
    input btnC,
    input btnU,
    output [9:0] led
);

wire off;
wire w;
wire onehotz;
wire stateA, stateB, stateC, stateD, stateE;
wire nextA, nextB, nextC, nextD, nextE;

assign nextB = ~w & stateA | ~w & stateE | ~w & stateD;
assign nextC = ~w & stateB | ~w & stateC;
assign nextD = w & stateA | w & stateC | w & stateB;
assign nextE = w & stateD | w & stateE;
assign onehotz = stateC | stateE;
assign led[0] = onehotz;
assign sw = w;
assign led[2] = stateA;
assign led[3] = stateB;
assign led[4] = stateC;
assign led[5] = stateD;
assign led[6] = stateE;

D_flip_flop A
(
    .Default(1'b1),
    .D(off),
    .clock(btnC),
    .reset(btnU),
    .Q(stateA),
    .Qnot()
);

D_flip_flop B 
(
    .Default(1'b0),
    .D(nextB),
    .clock(btnC),
    .reset(btnU),
    .Q(stateB),
    .Qnot()
);

D_flip_flop C 
(
    .Default(1'b0),
    .D(nextC),
    .clock(btnC),
    .reset(btnU),
    .Q(stateC),
    .Qnot()
);

D_flip_flop D 
(
    .Default(1'b0),
    .D(nextD),
    .clock(btnC),
    .reset(btnU),
    .Q(stateD),
    .Qnot()
);

D_flip_flop E 
(
    .Default(1'b0),
    .D(nextE),
    .clock(btnC),
    .reset(btnU),
    .Q(stateE),
    .Qnot()
);

wire [2:0] n;
wire [2:0] s;
wire binaryz;
assign n[0] = ~w & ~s[0] & ~s[1] | ~s[0] & w & ~s[2] | s[0] & ~w & s[1] | w & ~s[2] & ~s[1];
assign n[1] = ~s[0] & s[1] | s[0] & ~s[1] | ~s[0] & w & ~s[2];
assign n[2] = s[0] & w & s[1] | w & s[2];    
assign binaryz = ~s[2] & s[1] & ~s[0] | s[2] & ~s[1] & ~s[0];
assign led[1] = binaryz;
assign led[7] = s[0];
assign led[8] = s[1];
assign led[9] = s[2];

D_flip_flop zero
(
    .Default(1'b0),
    .D(n[0]),
    .clock(btnC),
    .reset(btnU),
    .Q(s[0]),
    .Qnot()
);

D_flip_flop one
(
    .Default(1'b0),
    .D(n[1]),
    .clock(btnC),
    .reset(btnU),
    .Q(s[1]),
    .Qnot()
);

D_flip_flop two
(
    .Default(1'b0),
    .D(n[2]),
    .clock(btnC),
    .reset(btnU), 
    .Q(s[2]),
    .Qnot()
);

endmodule
