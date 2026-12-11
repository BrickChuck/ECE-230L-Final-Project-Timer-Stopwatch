//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               // Enables or Disables clock (VIA switch, 1 is continue, 0 is pause)
    input load,             // If load=1, load the counter with "load_value"
    input [5:0] load_value, // Value to load into counter register. Counter will then start counting from this value
    output [5:0] state      // 6-bits to represent the highest number 59
);

wire [5:0] sub_out;
wire [5:0] borrow;
wire [5:0] en_mux_out;
wire [5:0] next_value;

    
timersubtractor fs0 (.A(state[0]), .B(1'b1), .Bin(1'b0),      .Diff(sub_out[0]), .Bout(borrow[0])); //changing the code from the full adder to a full subtractor
timersubtractor fs1 (.A(state[1]), .B(1'b0), .Bin(borrow[0]), .Diff(sub_out[1]), .Bout(borrow[1]));
timersubtractor fs2 (.A(state[2]), .B(1'b0), .Bin(borrow[1]), .Diff(sub_out[2]), .Bout(borrow[2]));
timersubtractor fs3 (.A(state[3]), .B(1'b0), .Bin(borrow[2]), .Diff(sub_out[3]), .Bout(borrow[3]));
timersubtractor fs4 (.A(state[4]), .B(1'b0), .Bin(borrow[3]), .Diff(sub_out[4]), .Bout(borrow[4]));
timersubtractor fs5 (.A(state[5]), .B(1'b0), .Bin(borrow[4]), .Diff(sub_out[5]), .Bout(borrow[5]));

//assign sub_out = state - 6'b000001;

assign en_mux_out = (en && state != 6'b000000) ? sub_out : state; //I hope this is the right method as it works. 
                                                                  //This is using the hints with the 2 level mux as shown in the slides. 
assign next_value = load ? load_value : en_mux_out;

timerdf ff0 (
.D(next_value[0]), 
.clk(clk), 
.rst(rst), 
.Q(state[0])
);
timerdf ff1 (
.D(next_value[1]), 
.clk(clk),
.rst(rst),
.Q(state[1])
);
timerdf ff2 (
.D(next_value[2]), 
.clk(clk), 
.rst(rst), 
.Q(state[2])
);
timerdf ff3 (
.D(next_value[3]),
.clk(clk), 
.rst(rst), 
.Q(state[3])
);
timerdf ff4 (
.D(next_value[4]), 
.clk(clk), 
.rst(rst), 
.Q(state[4])
);
timerdf ff5 (
.D(next_value[5]),
.clk(clk), 
.rst(rst), 
.Q(state[5])
);

endmodule
