%include 'in_out.asm'

SECTION .data
    msg1 DB "Функция: f(x) = 4x - 3", 0
    msg2 DB "Результат: ", 0

SECTION .text
    GLOBAL _start

_start:
    pop ecx
    pop edx
    sub ecx, 1
    mov esi, 0

next:
    cmp ecx, 0h
    jz _end

    pop eax
    call _calcul

    loop next
    jmp _end

_calcul:
    call atoi
    mov ebx, 4
    mul ebx
    sub eax, 3
    add esi, eax
    ret

_end:
    mov eax, msg1
    call sprintLF
    mov eax, msg2
    call sprint
    mov eax, esi
    call iprintLF
    call quit