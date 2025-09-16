org 100h          ; para programas .COM en DOS, punto de inicio

    mov dl, 'A'   ; DL = 'A'
    mov ah, 02h   ; función imprimir caracter
    mov cx, 26    ; 26 letras

print_loop:
    int 21h       ; imprime la mayúscula (DL)

    add dl, 20h   ; pasa a minúscula
    int 21h       ; imprime la minúscula

    sub dl, 1Fh   ; avanza a la siguiente mayúscula
    loop print_loop

    mov ah, 4Ch   ; función salir
    int 21h