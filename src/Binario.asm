.MODEL SMALL
.STACK
.DATA
dato  db	  ?              ; Variable para guardar el dato
.CODE
main:	mov ax,@data
		mov ds,ax

		call lee1           ; Lee un carácter convertido a número

		mov dl,al           ; Copia valor leído a DL
		call dbin8          ; Imprime en binario

		.exit 0

; ----------- Función lee1 -------------
lee1:	mov ah,01h          ; Leer carácter con eco
		int 21h
		sub al,30h          ; Convierte '0'-'9' a número
		cmp al,09h
		jle next
		sub al,07h          ; Convierte 'A'-'F'
		cmp al,0Fh
		jle next
		sub al,20h          ; Ajuste extra

  next:	mov dato,al
  		mov bl,al
  		call reto           ; Salto de línea
  		mov al,dato
  		ret

; ----------- Función dbin8 -------------
dbin8:	mov bl,dl	
		mov ah,02h
		mov cx,08h          ; 8 bits

 db8ci: mov al,bl			
 		and al,10000000b	; ¿bit más alto?
 		jz db8ce
 		mov dl,'1'         ; Imprime '1'
 		jmp db8d

 db8ce:	mov dl,'0'         ; Imprime '0'
 		
 db8d:	int 21h
 		shl bl,1            ; Desplaza a la izquierda
 		loop db8ci
 		call reto           ; Salto de línea
 		ret
 		
; ----------- Función reto -------------
reto:	mov ah,02h
		mov dl,0Dh          ; CR
		int 21h
		mov dl,0Ah          ; LF
		int 21h
		ret
end 
