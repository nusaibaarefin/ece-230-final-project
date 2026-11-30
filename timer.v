//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);

    wire [5:0] Next;
    wire [5:0] Down;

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

    // Down counter logic
    assign Down[0] = ~state[0];
    assign Down[1] = state[1] ^ ~state[0];
    assign Down[2] = state[2] ^ (~state[0] & ~state[1]);
    assign Down[3] = state[3] ^ (~state[0] & ~state[1] & ~state[2]);
    assign Down[4] = state[4] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3]);
    assign Down[5] = state[5] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4]);

    // Load value or count down until 0
    assign Next = load ? load_value :
                  (en && state != 6'd0) ? Down : state;

endmodule