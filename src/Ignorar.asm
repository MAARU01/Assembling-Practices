.MODEL SMALL
.STACK
.DATA
cad db 0Dh, 0Ah,"It's over, I have the highground", 24h ; Mensaje final
.CODE
main:	mov ax,@data
		mov ds,ax

 inicio:
 		mov ah,08h          ; Leer un carácter SIN eco
 		int 21h

 		cmp al,20h          ; ¿Es espacio?
 		je inicio           ; Si es espacio, vuelve a leer

 		cmp al,'q'          ; ¿Es 'q'?
 		je adieu            ; Si sí, salir

 		mov ah,02h          ; Imprimir carácter leído
 		mov dl,al
 		int 21h  
 		jmp inicio          ; Volver a leer otro

 adieu:	
 		mov ah,02h          ; Imprime la 'q'
 		mov dl,al
 		int 21h 
 		mov ah,09h          ; Imprime mensaje final
 		mov dx,offset cad
 		int 21h
 		.exit 0
end
