// 7. Elaborar un algoritmo que lea una matriz de N x N e imprima la suma de los valores que están en la diagonal principal.

Algoritmo suma_diagonales
	
    Definir N Como Entero
    Definir i, j Como Entero
    Definir Suma Como Entero
    Definir M Como Entero
	
    Escribir "Ingrese N (dimensión de la matriz cuadrada NxN)."
    Escribir "(Ejemplos válidos: 2, 3, 4, 5...)"
    Escribir ""
	
    Leer N

    Dimension M[N, N]
	
    Escribir ""
    Escribir "La matriz M es de tamaño ", N, " x ", N
    Escribir "Ingrese los valores FILA x FILA."
	Escribir ""
    Escribir "Ejemplo para N = 3:"
    Escribir "  M[0,0]  M[0,1]  M[0,2]"
    Escribir "  M[1,0]  M[1,1]  M[1,2]"
    Escribir "  M[2,0]  M[2,1]  M[2,2]"
    Escribir ""
    Escribir "Ejemplo de valores que podría ingresar (para N=3):"
    Escribir "  2  5  7"
    Escribir "  1  3  4"
    Escribir "  6  8  9"
    Escribir ""
    Escribir "Ingrese la matriz, por favor:"
    Escribir ""
	
    Para i = 0 Hasta N - 1 Hacer
        Para j = 0 Hasta N - 1 Hacer
			
            Escribir Sin Saltar "M[", i, ",", j, "] = "
            Leer M[i, j]
			
        FinPara
    FinPara
	
    Suma = 0
	
    Para i = 0 Hasta N - 1 Hacer
        Suma = Suma + M[i, i]
    FinPara
	
    Escribir ""
    Escribir "==========================================="
    Escribir "  Suma de la diagonal principal = ", Suma
    Escribir "==========================================="
	
FinAlgoritmo