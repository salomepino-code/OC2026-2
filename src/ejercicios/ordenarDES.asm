ordenarDES:

push ebp
mov ebp, esp
push ebx

mov edx, [ebp+8]      
mov ecx, [ebp+12]     
mov eax, [edx]        
dec ecx               
jz .fin               

.ciclo:
    add edx, 4
    mov ebx, [edx]
    cmp ebx, eax
    jle .sigue       
    mov eax, ebx      
.sigue:
    loop .ciclo

.fin:
pop ebx
pop ebp
ret
