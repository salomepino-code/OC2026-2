;Ejercicio 2: Pertenece a Fibonacci (25 pts)
;Implementa el procedimiento que determina si un número positivo pertenece a la sucesión de Fibonacci (1, 1, 2, 3, 5, 8, 13, 21...). 
;La subrutina recibe el número en ebx y retorna en al: 1 si pertenece, 0 si no. 
;Genera los términos con dos registros que se actualizan en cada vuelta, y detente cuando el término sea mayor o igual a ebx.
;Ejemplos: 13 → 1, 8 → 1, 12 → 0, 1 → 1.

fibonacci: 

mob eax, 0
mov edx, 1

.loop: add 