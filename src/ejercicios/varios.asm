;El registro ESI contiene la dirección inicial de un arreglo de elementos de 32 bits. 
;Escribe las instrucciones necesarias para intercambiar el segundo elemento con el sexto elemento
;utilizando EAX como registro auxiliar.

mov ebx, dword[esi+4]
mov eax, dword[esi+20]

mov dword[esi+4], eax
movdword[esi+20], ebx


;Escribe una subrutina que cuente cuántas veces aparece el carácter 'a' en una cadena terminada en cero.
;- EDX: dirección inicial de la cadena.
;- EAX: cantidad de veces que aparece 'a'.
;- La cadena puede tener cualquier longitud.

cuantasA: 
mov eax, 0

.loop: cmp byte[edx], 'a'
       je .aumentar
       cmp byte[edx], 0
       je .fin
       inc edx
       jmp .loop

.aumentar: inc eax
           inc edx
           jmp .loop

.fin: ret

;A Cual es el valor de eax despues
push ebx
mov eax, 1
mov ebx, 2
mov ecx, 5
rep: add eax, ebx ;3 5 7 9 11 
loop rep ; 4 3 2 1 0
pop ebx

;B Cual es el valor de eax despues
xor eax, eax
mov edx, 3
mov ecx, 9
rep: add eax, edx ;3 6 9
dec ecx ;2
dec ecx ;1
loop rep ;0

;C Cual es el valor de eax despues
mov eax, 17 
mov ebx, 5
xor edx, edx 
div ebx ; EAX = 3 EDX = 2
mov ecx, edx ; 2
mul ecx ;EAX:ED = 3*2 = 6  jjjj555

;Ejercicio D (10 pts, tipo 20): Si edx almacena la dirección de inicio de un arreglo de elementos de 32 bits, 
;escribe las instrucciones para copiar el valor del 7mo elemento al registro ebx. No modifiques edx.

mov ebx, dword[edx + 24]

;Ejercicio E (10 pts, tipo 21): Escribe las instrucciones para contar cuántas veces aparece el carácter 'a' en una cadena terminada en nulo. 
;El registro edx contiene la dirección de inicio de la cadena y el resultado se almacena en eax.
;Ejemplos: “banana” → eax = 3, “Cinco5” → eax = 0.

contarA: 

xor eax, eax

.loop: cmp byte[edx], 'a'
       jne .seguir
       inc eax
.seguir: inc edx
         cmp byte[edx], 0
         jz .salir
         jmp .loop
.salir: ret