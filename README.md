# ISA Design and Processor Simulator


## Overview
This project includes a custom 16-bit ISA, an Assembler, a Processor Simulator, and assembly programs for computing the moving average of 8 numbers (both software-only and hardware-accelerated versions).

## Directory Structure
- **`asm/`**: Assembly source files (`.asm`).
- **`bin/`**: Compiled machine code (`.bin`, `.hex`) and simulation reports (`.rpt`).
- **`docs/`**: Documentation, including ISA Design and Presentation.
- **`rtl/`**: Verilog/SystemVerilog hardware design files.
- **`scripts/`**: Utility scripts (Assembler).
- **`sim/`**: C++ Processor Simulator source and executable.

## Contents
- **Programs**:
    - `asm/avg8.asm`: Software implementation of Moving Average of 8.
    - `asm/avg8_hw.asm`: Hardware-accelerated implementation using the `AVE8` instruction.
- **Documentation**:
    - `docs/ISA_Design.md`: Detailed ISA documentation.
- **Tools**:
    - `scripts/assembler.py`: Assembler (Python 3).
    - `sim/simulator.cpp`: Processor Simulator (C++).

## Usage

### 1. Assembler
Requires Python 3.
```bash
# Assemble avg8.asm
python3 scripts/assembler.py asm/avg8.asm -o bin/avg8.hex

# Assemble avg8_hw.asm
python3 scripts/assembler.py asm/avg8_hw.asm -o bin/avg8_hw.hex
```

### 2. C++ Simulator
Requires a C++ compiler (e.g., g++).

**Compile:**
```bash
g++ -D C -o sim/simulator sim/simulator.cpp
```

**Run:**
```bash
# Run avg8
./sim/simulator bin/avg8.hex

# Run avg8_hw
./sim/simulator bin/avg8_hw.hex
```

**Output:**
The simulator generates a `sim_cpu.rpt` file in the current directory containing the state of registers and flags after each instruction execution.

### 3. RTL Simulation (Icarus Verilog)
Requires `iverilog` and `vvp`.

**Compile & Run:**
```bash
# Compile
iverilog -g2012 -o bin/sim_rtl rtl/tb.sv rtl/computer.sv rtl/computer_E.v

# Run
vvp bin/sim_rtl
```
*Note: The testbench (`rtl/tb.sv`) is configured to load `bin/avg8_hw.hex` by default.*

## Verification
- **Software (`avg8.asm`)**: Calculates moving average using standard instructions.
- **Hardware (`avg8_hw.asm`)**: Uses the custom `AVE8` instruction for acceleration.
- **Output**: Both programs write the result to a memory-mapped display buffer at address `0xFF00` (Simulated as console output or waveform signal).
