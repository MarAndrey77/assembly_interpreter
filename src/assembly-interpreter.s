.data
.org 0xC8
code_pointer:        .word 0x00
data_pointer:        .word 0x00
input_addr:          .word 0x80
output_addr:         .word 0x84
data_start:          .word 0x00
code_start:          .word 0x88
new_line_symb:       .word 0x0A
commands:            .byte '>', '<', '+', '-', '.', ',', '[', ']' 

.text

_start:
    movea.l  0x1000, A7
    jsr      initialize        ; обнуляем ячейки памяти
    jsr      get_code          ; переносим код программы из input в память
    jsr      check_empty_code  ; проверка на пустую строку
    jsr      count_brackets    ; проверка корректности скобок
    jsr      execute           ; выполнение команд
    jmp      end

initialize:                     
    movea.l  input_addr, A1          
    movea.l  (A1), A1

    movea.l  output_addr, A5         
    movea.l  (A5), A5

    movea.l  data_start, A0                      
    movea.l  (A0), A0

    movea.l  data_pointer, A3

    move.l   0, D0
    move.l   0, D1
    move.l   32, D2

init_iter:
    move.l   0, (A0)+
    add.l    1, D0
    cmp.l    D0, D2
    bne      init_iter
    rts


get_code:
    move.l   0, D1               ;D1 - счетчик количества команд
    move.l   64, D2
    movea.l  new_line_symb, A2  
    move.l   (A2), D4
    movea.l  code_start, A0       
    movea.l  (A0), A0

get_code_iter:
    move.l   (A1), D3
    cmp.l    D3, D4
    beq      exit_code_iter
    move.b   D3, (A0)+    
    add.l    1, D1
    cmp.l    D1, D2
    bne      get_code_iter
    jmp      overflow_error

exit_code_iter:
    rts


check_empty_code:
    cmp.l    0, D1
    beq      end
    rts


count_brackets:
    link     A6, -8           ; -4 -> счетчик незакрытых скобок, -8 -> code_pointer
    move.l   0,-4(A6)
    move.l   0,-8(A6)
    movea.l  code_start, A0                      
    movea.l  (A0), A0
    movea.l  commands, A2

count_brackets_iter:
    move.b   (A0)+, D2
    cmp.b    D2, 6(A2)
    beq      open_bracket
    cmp.b    D2, 7(A2)
    beq      close_bracket

check_brackets_iter:
    add.l    1, -8(A6)
    cmp.l    D1, -8(A6)
    bne      count_brackets_iter
    cmp.l    1, -4(A6)
    bge      error
    unlk     A6
    rts

open_bracket:
    add.l    1, -4(A6)
    jmp      check_brackets_iter

close_bracket:
    sub.l    1, -4(A6)
    bmi      error
    jmp      check_brackets_iter


execute:
    link     A6, -8           ; -4 -> code_pointer, -8 -> счетчик скобок для [ и ]
    movea.l  code_start, A0   
    move.l   (A0), -4(A6)
    move.l   0, D2
    movea.l  commands, A2     

execute_iter:   
    movea.l   -4(A6), A0      
    move.l   (A0), D0

    cmp.b    (A2), D0  ; >
    beq      right_cmd

    cmp.b    1(A2), D0 ; <
    beq      left_cmd

    cmp.b    2(A2), D0 ; +
    beq      plus_cmd

    cmp.b    3(A2), D0 ; -
    beq      minus_cmd

    cmp.b    4(A2), D0 ; .
    beq      output_cmd

    cmp.b    5(A2), D0 ; ,
    beq      input_cmd

    cmp.b    6(A2), D0 ; [
    beq      open_cmd

    cmp.b    7(A2), D0 ; ]
    beq      close_cmd

    jmp      error

check_execute_iter:
    add.b    1, -4(A6)   
    add.l    1, D2
    cmp.l    D1, D2
    bne      execute_iter
    unlk     A6
    rts


right_cmd:
    move.l   (A3), D3
    add.l    4, D3
    cmp.l    120, D3
    bge      error
    move.l   D3, (A3)
    jmp      check_execute_iter

left_cmd:
    move.l   (A3), D3
    sub.l    4, D3
    cmp.l    -1, D3
    ble      error
    move.l   D3, (A3)
    jmp      check_execute_iter

plus_cmd:
    movea.l  (A3), A4
    move.l   (A4), D3
    add.l    1, D3
    bvs      overflow_error
    move.l   D3, (A4)
    jmp      check_execute_iter

minus_cmd:
    movea.l  (A3), A4
    move.l   (A4), D3
    sub.l    1, D3
    bvs      overflow_error
    move.l   D3, (A4)
    jmp      check_execute_iter

output_cmd:
    movea.l  (A3),  A4
    move.b   (A4), (A5)
    jmp      check_execute_iter

input_cmd:
    movea.l  (A3),  A4
    move.b   (A1), (A4)
    jmp      check_execute_iter

open_cmd:
    movea.l  (A3), A0      
    move.l   (A0), D0
    cmp.l    0, D0
    bne      check_execute_iter
    move.l   1, -8(A6)
    add.l    1, -4(A6)
    add.l    1, D2

open_cmd_iter:
    movea.l   -4(A6), A0      
    move.b   (A0), D0
    cmp.b    6(A2), D0
    beq      inc_open_counter
    cmp.b    7(A2), D0
    beq      dec_open_counter
    add.l    1, -4(A6)
    add.l    1, D2
    jmp      open_cmd_iter

check_open_iter:
    add.l    1, -4(A6)
    cmp.l    0, -8(A6)
    bne      open_cmd_iter
    sub.l    2, -4(A6)
    sub.l    1, D2
    jmp      check_execute_iter
    
inc_open_counter:
    jsr inc_counter
    jmp check_open_iter

dec_open_counter:
    jsr dec_counter
    jmp check_open_iter

close_cmd:
    movea.l  (A3), A0      
    move.l   (A0), D0
    cmp.l    0, D0
    beq      check_execute_iter
    move.l   1, -8(A6)
    sub.l    1, -4(A6)
    sub.l    1, D2

close_cmd_iter:
    movea.l   -4(A6), A0      
    move.b   (A0), D0
    cmp.b    7(A2), D0
    beq      inc_close_counter
    cmp.b    6(A2), D0
    beq      dec_close_counter
    sub.l    1, -4(A6)
    sub.l    1, D2
    jmp      close_cmd_iter

check_close_iter:
    sub.l    1, -4(A6)
    sub.l    1, D2
    cmp.l    0, -8(A6)
    bne      close_cmd_iter
    jmp      check_execute_iter
    
inc_close_counter:
    jsr inc_counter
    jmp check_close_iter

dec_close_counter:
    jsr dec_counter
    jmp check_close_iter

inc_counter:
    add.l    1, -8(A6)
    rts

dec_counter:
    sub.l    1, -8(A6)
    rts

error:
    move.l  -1, (A5)
    halt


overflow_error:
    move.l  -858993460, (A5)
    halt

end: 
    halt
