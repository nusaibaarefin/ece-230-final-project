//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    wire [5:0] Next;      
    wire [5:0] Add;
    wire Wrap;   

    //Six d flip-flops for the 6-bit number
    dff zero(
        .d(Next[0]),
        .clk(clk),
        .rst(rst),
        .q(state[0])
    );

    dff one(
        .d(Next[1]),
        .clk(clk),
        .rst(rst),
        .q(state[1])
    );

    dff two(
        .d(Next[2]),
        .clk(clk),
        .rst(rst),
        .q(state[2])
    );

    dff three(
        .d(Next[3]),
        .clk(clk),
        .rst(rst),
        .q(state[3])
    );

    dff four(
        .d(Next[4]),
        .clk(clk),
        .rst(rst),
        .q(state[4])
    );

    dff five(
        .d(Next[5]),
        .clk(clk),
        .rst(rst),
        .q(state[5])
    );

   assign Add =  state + {5'b0, en}; // adds enable to the count
   assign Wrap = (state == 6'd59) && en; // detects 59 so it can wrap back to 0
   assign Next = Wrap ? 6'b0 : Add; //if wrapping, then the next value is 0, else it is the Add value

endmodule