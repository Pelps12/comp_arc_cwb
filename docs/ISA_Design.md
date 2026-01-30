# ISA Design Document

## Architecture Overview
- **Type**: 16-bit RISC-like
- **Memory Model**: Harvard (Separate Instruction and Data Memories)
    - `IMEM`: Instruction Memory
    - `DMEM`: Data Memory
- **Registers**:
    - `R0` - `R7`: 8 General Purpose 16-bit Registers.
    - `SR`: Status Register (Preserved internally, updated by arithmetic).
    - `PC`: Program Counter.

## Instruction Format
All instructions are 16 bits wide.

### Format Types
We use a simple fixed format scheme.

**Type R (Register-Register)**
`[ Opcode (4) ] [ Dest (3) ] [ Src1 (3) ] [ Src2 (3) ] [ Unused (3) ]`

**Type I (Immediate)**
`[ Opcode (4) ] [ Dest (3) ] [ Src1 (3) ] [ Imm (6) ]`
*Note: Imm is 6-bit signed (-32 to 31) or unsigned (0 to 63).*

**Type M (Memory - Load/Store)**
`[ Opcode (4) ] [ Dest (3) ] [ AddrReg (3) ] [ Unused (6) ]`
(Since `LD r1, (r2)` only needs 2 registers)

**Type L (Large Immediate)**
`[ Opcode (4) ] [ Dest (3) ] [ Imm (9) ]`
(For loading addresses/constants)

**Type J (Jump/Branch)**
`[ Opcode (4) ] [ Cond (3) ] [ Offset (9) ]`
(For branching relative to PC).

## Instruction Set

| Mnemonic | Opcode | Format | Description | Operation |
|----------|--------|--------|-------------|-----------|
| **LD**   | 0000   | R/M    | Load / Move | `Rd = MEM[Rs]` (Load from Memory) |
| **ST**   | 0001   | M      | Store       | `MEM[Rd] = Rs` (Dest is AddrReg, Src is DataReg) |
| **MOV**  | 0010   | R      | Move Reg    | `Rd = Rs` (Corresponds to `LD r1, r2`) |
| **ADD**  | 0011   | R/I    | Add         | `Rd = Rs1 + Rs2` |
| **SUB**  | 0100   | R/I    | Subtract    | `Rd = Rs1 - Rs2` |
| **MUL**  | 0101   | R/I    | Multiply    | `Rd = Rs1 * Rs2` |
| **CMP**  | 0110   | R/I    | Compare     | `Rs1 - Rs2` (Update Flags only) |
| **SHR**  | 0111   | I      | Shift Right | `Rd = Rs1 >> Imm` |
| **BR**   | 1000   | J      | Branch      | `PC = PC + Offset` (Conditional) |
| **LDI**  | 1010   | L      | Load Imm    | `Rd = Imm9` (Signed -256 to 255) |
| **HALT** | 1111   | -      | Halt        | Stop execution (0xFFFF special case) |

**Branch Conditions (Bits 11-9 for BR):**
- 000: Always (JMP)
- 001: EQ (Zero Flag Set)
- 010: NE (Zero Flag Clear)

## Opcode Map

| Opcode (Binary) | Mnemonic | Bits 11-9 (Dest) | Bits 8-6 (Src1) | Bits 5-0 (Rest) | Notes |
|:---------------:|:--------:|:----------------:|:---------------:|:---------------:|:------|
| 0000 | **LD** | Rd | Rs (Addr) | XXXXXX | `Rd = MEM[Rs]` |
| 0001 | **ST** | Rd (Addr) | Rs (Data) | XXXXXX | `MEM[Rd] = Rs` |
| 0010 | **MOV**| Rd | Rs | XXXXXX | `Rd = Rs` |
| 0011 | **ADD**| Rd | Rs1 | 000 + Rs2 | `Rd = Rs1 + Rs2` |
| 0011 | **ADD**| Rd | Rs1 | 1 + Imm5  | `Rd = Rs1 + Imm5` |
| 0100 | **SUB**| Rd | Rs1 | 000 + Rs2 | `Rd = Rs1 - Rs2` |
| 0100 | **SUB**| Rd | Rs1 | 1 + Imm5  | `Rd = Rs1 - Imm5` |
| 0101 | **MUL**| Rd | Rs1 | 000 + Rs2 | `Rd = Rs1 * Rs2` |
| 0101 | **MUL**| Rd | Rs1 | 1 + Imm5  | `Rd = Rs1 * Imm5` |
| 0110 | **CMP**| X  | Rs1 | 000 + Rs2 | `Flags = Rs1 - Rs2` |
| 0110 | **CMP**| X  | Rs1 | 1 + Imm5  | `Flags = Rs1 - Imm5` |
| 0111 | **SHR**| Rd | Rs1 | Imm6 | `Rd = Rs1 >> Imm6` |
| 1000 | **BR** | Cond | Offset9 (Signed) | | Cond: 0=JMP, 1=BEQ, 2=BNE |
| 1010 | **LDI**| Rd | Imm9 (Signed) | | `Rd = Imm9` (Format mismatch? Use bits 8-0 for Imm) |
| 1111 | **HALT**| - | - | - | Terminates if 0xFFFF |

