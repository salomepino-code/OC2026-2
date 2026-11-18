ceros:
push ebp
mov ebp, esp

mov edx, [ebp+8]
mov ecx, [ebp+12]
xor eax, eax
.ciclo: shr edx, 1
jnc .inc
loop .ciclo
jmp .fin

.inc: inc eax
loop .ciclo 
.fin: pop ebp
ret 

