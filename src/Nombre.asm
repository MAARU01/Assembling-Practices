.model small 
.stack
.data
cadena db "Mario ", 24h
.code
main:	mov ax,@data
		mov ds,ax

		mov ah,09h
		mov dx,offset cadena
		mov cx,05h

ciclo:	int 21h
	        inc dx
		loop ciclo
		.exit 0
end