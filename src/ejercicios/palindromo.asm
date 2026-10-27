;Ejercicio 3: Palíndromo (25 pts)
;Implementa el procedimiento que determina si una cadena terminada en nulo es un palíndromo. 
;La dirección de inicio de la cadena viene en edx, y la subrutina retorna en al: 1 si es palíndromo, 0 si no. 
;Necesitarás calcular la longitud y usar dos apuntadores (uno al inicio y otro al final) que avanzan en sentido contrario.
;Ejemplos: “reconocer” → 1, “hola” → 0.

palindromo: 

xor ecx, ecx
xor edi, edi
mov esi, edx

.longitud: cmp byte[edx], 0
           jz .final
           inc edx
           inc ecx
           jmp .longitud

.final: mov edi, edx
        dec edi

.loop: cmp esi, edi
       jae .palindromo
       mov bl, [esi]
       cmp bl, [edi]
       jne .noPalindromo
       inc esi
       dec edi
       jmp .loop

.palindromo: mov al, 1
             ret

.noPalindromo: mov al, 0
               ret
