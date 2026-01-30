; Test program for 4-digit number display
; Verifies .DATA section handling for larger values
; and BCD conversion in simulator

.DATA
.SECTION 0x10
; Store a 4-digit number at address 16
4321

.TEXT
; Registers:
; R0: Value to display
; R1: Address of data
; R2: MMIO Address (0xFF00)

START:
    LDI R1, #16     ; Data address
    LD R0, (R1)     ; Load 4321 into R0
    
    ; Setup MMIO address 0xFF00
    ; LDI 256 (0x100) results in 0xFF00 due to sign extension logic in assembler
    LDI R2, #256    
    
    ST (R2), R0     ; Write to display
    
    HALT
    HALT
