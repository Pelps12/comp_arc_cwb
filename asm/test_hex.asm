.TEXT
; Test Hex Output
; We want to display 0xABCD
; LDI loads 9-bit immediate.
; We can construct 0xABCD.
; Or simpler: 0x00FF (255) to see Fs.

LDI R0, #255      ; R0 = 0x00FF
LDI R2, #256      ; R2 = 0xFF00 (0x100 sign extended -> 0xFF00 if logic holds, verify below)
ST (R2), R0       ; Write 0xFF to display
HALT
HALT
