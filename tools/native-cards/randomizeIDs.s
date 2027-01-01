@ TID/SID randomizer. `randomize` reseeds RNG based on vblank count,
@ then randomizes the player's tid and sid.
@
@ Parameters (--defsym): SB2_PTR, RANDOM, SEEDRNG, MAIN.

    .syntax unified
    .thumb
    .text
    .align 2

    .equ PLAYER_ID, 10                  @ in SaveBlock2: trainer id, then secret id
    .equ VBLANK_COUNTER_1, 0x20          @ offset from gMain

randomize:
    push {r4, lr}
    ldr r0, p_main + VBLANK_COUNTER_1
    ldr r3, p_seedrng                   @ reseed RNG based on vblank count
    bl call_r3

    ldr r4, p_sb2_ptr
    ldr r4, [r4]

    ldr r3, p_random
    bl call_r3
    strh r0, [r4, #PLAYER_ID]           @ randomize tid

    bl call_r3
    strh r0, [r4, #PLAYER_ID + 2]       @ randomize sid
    
    pop {r4, pc}

call_r3:
    bx r3

    .align 2
p_sb2_ptr:       .word SB2_PTR
p_string_var_1:  .word STRING_VAR_1
p_string_var_2:  .word STRING_VAR_2
p_int_to_string: .word INT_TO_STRING
p_random:        .word RANDOM
p_seedrng:       .word SEEDRNG
p_main:          .word MAIN
