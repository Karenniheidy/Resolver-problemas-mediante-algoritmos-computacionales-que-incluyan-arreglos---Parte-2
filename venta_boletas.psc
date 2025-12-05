// 8. Diseñe un algoritmo para organizar la venta de boletas en línea para el ingreso a un concierto, cada persona que desee ingresar debe presentar su cédula de ciudadanía,
// el algoritmo debe leer y agregar a un arreglo el número del documento de identidad. En el caso de que la identificación ya exista en el arreglo, debe mostrar un mensaje
// que rechace la venta de la boleta, en el momento que la venta se realice, el algoritmo debe permitir que lea la cantidad total de boletas que se compra (no mayor a 4) y
// reste de la cantidad disponible, cuando esta cantidad llegue a cero, muestre un mensaje y finalice. La solución debe incluir un menú de opciones que le permita realizar
// las tareas.

Algoritmo venta_boletas
	
    Definir maxClientes Como Entero
    Definir cedulas Como Entero
    Definir total, opcion, ced, cant, i Como Entero
    Definir disponible Como Entero
	
    maxClientes <- 1000

    Dimension cedulas[maxClientes]
	
    Escribir "Ingrese la cantidad inicial de boletas disponibles:"
    Leer disponible
	
    Total <- 0
	
    Repetir
		
        Escribir ""
        Escribir "===================================================="
        Escribir "               SISTEMA DE VENTA DE BOLETAS          "
        Escribir "===================================================="
        Escribir " 1. Vender boleta(s)"
        Escribir " 2. Mostrar compradores"
        Escribir " 3. Salir"
        Escribir "===================================================="
        Escribir ""
		
        Escribir Sin Saltar "Opción: "   
        Leer opcion
        Escribir ""
		
		
        Segun opcion Hacer
			
            1:
                Si disponible = 0 Entonces
                    Escribir "No hay boletas disponibles."
                Sino
					
                    Escribir Sin Saltar "Ingrese número de cédula: "
                    Leer ced
                    Escribir ""
					
                    i <- 0
                    Mientras i < total Y cedulas[i] <> ced Hacer
                        i <- i + 1
                    FinMientras
					
                    Si i < total Entonces
                        Escribir "Venta rechazada: esta cédula ya realizó una compra."
                    Sino
			
                        Repetir
                            Escribir Sin Saltar "Cantidad a comprar (1-4): "
                            Leer cant
                            Si cant < 1 O cant > 4 Entonces
                                Escribir "  Cantidad inválida. Debe ser entre 1 y 4."
                            FinSi
                        Hasta Que cant >= 1 Y cant <= 4
					
                        Si cant > disponible Entonces
                            Escribir "No hay suficientes boletas. Disponibles: ", disponible
                        Sino
                            cedulas[total] <- ced
                            total <- total + 1
                            disponible <- disponible - cant
							
                            Escribir "Venta realizada. Boletas restantes: ", disponible
							
                            Si disponible = 0 Entonces
                                Escribir "Las boletas se han agotado."
                            FinSi
                        FinSi
						
                    FinSi
                FinSi
				
            2:
                Si total = 0 Entonces
                    Escribir "No hay compradores registrados."
                Sino
                    Escribir "Lista de compradores registrados:"
                    Escribir "--------------------------------"
					
                    Para i = 0 Hasta total - 1 Hacer
                        Escribir "Comprador ", i, ": , Cédula: ", cedulas[i]
                    FinPara
					
                FinSi
                Escribir ""
			
            3:
                Escribir "Saliendo del sistema de ventas..."
				
            De Otro Modo:
                Escribir "Opción inválida. Ingrese 1, 2 o 3."
                Escribir ""
				
        FinSegun
		
		
    Hasta Que opcion = 3 O Disponible = 0

FinAlgoritmo