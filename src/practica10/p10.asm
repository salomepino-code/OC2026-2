%macro PROTOENTRADA 0
	push ebp
	mov ebp,esp
%endmacro

%macro PROTOSALIDA 0
	mov esp,ebp
	pop ebp
%endmacro


section	.text
    global _set_bit   
    global _get_bit  
	
    _set_bit:
        PROTOENTRADA
		mov edx, [ebp+8]
		mov cl, [ebp+12]
		mov al, [edx]
		ror al, cl
		or al, 00000001b
		rol al, cl
		mov [edx], al
		PROTOSALIDA
		ret

    _get_bit:
        PROTOENTRADA
		mov al, [ebp+8]
		mov cl, [ebp+12]
		ror al, cl
		shr al, 1
		jc .uno
		jmp .cero

		.uno: 
		mov al, 1
		jmp .fin

		.cero: 
		mov al, 0  
		.fin:
		PROTOSALIDA
		ret

    