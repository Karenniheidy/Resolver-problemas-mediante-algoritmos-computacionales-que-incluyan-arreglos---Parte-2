// 5. Hacer un algoritmo que lea 10 números enteros, como resultado debe informar:
//1. Promedio de los números pares y promedio de los números impares.
//2. La suma de los elementos que ocupan las posiciones pares en el arreglo.
//3. La suma de los elementos que ocupan las posiciones impares en el arreglo.

Algoritmo numeros_enteros
	
    Definir K Como Entero
    Definir i Como Entero
    Definir sumaPares, sumaImpares, cntPares, cntImpares Como Entero
    Definir sumaPosPares, sumaPosImpares Como Entero
	
    Dimension K[10]
	
    sumaPares = 0
    sumaImpares = 0
    cntPares = 0
    cntImpares = 0
    sumaPosPares = 0
    sumaPosImpares = 0
	
    Escribir "Ingrese 10 números enteros."
    Escribir "(Ejemplo de valores válidos: -3, 0, 12, 7, 25, etc.)"
    Escribir ""
	
    Para i = 0 Hasta 9 Hacer
		
        Escribir Sin Saltar "V[", i, "] = "
        Leer K[i]
		
        Si K[i] Mod 2 = 0 Entonces
            sumaPares = sumaPares + K[i]
            cntPares = cntPares + 1
        Sino
            sumaImpares = sumaImpares + K[i]
            cntImpares = cntImpares + 1
        FinSi
		
        Si i Mod 2 = 0 Entonces
            sumaPosPares = sumaPosPares + K[i]
        Sino
            sumaPosImpares = sumaPosImpares + K[i]
        FinSi
		
    FinPara

    Escribir ""
    Escribir "================== RESULTADOS =================="
    Escribir ""
	
    Si cntPares > 0 Entonces
        Escribir "El promedio de valores pares es: ", (sumaPares / cntPares)
    Sino
        Escribir "No hay valores pares."
    FinSi
	
    Si cntImpares > 0 Entonces
        Escribir "El promedio de valores impares es: ", (sumaImpares / cntImpares)
    Sino
        Escribir "No hay valores impares."
    FinSi
	
    Escribir ""
    Escribir "La suma de elementos en posiciones pares (0,2,4,6,8) es: ", sumaPosPares
    Escribir "La suma de elementos en posiciones impares (1,3,5,7,9) es: ", sumaPosImpares
	
    Escribir ""
    Escribir "================================================="
	
FinAlgoritmo