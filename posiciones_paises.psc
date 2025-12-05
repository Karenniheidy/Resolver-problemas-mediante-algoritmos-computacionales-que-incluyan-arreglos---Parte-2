// 2. Hacer un algoritmo que lea un arreglo de 5 posiciones con el nombre de países y como resultado se debe mostrar el arreglo con leído y otro arreglo generado que va
// a contener la cantidad de letras del nombre del país.

Algoritmo posiciones_paises
	
    Definir paises Como Caracter
    Definir long Como Entero
    Definir i Como Entero
	
    Dimension paises[5]    
    Dimension long[5]      

    Escribir "Ingrese 5 nombres de países:"
    Escribir ""
	
    Para i = 0 Hasta 4 Hacer
        Escribir Sin Saltar "País[", i, "] = "
        Leer paises[i]
    FinPara
	
    Para i = 0 Hasta 4 Hacer
        long[i] = Longitud(paises[i])
    FinPara
	
    Escribir "============================================="
    Escribir "  RESULTADOS (País -> Longitud del nombre)"
    Escribir "============================================="
	
    Para i = 0 Hasta 4 Hacer
        Escribir paises[i], " -> ", long[i]
    FinPara
	
    Escribir "============================================="
	
FinAlgoritmo