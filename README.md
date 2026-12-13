# verilog-basics
Small Verilog projects for learning digital design, from combinational logic to a UART transmitter, with self-checking testbenches and Yosys synthesis.

## goals
- Understand digital logic basics: gates, adders, flip-flops, clocks
- Write Verilog modules and verify them with testbenches
- Run logic synthesis with Yosys and report cell count and area

### Project structure
rtl/     Design source code (Verilog modules)
tb/      Testbenches that simulate and check each module
synth/   Yosys synthesis scripts and reports

#### Tools
All tools come from OSS CAD Suite:
- Yosys 0.71 (synthesis)
- Icarus Verilog <14.0> (simulation)
- GTKWave (waveform viewer)

##### How to run
Simulate the full adder:

```
iverilog -o fa_tb.vvp rtl/full_adder.v tb/full_adder_tb.v
vvp fa_tb.vvp
gtkwave full_adder.vcd
```

###### Roadmap
- [ ] 4-bit ALU
- [ ] 4-bit counter
- [ ] UART transmitter
- [ ] Yosys synthesis report