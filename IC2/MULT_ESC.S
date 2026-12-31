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

                .text
;------------------------------------------------------------------------------------------------------------------------
;               C O N F I G U R A C I O N E S    P R E V I A S                                                          -
;------------------------------------------------------------------------------------------------------------------------
inicio:         ADDI R2, R0, Y        ; Cargamos Y en R2
                ADDI R3, R0, YT       ; Cargamos YT en R3
                LW R5, N              ; R5 <- N

                LW R10, tamanioelemns ; Cargamos el tamaño en bytes de cada elemento de la matriz
                MULT R10, R5, R10     ; NxTamañoDeElemento -> Para movernos entre filas
                MULT R11, R10, R5     ; NxNxTamañosElemento -> Tamaño en bytes de la matriz
                SUBI R11, R11, 8      ; NxNxTamañosElemento - TamañoElementos -> Para volver a la primera fila siguiente columna

;-------------------------------------------------------------------------------------------------------------------------
;               T R A S P O N E R    Y          -                                                                        -
;-------------------------------------------------------------------------------------------------------------------------

                MULT R6, R5, R5       ; R6 <- numero de elementos en la matriz    | i
trasponer:      ADD R7, R0, R5        ; R7 <- N                                   | j

sigelem:        LD F6, 0(R2)          ; Debo esperar un ciclo para que pueda hacer la lectura de la memoria
                SUBI R6, R6, 1        ; decrementamos i - insertado aqui para solucionar la RAW en F6
                SD 0(R3), F6          ; Hacemos el intercambio
                SUBI R7, R7, 1        ; Decrementamos j
                ADDI R2, R2, 8        ; adelantamos un elemento en Y
                ADD R3, R3, R10       ; Bajamos la fila en YT
                BNEZ R7, sigelem      ; j!=0 -> seguimos en la misma fila de Y

                SUB R3, R3, R11       ; Saltamos a la primera fila de la siguiente columna
                BNEZ R6, trasponer    ; i!=0 -> Y tiene mas elementos

;-------------------------------------------------------------------------------------------------------------------------
;               M U L T I P L I C A C I Ó N    D E    M A T R I C E S                                                    -
;-------------------------------------------------------------------------------------------------------------------------

                ; CONFIGURACIONES PARA LA MULTIPLICACIÓN
                ;---------------------------------------

                ADDI R1, R0, X        ; Cargamos X en R1
                ADDI R3, R0, YT       ; Cargamos YT en R3
                ADDI R4, R0, Z        ; Cargamos Z en R4
                ADDI R9, R0, cero     ; La direccion de un 0 en R9

                LW R6, N              ; i -> inicializacion del bucleexterno
bucleexterno:   LW R7, N              ; j -> inicializacion del buclemedio
buclemedio:     LD F0, 0(R9)          ; Cargamos 0 en F0 (registro para acumular Z[i][j])

                LW R8, N              ; k -> inicializacion del bucleinterno
bucleinterno:   LD F2, 0(R1)          ; Cargamos X[i][k]
                LD F4, 0(R3)          ; Cargamos YT[i][k]
                SUBI R8, R8, 1        ; decremento k - insertado aqui para solucionar la RAW en F4,
                                      ; no obstante, aunque soluciona la RAW menicionada,
                                      ; agrava la RAW con F2 debido a la latencia de la multiplicación
                MULTD F2, F2, F4      ; F2 <- X[i][k]*YT[i][k]
                ADDI R1, R1, 8        ; siguiente elemento k de X
                ADDI R3, R3, 8        ; siguiente elemento k de YT
                ADDD F0, F0, F2       ; F0 <- z[i][j]+X[i][k]*YT[i][k]
                BNEZ R8, bucleinterno ; k!=0 -> seguimos en el bucleinterno

                SD 0(R4), F0          ; almacenamos z[i][j]
                ADDI R4, R4, 8        ; siguiente elemento j de Z
                SUB R1, R1, R10       ; volvemos al inicio de la fila de X
                SUBI R7, R7, 1        ; decremento de j
                BNEZ R7, buclemedio   ; j!=0 -> seguimos en el buclemedio

                ADDI R3, R0, YT       ; volvemos al inicio de YT
                ADD R1, R1, R10       ; siguiente fila de x
                SUBI R6, R6, 1        ; decremento de i
                BNEZ R6, bucleexterno ; i!=0 -> seguimos en el bucleexterno

                TRAP #6
