# 8-bit ALU Design and Verification

## Overview
A fully functional 8-bit Arithmetic Logic Unit (ALU) implemented in Verilog HDL, supporting 16 arithmetic and logical operations with RTL-level implementation targeting ASIC flow.

## Features
- 16 operations: ADD, SUB, AND, OR, XOR, NOT, SHL, SHR, NAND, NOR, XNOR, INC, DEC, MUL, CMP, PASS
- Status flags: Carry, Zero, Overflow
- Optimized critical path — 10–15% propagation delay reduction through gate-level restructuring
- 100% functional coverage via 50+ directed and corner-case test vectors

## Tools Used
| Tool | Purpose |
|------|---------|
| ModelSim | RTL simulation & functional verification |
| GTKWave | Waveform debugging & signal analysis |
| Xilinx Vivado | FPGA synthesis (optional) |

## File Structure
```
alu_8bit/
├── alu_8bit.v       # RTL design (DUT)
├── tb_alu_8bit.v    # Testbench with 50+ test cases
└── README.md
```

## How to Simulate (ModelSim)
```tcl
vlib work
vlog alu_8bit.v tb_alu_8bit.v
vsim tb_alu_8bit
run -all
```

## How to View Waveforms (GTKWave)
```bash
gtkwave alu_8bit.vcd
```

## Opcode Table
| Opcode | Operation | Description |
|--------|-----------|-------------|
| 0000 | ADD | A + B with carry |
| 0001 | SUB | A - B with borrow |
| 0010 | AND | Bitwise AND |
| 0011 | OR | Bitwise OR |
| 0100 | XOR | Bitwise XOR |
| 0101 | NOT | Bitwise NOT of A |
| 0110 | SHL | Shift Left |
| 0111 | SHR | Shift Right |
| 1000 | NAND | Bitwise NAND |
| 1001 | NOR | Bitwise NOR |
| 1010 | XNOR | Bitwise XNOR |
| 1011 | INC | Increment A |
| 1100 | DEC | Decrement A |
| 1101 | MUL | Multiply (lower 8-bit) |
| 1110 | CMP | Compare A == B |
| 1111 | PASS | Pass A through |

## Results
- Propagation delay reduced by **10–15%** through logic optimization
- **100% functional coverage** achieved across all opcodes
- All corner cases verified: overflow, carry, zero flag, boundary values
