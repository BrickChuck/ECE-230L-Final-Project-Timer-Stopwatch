//StopWatch: Modulo-60 Counter
/*module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
wire q0, q1, q2, q3, q4, q5;
wire D0, D1, D2, D3, D4, D5;
wire carry0, carry1, carry2, carry3, carry4, carry5;
wire creset;
wire atcount;
assign atcount=(q0)&(q1)&(~q2)&(q3)&(q4)&(q5);
assign creset=(rst)|(atcount);
assign state[0]=q0;
assign state[1]=q1;
assign state[2]=q2;
assign state[3]=q3;
assign state[4]=q4;
assign state[5]=q5;


full_adder add0(
.Cin(en),
.A(q0),
.B(1'b0),
.Y(D0),
.Cout(carry0)
);

Dflipm flip0(
.D(D0),
.clk(clk),
.rst(creset),
.Q(q0)
);

full_adder add1(
.Cin(carry0),
.A(q1),
.B(1'b0),
.Y(D1),
.Cout(carry1)
);

Dflipm flip1(
.D(D1),
.clk(clk),
.rst(creset),
.Q(q1)
);

full_adder add2(
.Cin(carry1),
.A(q2),
.B(1'b0),
.Y(D2),
.Cout(carry2)
);

Dflipm flip2(
.D(D2),
.clk(clk),
.rst(creset),
.Q(q2)
);

full_adder add3(
.Cin(carry2),
.A(q3),
.B(1'b0),
.Y(D3),
.Cout(carry3)
);

Dflipm flip3(
.D(D3),
.clk(clk),
.rst(creset),
.Q(q3)
);

full_adder add4(
.Cin(carry3),
.A(q4),
.B(1'b0),
.Y(D4),
.Cout(carry4)
);

Dflipm flip4(
.D(D4),
.clk(clk),
.rst(creset),
.Q(q4)
);

full_adder add5(
.Cin(carry4),
.A(q5),
.B(1'b0),
.Y(D5),
.Cout(carry5)
);

Dflipm flip5(
.D(D5),
.clk(clk),
.rst(creset),
.Q(q5)
);

   
endmodule
*/

//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
wire [5:0]q;
wire [5:0]sum;
wire [5:0]carry;
wire atcount;
wire [5:0] next;
assign atcount = q[0] & q[1] &(~q[2])& q[3] & q[4]& q[5];
assign state = q;
assign next = atcount ? 6'b000000 : sum;

full_adder add0(
.Cin(en),
.A(q[0]),
.B(1'b0),
.Y(sum[0]),
.Cout(carry[0])
);

Dflipm flip0(
.D(next[0]),
.clk(clk),
.rst(rst),
.Q(q[0])
);

full_adder add1(
.Cin(carry[0]),
.A(q[1]),
.B(1'b0),
.Y(sum[1]),
.Cout(carry[1])
);

Dflipm flip1(
.D(next[1]),
.clk(clk),
.rst(rst),
.Q(q[1])
);

full_adder add2(
.Cin(carry[1]),
.A(q[2]),
.B(1'b0),
.Y(sum[2]),
.Cout(carry[2])
);

Dflipm flip2(
.D(next[2]),
.clk(clk),
.rst(rst),
.Q(q[2])
);

full_adder add3(
.Cin(carry[2]),
.A(q[3]),
.B(1'b0),
.Y(sum[3]),
.Cout(carry[3])
);

Dflipm flip3(
.D(next[3]),
.clk(clk),
.rst(rst),
.Q(q[3])
);

full_adder add4(
.Cin(carry[3]),
.A(q[4]),
.B(1'b0),
.Y(sum[4]),
.Cout(carry[4])
);

Dflipm flip4(
.D(next[4]),
.clk(clk),
.rst(rst),
.Q(q[4])
);

full_adder add5(
.Cin(carry[4]),
.A(q[5]),
.B(1'b0),
.Y(sum[5]),
.Cout(carry[5])
);

Dflipm flip5(
.D(next[5]),
.clk(clk),
.rst(rst),
.Q(q[5])
);

   
endmodule



