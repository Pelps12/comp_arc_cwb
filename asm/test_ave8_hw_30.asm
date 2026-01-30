; Test for Hardware Accelerated AVE8 with Limit 30
; Uses WRL to set limit to 30.
; Sequence: 2, 4, 6 ... 60.
; The accelerator reads 30 items.
; The internal buffer is size 8.
; It keeps the LAST 8 items (because it shifts).
; Last 8 items of 2..60 are:
; 46, 48, 50, 52, 54, 56, 58, 60.
; Sum = 424. Avg => 424 / 8 = 53 (0x35).

.DATA
.SECTION 0x10
2
4
6
8
10
12
14
16
18
20
22
24
26
28
30
32
34
36
38
40
42
44
46
48
50
52
54
56
58
60

.TEXT
; Registers:
; R0: Result
; R1: Data Pointer

START:
    ; Set AVE8_LIMIT to 30
    LDI AVE8_LIMIT, #30
    
    ; Setup Data Pointer
    LDI R1, #16
    
    ; Call Hardware Accelerator
    AVE8 R0, (R1)
    
    ; Display Result (0xFF00)
    LDI R3, #256
    ST (R3), R0
    
    HALT
    HALT
