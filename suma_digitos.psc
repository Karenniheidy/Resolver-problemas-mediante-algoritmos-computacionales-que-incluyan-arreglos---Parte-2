// 3. Hacer un algoritmo que lea 10 números enteros positivos de dos dígitos, como resultado se
// debe generar otro arreglo con la suma de los dígitos de cada número. Al finalizar se debe
// imprimir los dos arreglos.

Algoritmo suma_digitos
	
    Definir V Como Entero
    Definir S Como Entero
    Definir i, d1, d2 Como Entero
	
    Dimension V[10]      
    Dimension S[10]   
	
    Escribir "Ingrese 10 números enteros de dos dígitos."
    Escribir ""
	
    Para i = 0 Hasta 9 Hacer
		
        Repetir
            Escribir Sin Saltar "Ingrese V[", i, "]: "
            Leer V[i]
			
            Si V[i] < 10 O V[i] > 99 Entonces
                Escribir "Número inválido. Debe estar entre 10 y 99."
            FinSi
			
        Hasta Que V[i] >= 10 Y V[i] <= 99
		
    FinPara
	

    Para i = 0 Hasta 9 Hacer
		
        d2 = V[i] MOD 10                   
        d1 = Trunc( (V[i] - d2) / 10 )       
        S[i] = d1 + d2                       
		
    FinPara
	
    Escribir "=========================================="
    Escribir "  RESULTADOS (número -> suma de dígitos)"
    Escribir "=========================================="
	
    Para i = 0 Hasta 9 Hacer
        Escribir "  ", V[i], " -> ", S[i]
    FinPara
	
    Escribir "=========================================="

FinAlgoritmo