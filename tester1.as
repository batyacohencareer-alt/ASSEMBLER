; test.as: Test file for assembler with macros, 
; Includes macro definitions, external and entry
mcro LOAD_R3
    mov #42, r3
mcroend

mcro CHECK_LOOP
    cmp r4, #100
    bne SKIP
    add #1, r4
mcroend

    .extern EXT_LABEL

START:  mov #0, r0
        LOAD_R3
        CHECK_LOOP
        jmp EXT_LABEL
SKIP:   lea ARRAY, r5
        prn r5

ARRAY:  .data 10, 20, 30, -5
STR:    .string "TestString"
MAT1:   .mat [3][4]     
MAT2:   .mat [2][2] 1, 2 

        .entry START
        .extern ANOTHER_EXT
        stop
