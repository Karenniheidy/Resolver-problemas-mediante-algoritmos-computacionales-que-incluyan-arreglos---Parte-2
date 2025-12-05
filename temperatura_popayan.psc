// 10. Hacer un algoritmo que permita almacenar la temperatura mínima y máxima de la ciudad de Popayán para una determinada semana. La información debe ser almacenada
// en una matriz. El algoritmo debe permitir:
// 1. Consultar que día se obtuvo la mayor temperatura. Debe informar mediante un mensaje así:
// "El día jueves la temperatura máxima fue de 36 grados"
// 2. Consultar la temperatura mínima y máxima para determinado día.

Algoritmo temperatura_popayan
	
    Definir Temp Como Entero
    Definir dias Como Caracter
    Definir i, opcion, dia, maxDia Como Entero
    Definir mayorMax Como Entero
	
    Dimension Temp[7,2]
    Dimension dias[7]
	
    dias[0] = "Lunes"
    dias[1] = "Martes"
    dias[2] = "Miércoles"
    dias[3] = "Jueves"
    dias[4] = "Viernes"
    dias[5] = "Sábado"
    dias[6] = "Domingo"
	
    Escribir "INGRESO DE TEMPERATURAS DIARIAS DE POPAYÁN"
    Escribir ""
	
    Para i = 0 Hasta 6 Hacer
		
        Escribir "=============================================="
        Escribir "   Día ", dias[i]
        Escribir "=============================================="
		
        Repetir
            Escribir Sin Saltar "Mínima = "
            Leer Temp[i,0]
			
            Escribir Sin Saltar "Máxima = "
            Leer Temp[i,1]
			
            Si Temp[i,0] > Temp[i,1] Entonces
                Escribir "Error: la mínima no puede ser mayor que la máxima."
            FinSi
			
        Hasta Que Temp[i,0] <= Temp[i,1]
		
        Escribir ""
		
    FinPara
	
	
    Repetir
		
        Escribir ""
        Escribir "================== MENÚ =================="
        Escribir "  1. Día con mayor temperatura máxima"
        Escribir "  2. Consultar temperatura de un día"
        Escribir "  3. Salir"
        Escribir "=========================================="
        Escribir ""
        Escribir Sin Saltar "Seleccione una opción: "
        Leer opcion
        Escribir ""
		
        Segun opcion Hacer
			
            1:
                mayorMax = Temp[0,1]
                maxDia = 0
				
                Para i = 1 Hasta 6 Hacer
                    Si Temp[i,1] > mayorMax Entonces
                        mayorMax = Temp[i,1]
                        maxDia = i
                    FinSi
                FinPara
				
                Escribir "=========================================="
                Escribir "     Día con mayor temperatura máxima"
                Escribir "=========================================="
                Escribir "El día ", dias[maxDia], " la temperatura máxima fue de ", mayorMax, "°C."
                Escribir ""
				
            2:
                Escribir "=========================================="
                Escribir "      Consultar temperatura de un día"
                Escribir "=========================================="
                Escribir "Ingrese número de día (0 a 6):"
                Escribir "(0: Lunes...6: Domingo)"
                Escribir ""
                Escribir Sin Saltar "Día: "
                Leer dia
                Escribir ""
				
                Si dia >= 0 Y dia <= 6 Entonces
                    Escribir dias[dia], ":  Mínima = ", Temp[dia,0], "°C   Máxima = ", Temp[dia,1], "°C"
                Sino
                    Escribir "Día inválido."
                FinSi
				
                Escribir ""
				
            3:
                Escribir "Saliendo del programa..."
				
            DeOtroModo:
                Escribir "Opción inválida."
                Escribir ""
				
        FinSegun
		
    Hasta Que opcion = 3

FinAlgoritmo