%include "../../lib/pc_io.inc"  	; incluir declaraciones de procedimiento externos
								    ; que se encuentran en la biblioteca libpc_io.a
%macro PROTOENTRADA 0
	push ebp
	mov ebp,esp
%endmacro

%macro PROTOSALIDA 0
	mov esp,ebp
	pop ebp
%endmacro

%macro FOR 4
    push ecx
    push edx
    mov ecx,%1
    mov edx,%2
    .%4:
        call %3
    loop .%4
    pop edx
    pop ecx
%endmacro

%macro WHILE 4          ; %1 = contador, %2 = límite, %3 = procedimiento, %4 = etiqueta
.while_%4:
    cmp %1, %2
    jge .fin_%4
    call %3
    inc %1
    jmp .while_%4
.fin_%4:
%endmacro

section	.text
    global _minimo
    global _maximo
    global _sumatoria  
	
	_minimo:
		PROTOENTRADA
		sub esp,4
        push ebx
        push ecx
        push edx
        push esi
		mov ebx,dword[ebp+8];arreglo
		mov ecx,dword[ebp+12];len
		mov edx,dword[ebx];arreglo[0]
		mov dword[ebp-4],edx;min
		mov esi,0 ;i
	.ciclo:
		CMP esi,ecx
		JL .cuerpo
		JMP .fin
	.cuerpo:
		mov edx,dword[ebx+esi*4]
		mov eax,dword[ebp-4]
		cmp edx,eax
		JL .cambio
		jmp .incremento
	.cambio:		
		mov edx,dword[ebx+esi*4];arreglo[i]
		mov dword[ebp-4],edx;min
		jmp .incremento
		
	.incremento:
		inc esi
		jmp .ciclo
		
	.fin:	
        pop esi
        pop edx
        pop ecx
        pop ebx
		mov eax,dword[ebp-4]
        add esp,4
		PROTOSALIDA
		ret

_maximo:
		PROTOENTRADA
    push ebx
    push esi
    mov ebx, [ebp+8]
    mov ecx, [ebp+12]
    mov eax, [ebx]         
    mov esi, 0
    WHILE esi, ecx, cuerpo_max, ciclo
    pop esi
    pop ebx
    PROTOSALIDA
    ret

cuerpo_max:
    mov edx, [ebx+esi*4]
    cmp edx, eax
    jle .fin
    mov eax, edx           
.fin:
    ret

_sumatoria:
		PROTOENTRADA
    push ebx
    push esi
    mov ebx, [ebp+8]
    mov ecx, [ebp+12]
    mov eax, 0           
    mov esi, 0
    WHILE esi, ecx, cuerpo_sum, w3
    pop esi
    pop ebx
    PROTOSALIDA
    ret

cuerpo_sum:
    add eax, [ebx+esi*4]
    ret

