.MODEL SMALL
.STACK
.DATA
cad  db  "  Mayuscula", 0Dh, 0Ah, 24h
cadm db  "  Minuscula", 0Dh, 0Ah, 24h
cadB db  "bye bye", 0Dh, 0Ah, 24h
.CODE
main:	mov ax,@data
		mov ds,ax

 inicio:
 		mov ah,01h          ; Leer carácter con eco
 		int 21h

 		cmp al,20h          ; ¿Es espacio?
 		je adieu            ; Si sí → termina

 		cmp al,61h          ; ¿Es >= 'a'?
		jge minus           ; Si sí → minúscula

		; Si no es minúscula → es mayúscula
		mov ah,09h
		mov dx,offset cad
		int 21h
		loop inicio         ; Repite

 minus:  ; Es minúscula 
 		mov ah,09h
 		mov dx,offset cadm
 		int 21h
 		loop inicio 

 adieu:	; bye bye 
 		mov ah,09h
 		mov dx,offset cadB
 		int 21h
 		.exit 0
end 
