mayores:
push ebp
mov ebp, esp

mov ebx, [ebp+8]
mov ecx, [ebp+12]
mov edx, [ebp+16]
xor eax, eax

.ciclo: cmp [ebx], edx
jg .inc
add ebx, 4
loop .ciclo
jmp .fin

.inc: inc eax
add ebx, 4
loop .ciclo
jmp .fin

.fin:pop ebp
ret