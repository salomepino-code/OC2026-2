
;Ejercicio 2: Máximo común divisor (25 pts)
;Implementa el algoritmo de Euclides. La subrutina recibe dos números positivos en eax y ebx, 
;y retorna el MCD en eax. Puedes usar DIV 
;(recuerda que el residuo queda en edx, y que edx debe ponerse en 0 antes de dividir).
;Ejemplos: (48, 18) → 6, (17, 5) → 1.
           
Euclides:

.loop: cmp ebx, 0
       jz .salir
       xor edx, edx
       div ebx
       mov eax, ebx
       mov ebx edx
       jmp .loop

.salir: ret