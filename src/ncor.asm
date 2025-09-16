org 100h

    mov ah, 01h      ; función DOS: leer caracter (eco)
    int 21h          ; AL = caracter leído

    mov cl, al       ; copiarlo a CL
    sub cl, 30h      ; convertir ASCII -> número
    mov cx, cx       ; CX = ese número (implícito, CL ya es parte de CX)

print_loop:
    ; imprimir la tecla original
    mov dl, al
    mov ah, 02h
    int 21h

    loop print_loop  ; repetir CX veces

    mov ah, 4Ch
    int 21h
