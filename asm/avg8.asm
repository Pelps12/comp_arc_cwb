; Average of 8 Program with Data Section
; Calculates average of last 8 inputs
; Termination: 0xFFFF twice

.DATA
.SECTION 0x10
; Initial Data Values (Address 16-24)
16  ; Value 16
0   ; Value 0
2   ; Value 2
4   ; Value 4
6   ; Value 6
8   ; Value 8
10  ; Value 10
12  ; Value 12
14  ; Value 14

; Zero Buffer (Address 25-32)
0
0
0
0
0
0
0
0

.TEXT
; Register Usage:
; R0: MMIO Addr (0xFF00)
; R1: Input Data Pointer (starts at 16)
; R2: Buffer Pointer (starts at 25)
; R3: Sum
; R4: Loop Limit (Address 16 + 9 = 25)
; R5: New Input Value
; R6: Old Value / Average
; R7: Temp

START:
    LDI R3, #0      ; Sum = 0
    LDI R1, #16     ; Data starts at 16
    LDI R2, #25     ; Buffer starts at 25
    LDI R4, #25     ; Stop when R1 reaches 25 (9 items)

MAIN_LOOP:
    ; 1. Load New Value
    LD R5, (R1)     ; R5 = MEM[R1] (New Input)
    
    ; 2. Load Old Value from Buffer
    LD R6, (R2)     ; R6 = MEM[R2] (Old Value)
    
    ; 3. Update Sum
    SUB R3, R6      ; Sum = Sum - Old
    ADD R3, R5      ; Sum = Sum + New
    
    ; 4. Update Buffer with New Value
    ST (R2), R5     ; MEM[R2] = New Input
    
    ; 5. Calculate Average (Sum / 8)
    MOV R6, R3
    SHR R6, #3      ; R6 = Avg

    ; 6. Display Output
    ; Load 0xFF00 manually: 0x100 is -256 in 9-bit signed if we consider immediate...
    ; But LDI loads 9-bit immediate. 
    ; If immediate is 010000000 (0x100), sign extended it is 0xFE00???
    ; Wait, bit 8 is sign bit. 0x100 has bit 8 set.
    ; If imm (9-bit) is 100000000 -> -256 (0xFF00 encoded in 16-bit).
    ; In my assembler: if imm & 0x100: val |= 0xFE00.
    ; So 0x100 -> 0xFE00 | 0x100 = 0xFF00. Correct.
    LDI R0, #256    ; 0xFF00
    ST (R0), R6     ; Display Average
    
    ; 7. Update Pointers
    ADD R1, #1      ; Next Input
    ADD R2, #1      ; Next Buffer Slot
    
    ; 8. Wrap Buffer Pointer (25 to 32, size 8)
    LDI R7, #33     ; End of buffer is 32. Next is 33.
    CMP R2, R7
    BNE CHECK_TERM
    LDI R2, #25     ; Reset to start of buffer
    
CHECK_TERM:
    ; 9. Check Termination
    CMP R1, R4      ; Compare Input Ptr with Limit
    BNE MAIN_LOOP
    
    HALT
    HALT

