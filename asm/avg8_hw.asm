; Test for Hardware Accelerated AVE8
; Uses WRL to set limit and AVE8 to compute average.

.DATA
.SECTION 0x10
; Data values: 2, 4, 6, 8, 10, 12, 14, 16 
; Sum = 72. Avg = 72/8 = 9.
2
4
6
8
10
12
14
16

.TEXT
; Registers:
; R0: Result
; R1: Data Pointer
; AVE8_LIMIT: Limit (8)

START:
    ; Set AVE8_LIMIT to 8 using WRL
    ; Assembler alias LDI for simple usage
    LDI AVE8_LIMIT, #8
    
    ; Setup Data Pointer
    LDI R1, #16
    
    ; Call Hardware Accelerator
    ; Result goes to R0, Input from (R1)
    AVE8 R0, (R1)
    
    ; Display Result (0xFF00)
    LDI R3, #256
    ST (R3), R0
    
    HALT
    HALT
