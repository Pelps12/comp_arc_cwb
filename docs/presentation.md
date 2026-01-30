# ISA Design & Processor Simulator Project
## CE/EE 4304: Computer Architecture
**Student Name** (Insert Name)

---

## 1. Instruction Set Architecture (ISA)
- **Type**: 16-bit RISC
- **Registers**: R0-R7 (General Purpose), PC, Status Flags (ZF, SF, OF, PF)
- **Memory**: Harvard Architecture (Separate Instruction & Data)
- **Key Instructions**:
  - `LD`, `ST`, `MOV` (Data Transfer)
  - `ADD`, `SUB`, `MUL`, `SHR` (Arithmetic/Logic)
  - `CMP` (Comparison)
  - `LDI` (Load Immediate)
  - `BR`, `JMP`, `BEQ`, `BNE` (Control Flow)
  - `HALT` (Termination)

---

## 2. Moving Average Program (avg8.asm)
- **Algorithm**:
  - Maintains a circular buffer of the last 8 numbers.
  - Computes `NewSum = OldSum - OldestVal + NewVal`.
  - Calculates `Average = NewSum >> 3` (Divide by 8).
  - Stores Average in memory.
- **Complexity**: ~30 instructions loop.

---

## 3. Simulator Model
- **Language**: C++
- **Structure**:
  - `fetch()`: Reads instruction from `IMEM`.
  - `decode()`: Extracts Opcode, Destination, Sources/Immediate.
  - `execute()`: Switch-case based execution of ALU/Control logic.
- **Features**:
  - Full Flag support (Zero, Signed, Overflow, Parity).
  - Cycle-accurate register reporting (`sim_cpu.rpt`).

---

## 4. Implementation Details
- **Assembler**: Python script (2 passes) for label resolution and binary encoding.
- **Simulator**: C++ (Single file), easy to compile and run.
- **Testing**:
  - Verified individual instructions.
  - Validated Moving Average logic with test vectors (0, 2, 4...).
  - Checked loop termination and memory access bounds.

---

## 5. Results & Conclusion
- **Results**:
  - The simulator correctly executes the moving average program.
  - Verified outputs in `sim_cpu.rpt` match expected averages.
- **Lessons Learned**:
  - Importance of careful opcode mapping.
  - Handling of immediate values and sign extension needs attention.
  - Debugging assembly requires robust simulator reporting.
