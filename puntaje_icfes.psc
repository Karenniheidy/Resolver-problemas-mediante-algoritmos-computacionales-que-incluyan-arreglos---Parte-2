// 4. Hacer un algoritmo en pseint que lea los nombres de 10 estudiantes y su respectivo puntaje en
// las pruebas de estado ICFES. (Puntaje entre 1 y 400). El algoritmo debe mostrar en pantalla:
// 1. Nombre y puntaje del estudiante con mayor puntaje y con menor puntaje
// 2. Promedio de puntajes

Algoritmo puntaje_icfes
	
    Definir nombres Como Caracter
    Definir puntaje Como Entero
    Definir i, posMax, posMin Como Entero
    Definir suma Como Real
	
    Dimension nombres[10]
    Dimension puntaje[10]
	
    Escribir "INGRESE LOS NOMBRES Y PUNTAJES DE LOS ESTUDIANTES"
	
    Para i = 0 Hasta 9 Hacer
		
        Escribir ""
        Escribir "---- ESTUDIANTE ", i, " ----"
		
        Escribir Sin Saltar "Nombre de estudiante[", i, "] = "
        Leer nombres[i]
		
        Repetir
            Escribir Sin Saltar "Puntaje de estudiante[", i, "] (1 a 400) = "
            Leer puntaje[i]
			
            Si puntaje[i] < 1 O puntaje[i] > 400 Entonces
                Escribir "Puntaje inválido. Ingrese un número entre 1 y 400."
            FinSi
			
        Hasta Que puntaje[i] >= 1 Y puntaje[i] <= 400
		
    FinPara
    
    posMax = 0
    posMin = 0
    suma = 0
	
    Para i = 0 Hasta 9 Hacer
		
        suma = suma + puntaje[i]
		
        Si puntaje[i] > puntaje[posMax] Entonces
            posMax = i
        FinSi
		
        Si puntaje[i] < puntaje[posMin] Entonces
            posMin = i
        FinSi
		
    FinPara
	
    Escribir ""
    Escribir "================ RESULTADOS ================"
	
    Escribir "El estudiante con mayor puntaje ICFES:"
    Escribir "   ", nombres[posMax], ": ", puntaje[posMax]
	
    Escribir ""
    Escribir "El estudiante con menor puntaje ICFES:"
    Escribir "   ", nombres[posMin], ": ", puntaje[posMin]
	
    Escribir ""
    Escribir "El promedio de puntajes del grupo:"
    Escribir "   ", (suma / 10)
	
    Escribir "============================================"
	
FinAlgoritmo