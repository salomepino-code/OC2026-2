;Si se cuenta con el procedimiento _putchar que recibe el caracter en el registro "al"
;y lo muestra en pantalla. Implemente la siguiente función en ensamblador:
;extern void imprimirBinario(unsigned int valor, int cantBits)

imprimirBinario: 

push ebp
mov ebp, esp

mov dl, [ebp+8]
mov ecx, [ebp+12]

.ciclo: shl dl, 1
jc .uno
mov al, '0'
call _putchar

.dec: dec ecx
cmp ecx, 0
jz .fin
jmp .ciclo

.uno: mov al, '1'
call _putchar
jmp .dec

.fin: pop ebp
ret 
