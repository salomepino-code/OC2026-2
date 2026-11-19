ordenarDES:

push ebp
mov ebp, esp
push ebx

mov edx, [ebp+8]
mov ecx, [ebp+12]
mov ebx, [edx+4]

.ciclo: cmp [edx], ebx
        jge .seguir
        jmp intercambiar

.seguir: add edx, 4
         mov ebx, [edx+4]
         loop .ciclo
         jmp fin

.intercambiar: mov [edx], ebx
               add edx, 4
               mov ebx, [edx+4]
               loop .ciclo 
               jmp .fin

.fin: pop ebx
      por ebp 
      ret