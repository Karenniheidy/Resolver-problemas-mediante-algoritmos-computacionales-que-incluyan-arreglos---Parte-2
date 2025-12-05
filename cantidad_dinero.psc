// 6. Hacer un algoritmo que permita almacenar en un arreglo la cantidad de dinero que usted gasta
// día a día durante los 7 días de una semana, para mostrar por pantalla el promedio de gastos
// semanal. Recuerde hacer el análisis antes del código.

Algoritmo cantidad_dinero
	
    Definir gastos Como Real
    Definir i Como Entero
    Definir suma, promedio Como Real
	
    Dimension gastos[7]

    suma = 0
	
    Escribir "Ingrese el gasto diario durante 7 días."
    Escribir "(Ejemplos de valores válidos: 15.500, 8.2, 120000, etc.)"
    Escribir ""
	
    Para i = 0 Hasta 6 Hacer
        Escribir Sin Saltar "Día[", i, "] gasto = "
        Leer gastos[i]
		
        suma = suma + gastos[i]
    FinPara
	
    promedio = suma / 7
	
    Limpiar Pantalla
    Escribir "============== GASTOS REGISTRADOS =============="
    Escribir ""
	
    Para i = 0 Hasta 6 Hacer
        Escribir "Día[", i, "] = ", gastos[i]
    FinPara
	
    Escribir ""
    Escribir "==============================================="
    Escribir "El promedio semanal de gastos es: ", promedio
    Escribir "==============================================="
	
FinAlgoritmo