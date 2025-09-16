.model small        ; modelo de memoria pequeño: 64KB datos + 64KB código
.stack              ; define la pila
.data               ; sección de datos (vacía en este caso)
.code               ; sección de código

main:	
    mov ax,@data    ; inicializar DS
    mov ds,ax

    mov ah,01h      ; leer caracter con eco
    int 21h         ; AL = caracter

    mov cl,al       ; copia AL a CL
    sub cl,30h      ; convierte de ASCII a número

    ; (falta aquí) → mov cx,cx no lo pones porque CL ya carga parte de CX
    ; ahora CX = número a repetir

    mov dl,al       ; DL = caracter leído
    mov ah,02       ; función imprimir caracter

ciclo:	
    int 21h         ; imprime DL
    loop ciclo      ; repite CX veces

    .exit 0         ; salir
end
