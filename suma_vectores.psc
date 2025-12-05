// 1. Hacer un algoritmo que sume dos arreglos de 5 posiciones con números enteros en un terce arreglo. Se debe mostrar el contenido de los dos arreglos con números leídos,
// así como también el contenido del arreglo con la suma. Los números deben ser ingresados por el usuario.

Algoritmo suma_vectores

    Definir K Como Entero
    Definir N Como Entero
    Definir P Como Entero
    Definir i Como Entero
	
    Dimension K[5]         
    Dimension N[5]        
    Dimension P[5]        

    Escribir "Ingrese 5 números enteros para el vector K:"
    Escribir ""
	
    Para i = 0 Hasta 4 Hacer
        Escribir Sin Saltar "K[", i, "] = "
        Leer K[i]
    FinPara

    Escribir ""
    Escribir "Ingrese 5 números enteros para el vector N:"
    Escribir ""
	
    Para i = 0 Hasta 4 Hacer
        Escribir Sin Saltar "N[", i, "] = "
        Leer N[i]
    FinPara

    Para i = 0 Hasta 4 Hacer
        P[i] = K[i] + N[i]
    FinPara

    Escribir "==================================="
    Escribir "    RESULTADO: Vector P (K + N)"
    Escribir "==================================="
	
    Para i = 0 Hasta 4 Hacer
        Escribir "P[", i, "] = ", P[i]
    FinPara
	
    Escribir "==================================="
	
FinAlgoritmo