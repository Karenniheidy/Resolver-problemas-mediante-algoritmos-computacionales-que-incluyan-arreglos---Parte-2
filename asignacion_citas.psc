// 11. Diseñe un algoritmo para organizar la asignación diaria de citas de un médico especialista quien atiende máximo 8 citas al día, con duración de 60 minutos por cada paciente.
// El paciente que desea solicitar una cita debe ingresar su número de cedula de ciudadanía, el algoritmo lee y agrega la información a una matriz, por ejemplo:

// Asignación de Citas:
// La solución debe mostrar un menú de opciones que desde dicho menú pueda asignar la cita, consultar citas asignadas de forma completa o consular cita por número de documento, o
// consultar cita por hora.

Algoritmo asignacion_citas
	
    Definir citas Como Entero
    Definir i, opcion, ced, hora Como Entero
	
    Dimension citas[8]
	
    Para i = 0 Hasta 7 Hacer
        citas[i] = 0
    FinPara
	
    Repetir
		
        Escribir ""
        Escribir "===================== MENÚ ====================="
        Escribir "  1. Asignar cita"
        Escribir "  2. Mostrar todas las citas"
        Escribir "  3. Buscar cita por cédula"
        Escribir "  4. Buscar cita por hora"
        Escribir "  5. Salir"
        Escribir "================================================="
        Escribir ""
        Escribir Sin Saltar "Seleccione una opción (1-5): "
        Leer opcion
        Escribir ""
		
		
        Segun opcion Hacer
			
            1:
                Escribir "=============================================="
                Escribir "             ASIGNACIÓN DE CITA"
                Escribir "=============================================="
                Escribir Sin Saltar "Ingrese cédula, por favor: "
                Leer ced
                Escribir ""
			
                i = 0
                Mientras i < 8 Y citas[i] <> ced Hacer
                    i = i + 1
                FinMientras
				
                Si i < 8 Entonces
                    Escribir "Esta cédula ya tiene una cita en la hora ", i
                Sino
                    Escribir Sin Saltar "Ingrese hora (0 a 7): "
                    Leer hora
                    Escribir ""
					
                    Si hora >= 0 Y hora <= 7 Entonces
						
                        Si citas[hora] = 0 Entonces
                            citas[hora] = ced
                            Escribir "La cita quedó agendada exitosamente en la hora ", hora
                        Sino
                            Escribir "No se puede asignar: la hora está ocupada."
                        FinSi
						
                    Sino
                        Escribir "Hora inválida."
                    FinSi
                FinSi
				
                Escribir ""
				
            2:
                Escribir "=============================================="
                Escribir "                LISTADO DE CITAS"
                Escribir "=============================================="
				
                Para i = 0 Hasta 7 Hacer
                    Si citas[i] = 0 Entonces
                        Escribir "Hora ", i, " : Libre"
                    Sino
                        Escribir "Hora ", i, " : Cédula ", citas[i]
                    FinSi
                FinPara
				
                Escribir ""

            3:
                Escribir "=============================================="
                Escribir "          BÚSQUEDA DE CITA POR CÉDULA"
                Escribir "=============================================="
                Escribir Sin Saltar "Ingrese cédula a buscar: "
                Leer ced
                Escribir ""
				
                i = 0
                Mientras i < 8 Y citas[i] <> ced Hacer
                    i = i + 1
                FinMientras
				
                Si i < 8 Entonces
                    Escribir "La cédula ", ced, " tiene cita en la hora ", i
                Sino
                    Escribir "No existe una cita registrada para esta cédula."
                FinSi
				
                Escribir ""
				
            4:
                Escribir "=============================================="
                Escribir "          BÚSQUEDA DE CITA POR HORA"
                Escribir "=============================================="
				
                Escribir Sin Saltar "Ingrese hora (0 a 7): "
                Leer hora
                Escribir ""
				
                Si hora >= 0 Y hora <= 7 Entonces
					
                    Si citas[hora] = 0 Entonces
                        Escribir "Hora ", hora, " : Libre"
                    Sino
                        Escribir "Hora ", hora, " : Cédula ", citas[hora]
                    FinSi
					
                Sino
                    Escribir "Hora inválida."
                FinSi
				
                Escribir ""

            5:
                Escribir "Saliendo del sistema de asignación de citas."
                Escribir ""
				

            De Otro Modo:
                Escribir "Opción inválida. Intente nuevamente."
                Escribir ""
				
        FinSegun
		
    Hasta Que opcion = 5

FinAlgoritmo