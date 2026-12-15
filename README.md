# RV32 SoC

A single-cycle 32-bit RISC-V core in Verilog, with separate instruction and data memories. The core is integrated in `soc_top` and runs small machine-code programs in simulation. APB, peripherals, and bare-metal C bring-up are still planned.

## Run the loop test

From the repository root, with Icarus Verilog (`iverilog` and `vvp`) installed:

```sh
mkdir -p build/sim
iverilog -g2012 -s tb_generic -o build/sim/tb_generic.vvp \
  -f sim/filelists/rtl.f rtl/core/rv32i/tb/tb_generic.v
vvp build/sim/tb_generic.vvp \
  +FIRMWARE=firmware/tests/loop.mem +EXPECTED=sim/expected/loop.txt
```

The checked-in program adds the integers 1 through 10. The checker expects `x5 = 55` (`0x37`), `x6 = 11`, `x7 = 11`, and `x0 = 0`. No RISC-V compiler is needed for this test. A mismatch or an invalid or empty expectation file fails the simulation. To try the failure path, copy the expectations to a temporary file, change `00000037` to `00000038`, and pass that copy as `+EXPECTED`.

This is a directed smoke test. It checks final register values, not every instruction or branch target, and does not establish full RV32I compliance.

## Repository layout

| Path | Contents |
| --- | --- |
| `rtl/core/rv32i/` | Core datapath, instruction decode, ALU, branch logic, and testbenches |
| `rtl/memory/` | Instruction and data memory models |
| `rtl/top/rtl/soc_top.v` | Top-level core and memory integration |
| `firmware/tests/` | Machine-code test images |
| `sim/` | RTL file list and expected register results |

## Next steps

1. Check the next program counter explicitly for taken and not-taken branches, and expand load/store tests.
2. Add an APB interconnect and memory-mapped UART and timer.
3. Bring up bare-metal C and print a character over UART.
