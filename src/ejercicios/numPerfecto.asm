;Implementa una subrutina que determine si un número entero positivo recibido en EBX es un número perfecto.

;Un número perfecto es aquel cuya suma de divisores positivos menores que él mismo es igual al número. 
;Por ejemplo, 6 es perfecto porque \(1+2+3=6\).
;- Recibe el número en EBX.
;- Devuelve AL = 1 si es perfecto.
;- Devuelve AL = 0 si no es perfecto.

numeroPerfecto:

mov ecx, 1
mov esi, 0

.loop: mov edx, 0
       mov eax, ebx
       div ecx
       cmp edx, 0
       je .multiplo
       inc ecx
       cmp ecx, ebx
       jmp .loop

.multiplo: cmp ecx, ebx
           je .comparar
           add esi, ecx
           inc ecx
           jmp .loop

.comparar: cmp esi, ebx
           je .perfecto
           ja .noPerfecto
.perfecto: mov al, 1
           ret

.noPerfecto: mov al, 0
           ret