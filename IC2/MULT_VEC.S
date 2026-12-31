                .data
N:              .word 8
tamanioelemns:  .word 8
cero:           .word 0
                .word 0               ; Añado una palabra para alinear X en direcciones divisibles por 8

X:              .double 1.2, 2.7, 0.3, 4.7, 5.9, 3.1, 3.1, 5.8
                .double 1.2, 2.7, 0.3, 4.7, 7.9, 6.1, 7.1, 1.8
                .double 1.2, 5.7, 0.3, 3.7, 5.5, 5.8, 0.2, 0.8
                .double 1.2, 2.7, 0.3, 4.1, 7.5, 6.3, 7.1, 8.3
                .double 1.2, 2.7, 0.3, 4.1, 3.5, 6.3, 7.1, 5.8
                .double 5.8, 9.2, 3.4, 4.1, 7.1, 7.3, 0.1, 0.8
                .double 1.2, 9.2, 3.4, 3.0, 5.1, 6.1, 7.1, 8.4
                .double 1.2, 5.8, 3.4, 4.0, 3.1, 3.1, 0.1, 8.2

Y:              .double 0.7, 9.3, 2.2, 9.9, 1.3, 0.3, 9.7, 0.7
                .double 1.7, 0.3, 3.2, 4.9, 1.5, 0.6, 9.7, 0.8
                .double 0.7, 1.3, 0.1, 8.9, 1.3, 0.3, 9.9, 0.8
                .double 1.7, 1.2, 3.1, 0.7, 1.5, 6.3, 9.7, 0.4
                .double 1.7, 1.3, 3.9, 4.7, 1.5, 3.3, 3.3, 7.4
                .double 9.7, 2.6, 2.9, 8.3, 1.5, 6.7, 9.1, 8.4
                .double 5.8, 2.6, 3.9, 4.3, 3.4, 0.7, 5.8, 7.4
                .double 1.4, 8.6, 2.6, 0.3, 5.4, 6.7, 3.9, 8.3

YT:             .space 512

Z:              .space 512

TEMP:           .space 64             ; Espacio para guardar resultados parciales

                .text
;-------------------------------------------------------------------------------------------------------------------------
;               C O N F I G U R A C I O N E S    P R E V I A S                                                           -
;-------------------------------------------------------------------------------------------------------------------------
inicio:         ADDI R2, R0, Y        ; Cargamos Y en R2
                ADDI R3, R0, YT       ; Cargamos YT en R3
                LW R5, N              ; R5 <- N
                MOVI2S VLR, R5        ; Tamaño de los vectores que vamos a manejar
                LW R10, tamanioelemns ; Cargamos el tamaño en bytes de cada elemento de la matriz
                MULT R10, R5, R10     ; NxTamañoDeElemento -> Para movernos entre filas

;-------------------------------------------------------------------------------------------------------------------------
;               T R A S P O N E R    Y          -                                                                        -
;-------------------------------------------------------------------------------------------------------------------------

                LW R6, N              ; i en R6
trasponer:      LVWS V0, R2, R10      ; Cargamos la columna que toca de Y en V0
                SV 0(R3), V0          ; Almacenamos la columna de Y en la fila correspondiente de YT
                SUBI R6, R6, 1        ; Decrementamos i
                ADDI R2, R2, 8        ; Apuntamos al primer elemento de la siguiente columna de Y
                ADD R3, R3, R10       ; Apuntamos al primer elemento de la siguiente fila de YT
                BNEZ R6, trasponer    ; Si R6 no es 0, faltan columnas que trasponer

;-------------------------------------------------------------------------------------------------------------------------
;               M U L T I P L I C A C I Ó N    D E    M A T R I C E S                                                    -
;-------------------------------------------------------------------------------------------------------------------------

                ; CONFIGURACIONES PARA LA MULTIPLICACIÓN
                ;---------------------------------------
                
                ADDI R1, R0, X        ; Cargamos X en R1
                ADDI R3, R0, YT       ; Volvemos al inicio de YT en R3
                ADDI R4, R0, Z        ; Cargamos Z en R4
                ADDI R9, R0, cero     ; La direccion de un 0 en R9

                LW R6, N              ; i -> inicializacion del bucleexterno
bucleexterno:   LW R7, N              ; j -> inicializacion del buclemedio
buclemedio:     LD F0, 0(R9)          ; Cargamos 0 en F0 (registro para acumular Z[i][j])

                LV V0, 0(R1)          ; Cargamos X[i]
                LV V1, 0(R3)          ; Cargamos YT[j]
                MULTV V2, V0, V1      ; Multiplicación de los vectores elemento a elemento
                ADDI R11, R0, TEMP    ; Cargamos el espacio para almacenar el vector con los elementos multiplicados
                SV 0(R11), V2         ; Almaceno el vector multiplicado en TEMP

                LW R8, N              ; k -> inicializacion del bucleinterno
bucleinterno:   LD F2, 0(R11)         ; Cargo el elemento del vector
                SUBI R8, R8, 1        ; decremento k
                ADDD F0, F0, F2       ; Acumulamos la suma de los elementos
                ADDI R11, R11, 8      ; Incremento R11 para apuntar al siguiente elemento
                BNEZ R8, bucleinterno ; k!=0 -> seguimos en el bucleinterno

                SD 0(R4), F0          ; almacenamos z[i][j]
                ADD R3, R3, R10       ; Siguiente fila de YT para multiplicar por la correspondiente fila de X
                ADDI R4, R4, 8        ; siguiente elemento j de Z
                SUBI R7, R7, 1        ; decremento de j
                BNEZ R7, buclemedio   ; j!=0 -> seguimos en el buclemedio

                ADDI R3, R0, YT       ; volvemos al inicio de YT
                ADD R1, R1, R10       ; siguiente fila de x
                SUBI R6, R6, 1        ; decremento de i
                BNEZ R6, bucleexterno ; i!=0 -> seguimos en el bucleexterno

                TRAP #6
