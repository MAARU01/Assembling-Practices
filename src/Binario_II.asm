.MODEL SMALL
.STACK 
.DATA
dato	db	?
.CODE
main:	mov ax,@data
		mov ds,ax

		call lee2           ; Lee dos dígitos hex y forma un byte
		call reto
		mov dl,al           ; Valor en DL
		call dbin8          ; Lo imprime en binario
		call reto

		.exit 0

; ----------- Función lee1 (un dígito hex) -------------
lee1:	mov ah,01h
		int 21h
		sub al,30h          ; Convierte '0'-'9'
		cmp al,09h
		jle next
		sub al,07h          ; Convierte 'A'-'F'
		cmp al,0Fh
		jle next
		sub al,20h          ; Ajuste extra
  next:	ret

; ----------- Función lee2 (dos dígitos hex) -------------
lee2:	
		push bx 
		call lee1           ; Lee primer dígito
		shl al,4            ; Lo pasa a la parte alta (nibble alto)
		mov bl,al
		call lee1           ; Lee segundo dígito
		or al,bl            ; Une ambos en un byte
		pop bx
		ret

; ----------- Función dbin8 (imprime binario) -------------
dbin8:	mov bl,dl	
		mov ah,02h
		mov cx,08h
 db8ci: mov al,bl			
 		and al,10000000b	
 		jz db8ce
 		mov dl,'1'
 		jmp db8d

 db8ce:	mov dl,'0'
 		
 db8d:	int 21h
 		shl bl,1
 		loop db8ci
 		call reto
 		ret
 		
; ----------- Función reto (salto de línea) -------------
reto:	push ax
		push dx
		mov ah,02h
		mov dl,0Dh
		int 21h
		mov dl,0Ah
		int 21h
		pop dx
		pop ax
		ret
end 
