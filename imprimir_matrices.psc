// 9. Hacer un algoritmo que lea una matriz de M x N dimensiones con números enteros. Como resultado se debe generar otra matriz del mismo tamaño que va a contener en la misma
// posición una letra P si en la primera matriz el número es Par, y una letra I, si el número es impar en la primera matriz. Como resultado se deben imprimir las dos matrices.

Algoritmo imprimir_matrices
    
    Definir M, N, i, j Como Entero
    Definir A Como Entero
    Definir B Como Caracter
	
    Escribir "Ingrese el número de filas M para la matriz A."
    Escribir "(Ejemplos: 2, 3, 4, 5...)"
    Escribir ""
	
    Escribir Sin Saltar "   M = "
    Leer M
	
    Escribir ""
    Escribir "Ingrese el número de columnas N para la matriz A."
    Escribir "(Ejemplos: 2, 3, 4, 5...)"
    Escribir ""
	
    Escribir Sin Saltar "   N = "
    Leer N

    Dimension A[M, N]
    Dimension B[M, N]
	
    Escribir ""
    Escribir "Ahora debe llenar la matriz A con valores enteros."
    Escribir "La matriz tiene ", M, " filas y ", N, " columnas."
    Escribir ""
    Escribir "Ejemplo si M = 2 y N = 3:"
    Escribir "   A[0,0]  A[0,1]  A[0,2]"
    Escribir "   A[1,0]  A[1,1]  A[1,2]"
    Escribir ""
    Escribir "Ejemplo de valores a ingresar:"
    Escribir "   4  7  10"
    Escribir "   3  6   9"
    Escribir ""
    Escribir "Ingrese los valores FILA x FILA:"
    Escribir ""
	
    Para i = 0 Hasta M - 1 Hacer
        Para j = 0 Hasta N - 1 Hacer
			
            Escribir Sin Saltar "A[", i, ",", j, "] = "
            Leer A[i, j]
			
        FinPara
    FinPara
	
    Para i = 0 Hasta M - 1 Hacer
        Para j = 0 Hasta N - 1 Hacer
			
            Si A[i, j] Mod 2 = 0 Entonces
                B[i, j] = "P"
            Sino
                B[i, j] = "I"
            FinSi
			
        FinPara
    FinPara
	
    Escribir ""
    Escribir "======================"
    Escribir "      MATRIZ A      "
    Escribir "======================"
    Escribir ""
	
    Para i = 0 Hasta M - 1 Hacer
        Para j = 0 Hasta N - 1 Hacer
            Escribir Sin Saltar A[i, j], "      "
        FinPara
        Escribir ""
    FinPara
	
    Escribir ""
    Escribir "==================================="
    Escribir "  MATRIZ B (P: Par,  I: Impar) "
    Escribir "==================================="
    Escribir ""
	
    Para i = 0 Hasta M - 1 Hacer
        Para j = 0 Hasta N - 1 Hacer
            Escribir Sin Saltar B[i, j], "      "
        FinPara
        Escribir ""
    FinPara
FinAlgoritmo