; int primer_uno(int valor, int nbits)

global primer_uno

primer_uno:
push ebp
mov ebp, esp

mov edx, [ebp+8]
mov ecx, [ebp+12]
xor eax, eax

.ciclo: shr edx, 1
jc .fin
inc eax 
loop .ciclo
mov eax, -1

.fin: pop ebp
ret 

; int racha(int valor, int nbits)

global racha

racha:
push ebp
mov ebp, esp
push ebx

mov edx, [ebp+8]
mov ecx, [ebp+12]
xor eax, eax
xor ebx, ebx

.ciclo: shr edx, 1
jc .inc
jnc .seguir

.inc: inc eax 
loop .ciclo
jmp .fin

.seguir: cmp eax, ebx
jl .limpiar
mov ebx, eax

.limpiar: xor eax, eax
loop .ciclo
jmp .fin

.fin: cmp eax, ebx
jg .salir
mov eax, ebx
.salir: pop ebx
pop ebp
ret
