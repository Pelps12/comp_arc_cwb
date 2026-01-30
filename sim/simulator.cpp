#ifdef C
    #include <iostream>
    #include <fstream>
    #include <string>
    #include <sstream>
    #include <iomanip>
    #include <cstdint>
#endif
// Removed #include <array>

using namespace std;

// Constants
const int MEM_SIZE = 65536; // 64K words
uint16_t imem[MEM_SIZE]; //Cyber array=ROM
uint16_t dmem[MEM_SIZE];
uint16_t regs[8] = {0};
uint16_t buffer[8] = {0};
uint16_t AVE8_LIMIT = 1;
uint16_t PC = 0;
uint16_t FLAGS = 0; // ZF(0), SF(1), OF(2), PF(3)

// Flag Masks
#define FLAG_ZF 0x0001
#define FLAG_SF 0x0002
#define FLAG_OF 0x0004
#define FLAG_PF 0x0008

// Instruction Fields
enum Opcode {
    LD = 0, ST = 1, MOV = 2, ADD = 3, SUB = 4, MUL = 5, CMP = 6, SHR = 7,
    BR = 8, JMP = 9, LDI = 10, AVE8 = 11, WRL = 12, HALT = 15
};

void set_flags(uint16_t val, bool overflow) {
    FLAGS = 0;
    if (val == 0) FLAGS |= FLAG_ZF;
    if (val & 0x8000) FLAGS |= FLAG_SF;
    if (overflow) FLAGS |= FLAG_OF;
    
    // Parity
    int ones = 0;
    for(int i=0; i<16; i++) {
        if((val >> i) & 1) ones++;
    }
    if (ones % 2 == 0) FLAGS |= FLAG_PF;
}

uint16_t ave8(uint16_t in0){

   /* Local variables declaration */
    int  out0_v, sum,  i; 


 /* Shift data to accommodate new input to be read */
        for (i = 7; i > 0; i--) { 	
            buffer[i] = buffer[i- 1];
        }
	
  /* Read new input into buffer */
    buffer[0] = in0;

  /* Set first element of sum to compute the average => can save 1 loop iteration */
    sum= buffer[0]; 	
        
   /* Add up all the numbers in the buffer */
      for (i= 1; i< 8; i++) { 	
            sum += buffer[i]; 	
        }

 /* Compute the average by dividing by 8 -> In HW  a divide by 8 (/8) = shift 3 times */
        out0_v= sum / 8; 

  /* Output the newly computed average to the output port */
       return(out0_v);	

 	
}


#ifdef C
    void load_program(const string& filename) {
        ifstream file(filename);
        if (!file.is_open()) {
            cerr << "Error opening file: " << filename << endl;
            exit(1);
        }
        string line;
        int addr = 0;
        while (getline(file, line)) {
            if (line.empty()) continue;
            if (line[0] == '@') {
                addr = stoi(line.substr(1), nullptr, 16);
            } else {
                imem[addr++] = stoi(line, nullptr, 16);
            }
        }
        file.close();
    }

    void load_data(const string& filename) {
        cout << "Loading data from " << filename << endl;
        ifstream file(filename);
        if (!file.is_open()) {
             cout << "Failed to open data file: " << filename << endl;
             return; 
        }
        string line;
        int addr = 0; // Data starts at 0 (aligned by assembler)
        while (getline(file, line)) {
            if (line.empty()) continue;
            try {
                if (line[0] == '@') {
                    addr = stoi(line.substr(1), nullptr, 16);
                } else {
                    // Parse hex string
                    dmem[addr++] = stoi(line, nullptr, 16);
                }
            } catch (...) {
                continue; 
            }
        }
        file.close();
        cout << "Data loaded." << endl;
    }

    void dump_regs(ofstream& rpt) {
        rpt << "PC: " << hex << setw(4) << setfill('0') << PC << " | ";
        for(int i=0; i<8; i++) {
            rpt << "R" << i << ": " << hex << setw(4) << setfill('0') << regs[i] << " ";
        }
        rpt << "| Flags: " << hex << setw(4) << setfill('0') << FLAGS << endl;
    }
#endif

// 7-Segment Encoding (Active Low)
// 7-Segment Encoding (Active Low)
const uint8_t SEVEN_SEG_TABLE[16] = {
    0xC0, // 0
    0xF9, // 1
    0xA4, // 2
    0xB0, // 3
    0x99, // 4
    0x92, // 5
    0x82, // 6
    0xF8, // 7
    0x80, // 8
    0x90, // 9
    0x88, // A
    0x83, // B
    0xC6, // C
    0xA1, // D
    0x86, // E
    0x8E  // F
};

// Struct wrapper to allow returning array by value (HLS-friendly)
struct SimulationResult {
    uint8_t digits[4];
    bool halt;
};

struct Segments {
    uint8_t d0;
    uint8_t d1;
    uint8_t d2;
    uint8_t d3;
};

// MODIFIED: Returns Segments struct
Segments process_display_output(uint16_t val) {
    // 1. Print to console
    #ifdef C
        cout << "Display Output: 0x" << hex << uppercase << val << dec << endl;
    #endif
    
    // 2. Convert to Hex (4 digits)
    int d0 = val & 0xF;
    int d1 = (val >> 4) & 0xF;
    int d2 = (val >> 8) & 0xF;
    int d3 = (val >> 12) & 0xF;
    
    // 3. Convert to 7-seg (Active Low)
    Segments s;
    s.d3 = SEVEN_SEG_TABLE[d3]; 
    s.d2 = SEVEN_SEG_TABLE[d2];
    s.d1 = SEVEN_SEG_TABLE[d1];
    s.d0 = SEVEN_SEG_TABLE[d0]; 
    
    return s;
}

// MODIFIED: Returns struct by value
//Cyber func=process
SimulationResult computer(
    uint16_t imem_arg[MEM_SIZE],
    uint16_t dmem_arg[MEM_SIZE]
    #ifdef C
        ,ofstream& rpt
    #endif
) {
    // halt_count removed
    
    SimulationResult res = {{0xFF, 0xFF, 0xFF, 0xFF}, false};

    while (!res.halt && PC < MEM_SIZE) {
        uint16_t instr = imem_arg[PC];

        #ifdef C
            dump_regs(rpt); 
        #endif
        
        // Fetch
        uint16_t opcode = (instr >> 12) & 0xF;
        uint16_t dest   = (instr >> 9) & 0x7;
        uint16_t src1   = (instr >> 6) & 0x7;
        uint16_t src2   = instr & 0x7; 
        
        // PC Increment
        PC++; 
        
        // Decode & Execute
        switch(opcode) {
            case LD: { 
                uint16_t addr = regs[src1]; 
                regs[dest] = dmem_arg[addr];
                break;
            }
            case ST: { 
                uint16_t addr = regs[dest]; 
                uint16_t val = regs[src1];  
                
                if (addr == 0xFF00) {
                    Segments s = process_display_output(val);
                    res.digits[0] = s.d0;
                    res.digits[1] = s.d1;
                    res.digits[2] = s.d2;
                    res.digits[3] = s.d3;
                } else {
                    dmem_arg[addr] = val;
                }
                break;
            }
            case MOV: { 
                regs[dest] = regs[src1];
                break;
            }
            case ADD: { 
                uint16_t op1 = regs[src1];
                uint16_t op2;
                if ((instr >> 5) & 1) op2 = instr & 0x1F; 
                else op2 = regs[src2];
                uint32_t r = op1 + op2;
                regs[dest] = r & 0xFFFF;
                set_flags(regs[dest], r > 0xFFFF);
                break;
            }
            case SUB: { 
                uint16_t op1 = regs[src1];
                uint16_t op2;
                if ((instr >> 5) & 1) op2 = instr & 0x1F;
                else op2 = regs[src2];
                uint32_t r = op1 - op2;
                regs[dest] = r & 0xFFFF;
                set_flags(regs[dest], r > 0xFFFF); 
                break;
            }
            case MUL: { 
                uint16_t op1 = regs[src1];
                uint16_t op2;
                if ((instr >> 5) & 1) op2 = instr & 0x1F;
                else op2 = regs[src2];
                uint32_t r = op1 * op2;
                regs[dest] = r & 0xFFFF;
                set_flags(regs[dest], r > 0xFFFF);
                break;
            }
            case CMP: { 
                uint16_t op1 = regs[src1];
                uint16_t op2;
                if ((instr >> 5) & 1) op2 = instr & 0x1F;
                else op2 = regs[src2];
                uint32_t r = op1 - op2;
                set_flags(r & 0xFFFF, r > 0xFFFF);
                break;
            }
            case SHR: { 
                uint16_t val = regs[src1];
                uint16_t shamt = instr & 0x3F;
                regs[dest] = val >> shamt;
                set_flags(regs[dest], false);
                break;
            }
            case BR: { 
                uint16_t cond = (instr >> 9) & 0x7;
                uint16_t offset = instr & 0x1FF;
                int16_t signed_offset = offset;
                if (offset & 0x100) signed_offset |= 0xFE00;
                
                bool take = false;
                if (cond == 0) take = true; 
                else if (cond == 1) take = (FLAGS & FLAG_ZF); 
                else if (cond == 2) take = !(FLAGS & FLAG_ZF); 
                
                if (take) PC = PC + signed_offset;
                break;
            }
            case LDI: { 
                uint16_t imm = instr & 0x1FF;
                 int16_t val = imm;
                 if (imm & 0x100) val |= 0xFE00;
                 regs[dest] = val;
                break;
            }
            case AVE8: {
                // AVE8 Dest, (Src1)
                // Hardware Accelerator for Moving Average
                // Loops AVE8_LIMIT times, reading from memory starting at regs[src1]
                uint16_t addr = regs[src1];
                uint16_t result = 0;
                
                for(int i=0; i<AVE8_LIMIT; i++) {
                    uint16_t in0 = dmem_arg[addr + i]; // Sequential Access
                    result = ave8(in0);
                }
                regs[dest] = result;
                break; 
            }
            case WRL: {
                // WRL #Imm -> Set AVE8_LIMIT
                // Format matches LDI: Op(4) Dest(3) Imm(9)
                // We ignore Dest (or it should be 8/AVE8_LIMIT in assembly)
                uint16_t imm = instr & 0x1FF;
                // Sign extension logic from LDI applied here? 
                // Typically limits are positive small integers. 
                // Let's assume unsigned 9-bit for limit or standard LDI logic.
                // LDI logic: if (imm & 0x100) val |= 0xFE00;
                // AVE8_LIMIT is likely 8 or similar. Let's strictly use the lower bits.
                AVE8_LIMIT = imm; 
                break;
            }
            case HALT: { 
                if (instr == 0xFFFF) {
                    res.halt = true;
                }
                break;
            }
            default:
                break;
        }
    }
    
    return res;
}

#ifdef C
int main(int argc, char* argv[]) {
    if (argc < 2) {
        cerr << "Usage: simulator <code_bin> [data_bin]" << endl;
        return 1;
    }

    load_program(argv[1]);
    
    if (argc >= 3) {
        load_data(argv[2]);
    }
    
    ofstream rpt("sim_cpu.rpt");

    SimulationResult final_res = computer(imem, dmem, rpt);
    
    dump_regs(rpt);
    rpt.close();
    
    cout << "Simulation finished. Report in sim_cpu.rpt" << endl;
    cout << "Final 7-Seg State (Active Low): " 
         << hex << (int)final_res.digits[3] << " " << (int)final_res.digits[2] << " " 
         << (int)final_res.digits[1] << " " << (int)final_res.digits[0] << endl;
         
    return 0;
}
#endif