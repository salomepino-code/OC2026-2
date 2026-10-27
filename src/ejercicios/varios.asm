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