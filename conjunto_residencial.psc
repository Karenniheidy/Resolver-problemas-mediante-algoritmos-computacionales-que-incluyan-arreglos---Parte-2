// 12. Hacer un algoritmo que permita manejar la información del número de habitantes de un conjunto residencial. El conjunto posee 3 torres, a su vez cada torre posee 5 pisos
// y cada piso 4 apartamentos. 

// Nota: la cantidad de habitantes por apartamento la pueden generar de manera aleatoria con valores entre 1 y 5 habitantes por apartamento. El algoritmo debe mostrar un menú
// de opciones así:

// MENÚ CONJUNTO RESIDENCIAL
// 1. Agregar habitantes a cada apartamento
// 2. Consultar número de habitantes por apartamento
// 3. Consultar la cantidad total de habitantes del conjunto
// 4. Consultar el promedio de habitantes por piso de cada torre
// 5. Consultar el promedio de habitantes por torre
// 6. Salir
// Ingrese Opcion:

Algoritmo conjunto_residencial

    Definir Habit Como Entero
    Definir torre, piso, apto, opcion Como Entero
    Definir total, sumaPiso Como Entero
	
    Dimension Habit[3,5,4] 
	
    Para torre = 0 Hasta 2 Hacer
        Para piso = 0 Hasta 4 Hacer
            Para apto = 0 Hasta 3 Hacer
                Habit[torre,piso,apto] = 0
            FinPara
        FinPara
    FinPara
	
    Repetir
		
        Escribir ""
        Escribir "========================================================"
        Escribir "              MENÚ DE CONJUNTO RESIDENCIAL              "
        Escribir "========================================================"
        Escribir " 1. Agregar habitantes a cada apartamento"
        Escribir " 2. Consultar número de habitantes por apartamento"
        Escribir " 3. Consultar la cantidad total de habitantes del conjunto"
        Escribir " 4. Consultar el promedio de habitantes por piso de cada torre"
        Escribir " 5. Consultar el promedio de habitantes por torre"
        Escribir " 6. Salir"
        Escribir "========================================================"
        Escribir ""
        Escribir Sin Saltar "Ingrese opción (1-6): "  
        Leer opcion
        Escribir ""
		
		
        Segun opcion Hacer
		
            1:
                Escribir "--------------------------------------------------------"
                Escribir "          Agregar habitantes a cada apartamento"
                Escribir "        (Se asignan valores aleatorios entre 1 y 5)"
                Escribir "--------------------------------------------------------"
				
                Para torre = 0 Hasta 2 Hacer
                    Para piso = 0 Hasta 4 Hacer
                        Para apto = 0 Hasta 3 Hacer
                            Habit[torre,piso,apto] = Aleatorio(1,5)
                        FinPara
                    FinPara
                FinPara
				
                Escribir ""
                Escribir "Se completaron los apartamentos con valores aleatorios (1-5)."
                Escribir ""
				
            2:
                Escribir "-------------------------------------------------------------"
                Escribir "        Consultar número de habitantes por apartamento"
                Escribir "  (Ingrese valores: Torre: 0-2, Piso: 0-4, Apartamento: 0-3)"
                Escribir "-------------------------------------------------------------"
                Escribir ""
                Escribir Sin Saltar "  Torre (0-2): "
                Leer torre
                Escribir Sin Saltar "  Piso  (0-4): "
                Leer piso
                Escribir Sin Saltar "  Apto  (0-3): "
                Leer apto
                Escribir ""
				
                Si torre >= 0 Y torre <= 2 Y piso >= 0 Y piso <= 4 Y apto >= 0 Y apto <= 3 Entonces
                    Escribir "Habitantes en Torre ", torre, "  Piso ", piso, "  Apto ", apto, " : ", Habit[torre,piso,apto]
                Sino
                    Escribir "Datos inválidos. Rangos: Torre: 0-2, Piso: 0-4, Apartamento: 0-3."
                FinSi
				
                Escribir ""

            3:
                Escribir "----------------------------------------------"
                Escribir "  Consultar total de habitantes del conjunto"
                Escribir "----------------------------------------------"
				
                total = 0
                Para torre = 0 Hasta 2 Hacer
                    Para piso = 0 Hasta 4 Hacer
                        Para apto = 0 Hasta 3 Hacer
                            total = total + Habit[torre,piso,apto]
                        FinPara
                    FinPara
                FinPara
				
                Escribir ""
                Escribir "Total de habitantes en el conjunto: ", total
                Escribir ""
				
            4:
                Escribir "-----------------------------------------------------"
                Escribir "  Promedio de habitantes por piso (por cada torre)"
                Escribir "-----------------------------------------------------"
				
                Para torre = 0 Hasta 2 Hacer
                    Escribir ""
                    Escribir "  Torre ", torre, ":"
                    Para piso = 0 Hasta 4 Hacer
                        sumaPiso = 0
                        Para apto = 0 Hasta 3 Hacer
                            sumaPiso = sumaPiso + Habit[torre,piso,apto]
                        FinPara
                        Escribir "    Piso ", piso, "  -  Promedio por apartamento: ", (sumaPiso / 4)
                    FinPara
                FinPara
				
                Escribir ""

            5:
                Escribir "------------------------------------------------------------------"
                Escribir "  Promedio de habitantes por torre (promedio de 20 apartamentos)"
                Escribir "------------------------------------------------------------------"
				
                Para torre = 0 Hasta 2 Hacer
                    total = 0
                    Para piso = 0 Hasta 4 Hacer
                        Para apto = 0 Hasta 3 Hacer
                            total = total + Habit[torre,piso,apto]
                        FinPara
                    FinPara
                    Escribir "  Torre ", torre, "  -  Promedio por torre: ", (total / 20)
                FinPara
				
                Escribir ""

            6:
                Escribir "========================================================"
                Escribir "            Saliendo del sistema. ¡Hasta luego!"
                Escribir "========================================================"
                Escribir ""
	
            De Otro Modo:
                Escribir "Opción inválida. Ingrese un número entre 1 y 6."
                Escribir ""
				
        FinSegun
		
    Hasta Que opcion = 6

FinAlgoritmo