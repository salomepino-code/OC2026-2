Macro 1. Escribe MAX2 3, donde MAX2 eax, ebx, ecx deja en %1 el mayor entre %2 y %3.
Necesita una etiqueta local (%%fin) para que se pueda usar varias veces sin que choquen los nombres. 
Pruébala dentro de un procedimiento que calcule el máximo de 3 números.
 
%macro MAX2 3
mov ebx, %2
mov ecx, %3
cmp ebx, ecx
jg %%ebx
mov %1, ecx
jmp %%fin

%%ebx: mov %1, ebx

%%fin:
%endmacro

Macro 2. Escribe SUMA3 4, donde SUMA3 eax, ebx, ecx, edx deja en %1 la suma de %2 + %3 + %4. 
Piensa qué pasa si %1 es el mismo registro que alguno de los otros, por ejemplo SUMA3 eax, eax, ebx, ecx. 
Si tu macro hace mov %1, %2 primero, ¿sigue funcionando?

%macro SUMA3 4
mov ebx, %2
mov ecx, %3
mov edx, %4

xor %1, %1
add %1, ebx
add %1, ecx
add %1, edx

%endmacro