# Digital Stopwatch and Timer on Basys

## Lab Summary

In this project, we designed a digital stopwatch and timer using Verilog on the Basys3 board. The stopwatch counts from 0 to 59 and wraps back to 0. The timer counts down from a user-defined value and stops at 0. Both counters use D flip-flops and support reset, run, and pause operations.

We connected both counters in the top module using the provided clock divider and seven-segment display modules.

## Board Controls

| Input | Function |
| --- | --- |
| btnC | Reset both counters |
| sw[0] | Select stopwatch or timer |
| sw[1] | Run or pause |
| sw[2] | Load timer value |
| sw[15:10] | Set timer starting value |
