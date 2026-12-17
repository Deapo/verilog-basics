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

Run the self-checking ALU test (1280 cases):

```
iverilog -o alu_sc.vvp rtl/full_adder.v rtl/ripple_adder_4.v rtl/alu_4bit.v tb/alu_4bit_selfcheck_tb.v
vvp alu_sc.vvp
```
Expected output: `PASS 1280/1280`

Run the counter:
```
iverilog -o cnt_tb.vvp rtl/counter_4bit.v tb/counter_4bit_tb.v
vvp cnt_tb.vvp
gtkwave counter_4bit.vcd
```

###### Roadmap
- [x] 4-bit ALU
- [x] 4-bit counter
- [ ] UART transmitter
- [ ] Yosys synthesis report