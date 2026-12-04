# Digital Stopwatch and Timer on Basys

## Lab Summary

In this project, we designed and implemented a digital stopwatch and
timer using Verilog on the Basys3 board. The stopwatch counts from 0
to 59 and wraps back to 0. The timer counts down from a user-defined
starting value and stops at 0. Both counters use D flip-flops and
support reset, run, and pause operations.

We connected both counters in the top module using the provided
clock divider and seven-segment display modules. We also implemented
the extra credit feature, where LED0 lights up when the timer
reaches 0 in timer mode.

## Board Controls

| Input | Function |
| --- | --- |
| btnC | Reset both counters |
| sw[0] | Select mode (0 = stopwatch, 1 = timer) |
| sw[1] | Run (1) or pause (0) |
| sw[2] | Load timer starting value |
| sw[15:10] | Set timer starting value in binary |

## Testing and Results

We tested our design using the provided testbench in Vivado.
All 9 out of 9 test cases passed successfully.
