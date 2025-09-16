.MODEL SMALL 
.STACK
.DATA
act db ?
des db 41h
fin db 5Ah
.CODE
main:	mov ax,@data
		mov ds,ax
		mov ah,02h
		
 inicio: mov act,41h ;Inicializar A 
		mov dl,act

 impri:	; Desplegar el actual
		int 21h
		inc act
		mov dl,act

		cmp dl,des
		jg destino
		jmp impri

 destino: ;Comparar el destino con el final 
		inc des
		mov dl,20h
		int 21h
		mov dl,des
		cmp dl,fin
		jg final
		jmp inicio

 final:	.exit 0