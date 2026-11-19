;Ejercicio 5: Contar bits en 1 (25 pts)
;Implementa el procedimiento que cuenta cuántos bits valen 1 en la representación binaria de un número de 32 bits. 
;Recibe el número en ebx y retorna la cuenta en al. 
;Usa SHR (o SHL) y la bandera de acarreo (JC/JNC), o bien AND con TEST.
;Ejemplos: 7 (111b) → 3, 256 → 1, 0 → 0.

contarBit: 
push ebx
mov cx, 32
xor al, al

.buscar: shr ebx, 1
         jnc .seguir
         inc al
         
.seguir: loop .buscar

.ret: pop ebx
      ret

contarBit:
push ebp
mov eb 
push ebx
mov cx, 32
xor al, al

.buscar: shr ebx, 1
         jnc .seguir
         inc al
         
.seguir: loop .buscar

.ret: pop ebx
      ret