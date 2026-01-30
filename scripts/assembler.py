#!/usr/bin/env python3
import sys
import re

# Opcode Table
OPCODES = {
    'LD':   0b0000,
    'ST':   0b0001,
    'MOV':  0b0010,
    'ADD':  0b0011,
    'SUB':  0b0100,
    'MUL':  0b0101,
    'CMP':  0b0110,
    'SHR':  0b0111,
    'BR':   0b1000, # Base for JMP
    'JMP':  0b1000, # Cond=0
    'BEQ':  0b1000, # Cond=1
    'BNE':  0b1000, # Cond=2
    'LDI':  0b1010,
    'AVE8': 0b1011,
    'WRL':  0b1100,
    'HALT': 0b1111
}

BRANCH_CONDS = {
    'JMP': 0,
    'BR':  0,
    'BEQ': 1,
    'BNE': 2
}

REGISTERS = {
    'R0': 0, 'R1': 1, 'R2': 2, 'R3': 3,
    'R4': 4, 'R5': 5, 'R6': 6, 'R7': 7,
    'AVE8_LIMIT': 8
}

def parse_reg(reg_str):
    reg_str = reg_str.upper().strip()
    if reg_str in REGISTERS:
        return REGISTERS[reg_str]
    raise ValueError(f"Invalid register: {reg_str}")

def parse_imm(imm_str):
    imm_str = imm_str.strip()
    if imm_str.startswith('#'):
        imm_str = imm_str[1:]
    return int(imm_str, 0)

def assemble(input_file, output_file):
    try:
        with open(input_file, 'r') as f:
            lines = f.readlines()
    except FileNotFoundError:
        print(f"Error: File {input_file} not found.")
        sys.exit(1)

    # --- Pass 1: Symbol Table & Data Collection ---
    labels = {}
    cleaned_text_lines = [] # (pc, original_line, parts)
    data_values = [] # List of (addr, val) tuples
    
    current_section = 'TEXT' # Default
    pc = 0
    data_addr = 0 # Data starts at 0 unless specified, removed arbitrary alignment
    
    for line_num, line in enumerate(lines):
        raw_line = line
        line = line.split(';')[0].strip()
        if not line:
            continue
            
        # Section Directives
        upper_line = line.upper()
        if upper_line == '.DATA':
            current_section = 'DATA'
            continue
        elif upper_line == '.TEXT' or upper_line == '.CODE':
            current_section = 'TEXT'
            continue
        elif upper_line.startswith('SECTION') or upper_line.startswith('.SECTION'):
            parts = upper_line.split()
            if len(parts) > 1:
                try:
                    new_addr = int(parts[1], 0)
                    if current_section == 'TEXT':
                        pc = new_addr
                    else:
                        data_addr = new_addr
                except ValueError:
                    print(f"Error invalid section address: {line}")
                    sys.exit(1)
            continue
            
        # Label Handling
        if ':' in line:
            parts = line.split(':')
            label_name = parts[0].strip()
            
            if current_section == 'TEXT':
                labels[label_name] = pc
            else:
                labels[label_name] = data_addr
                
            if len(parts) > 1:
                line = parts[1].strip()
            else:
                line = ""
            
        if not line:
            continue
            
        if current_section == 'DATA':
            # Parse data value (one per line expected)
            try:
                val = int(line, 0)
                # Store (addr, value)
                data_values.append((data_addr, val & 0xFFFF)) 
                data_addr += 1
            except ValueError:
                print(f"Error parsing data value at line {line_num+1}: {line}")
                sys.exit(1)
        else:
            # TEXT Section
            # Store for Pass 2
            cleaned_text_lines.append((pc, line))
            pc += 1

    # --- Pass 2: Code Generation ---
    binary_lines = []
    
    for curr_pc, line in cleaned_text_lines:
        parts = re.split(r'[,\s]+', line)
        mnemonic = parts[0].upper()
        
        machine_code = 0
        
        if mnemonic not in OPCODES:
            print(f"Error: Unknown mnemonic '{mnemonic}'")
            continue
            
        opcode = OPCODES[mnemonic]
        
        # Encoding Logic
        if mnemonic == 'HALT':
            machine_code = 0xFFFF
            
        elif mnemonic == 'LDI':
            # LDI R1, #Imm
            dest = parse_reg(parts[1])
            imm = parse_imm(parts[2])
            
            if dest == 8: # AVE8_LIMIT
                # Emit WRL instead
                # WRL #Imm -> Opcode 12
                # Format: Op(4) Dest(0/Ignored) Imm(9) 
                # Let's keep dest field 0 or something. Simulator ignores it for WRL if hardcoded.
                # My plan said WRL #Imm.
                # Encoding: (12 << 12) | (imm & 0x1FF)
                machine_code = (OPCODES['WRL'] << 12) | (imm & 0x1FF)
            else:
                machine_code = (opcode << 12) | (dest << 9) | (imm & 0x1FF)
            
        elif mnemonic == 'AVE8':
            # AVE8 Ry, (Rx)
            # Dest = Ry, Src1 = Rx
            dest = parse_reg(parts[1])
            addr_part = parts[2]
            m = re.search(r'\((R\d)\)', addr_part, re.IGNORECASE)
            if m:
                src1 = parse_reg(m.group(1))
                # Format: Op(4) Dest(3) Src1(3)
                machine_code = (opcode << 12) | (dest << 9) | (src1 << 6)
            else:
                print(f"Error invalid AVE8 syntax: {line}")
                sys.exit(1)
        
        elif mnemonic == 'WRL':
             # WRL #Imm
             imm = parse_imm(parts[1])
             machine_code = (opcode << 12) | (imm & 0x1FF)
            
        elif mnemonic in ['JMP', 'BR', 'BEQ', 'BNE']:
            # Branch Format: Op(4) Cond(3) Offset(9)
            target = parts[1]
            if target in labels:
                # Calculate relative offset
                # PC points to NEXT instruction during execution.
                # Target = (CurrentPC + 1) + Offset
                # Offset = Target - (CurrentPC + 1)
                offset = labels[target] - (curr_pc + 1)
            else:
                try:
                    offset = parse_imm(target)
                except:
                    print(f"Error: Label '{target}' not found")
                    sys.exit(1)
            
            cond = BRANCH_CONDS[mnemonic]
            machine_code = (opcode << 12) | (cond << 9) | (offset & 0x1FF)
            
        elif mnemonic == 'SHR':
             dest = parse_reg(parts[1])
             src1 = dest # Implicit src1=dest
             imm = parse_imm(parts[2])
             machine_code = (opcode << 12) | (dest << 9) | (src1 << 6) | (imm & 0x3F)

        elif mnemonic == 'MOV':
             dest = parse_reg(parts[1])
             src1 = parse_reg(parts[2])
             machine_code = (opcode << 12) | (dest << 9) | (src1 << 6)
             
        elif mnemonic in ['LD', 'ST']:
            # Load/Store: Op D, (S) or Op (D), S
            if mnemonic == 'LD':
                 # LD D, (S)
                 dest = parse_reg(parts[1])
                 addr_part = parts[2]
                 # Parse (R1)
                 m = re.search(r'\((R\d)\)', addr_part, re.IGNORECASE)
                 if m:
                     addr_reg = parse_reg(m.group(1))
                     machine_code = (opcode << 12) | (dest << 9) | (addr_reg << 6)
                 else:
                     print(f"Error invalid LD syntax: {line}")
                     
            elif mnemonic == 'ST':
                # ST (D), S
                 addr_part = parts[1]
                 src_part = parts[2]
                 m = re.search(r'\((R\d)\)', addr_part, re.IGNORECASE)
                 if m:
                    addr_reg = parse_reg(m.group(1))
                    src_reg = parse_reg(src_part)
                    machine_code = (opcode << 12) | (addr_reg << 9) | (src_reg << 6)
                 else:
                    print(f"Error invalid ST syntax: {line}")

        elif mnemonic in ['ADD', 'SUB', 'MUL', 'CMP']:
            # ALU Ops: Op D, S, T/Imm
            # Our ASM: ADD R1, R2  (R1 += R2) or ADD R1, #Imm
            dest = parse_reg(parts[1])
            src1 = dest # Implicit first operand is dest
            op2 = parts[2]
            
            machine_code = (opcode << 12) | (dest << 9) | (src1 << 6)
            
            if op2.startswith('#'):
                imm = parse_imm(op2)
                machine_code |= (1 << 5) # Immediate bit
                machine_code |= (imm & 0x1F)
            else:
                src2 = parse_reg(op2)
                machine_code |= (src2 & 0x7)
                
        # Output
        # Store (pc, machine_code)
        binary_lines.append((curr_pc, machine_code))
        print(f"PC[{curr_pc:04X}]: {line:<25} -> {machine_code:04X}")

    # Write Text Hex
    with open(output_file, 'w') as f:
        current_out_addr = -1
        # Sort by address
        sorted_lines = sorted(binary_lines, key=lambda x: x[0])
        
        for addr, val in sorted_lines:
            if addr != current_out_addr + 1:
                f.write(f"@{addr:04X}\n")
            f.write(f"{val:04X}\n")
            current_out_addr = addr
            
    # Write Data Hex
    data_filename = output_file.replace('.hex', '_data.hex')
    with open(data_filename, 'w') as f:
        current_out_addr = -1
        # Sort data
        sorted_data = sorted(data_values, key=lambda x: x[0])
        
        for addr, val in sorted_data:
            if addr != current_out_addr + 1:
                f.write(f"@{addr:04X}\n")
            f.write(f"{val:04X}\n")
            current_out_addr = addr
            
    print(f"Assembler Done.")
    print(f"Text Info: {len(binary_lines)} words written to {output_file}")
    print(f"Data Info: {len(data_values)} words written to {data_filename}")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: assembler.py <input.asm> [-o output.bin]")
        sys.exit(1)
        
    src = sys.argv[1]
    dst = "out.hex"
    if '-o' in sys.argv:
        idx = sys.argv.index('-o')
        if idx + 1 < len(sys.argv):
            dst = sys.argv[idx+1]
            
    assemble(src, dst)
