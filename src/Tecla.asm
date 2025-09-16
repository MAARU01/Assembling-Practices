org 100h             ; programas .COM inician en 0100h

    mov ah, 01h      ; función DOS: leer caracter (eco)
    int 21h          ; resultado en AL

    mov dx, msg      ; cargar dirección del mensaje
    mov ah, 09h      ; función DOS: imprimir cadena terminada en $
    int 21h

    mov dl, al       ; poner la tecla leída en DL
    mov ah, 02h      ; función DOS: imprimir caracter en DL
    int 21h

    mov ah, 4Ch      ; salir a DOS
    int 21h

msg db ' la tecla introducida es la:$'
