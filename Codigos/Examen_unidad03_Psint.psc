Algoritmo ArqueoDeCaja
	Definir opcionMenu Como Caracter
	Definir fondoInicial, totalVentas, totalGastos, efectivoReal Como Real

	fondoInicial <- 0
	totalVentas <- 0
	totalGastos <- 0
	efectivoReal <- 0
	
	Repetir
		opcionMenu <- MostrarMenu()
		
		Segun opcionMenu Hacer
			"1":
				fondoInicial <- SolicitarMonto("Ingrese el Fondo de Caja Inicial: ")
			"2":
				totalVentas <- RegistrarMovimientos("VENTAS")
			"3":
				totalGastos <- RegistrarMovimientos("GASTOS / RETIROS")
			"4":
				efectivoReal <- SolicitarMonto("Ingrese el Efectivo Real en Cajón: ")
				CalcularCorte(fondoInicial, totalVentas, totalGastos, efectivoReal)
			"5":
				Escribir "Saliendo del sistema... ¡Buen día!"
			De Otro Modo:
				Escribir "Opción no válida. Intente de nuevo."
				Esperar Tecla
		FinSegun
		
	Hasta Que opcionMenu = "5"
FinAlgoritmo

Funcion opcion <- MostrarMenu()
	Definir opcion Como Caracter
	Limpiar Pantalla
	Escribir "=== SISTEMA DE ARQUEO DE CAJA ==="
	Escribir "1. Ingresar Fondo de Caja Inicial"
	Escribir "2. Registrar Ventas del Turno"
	Escribir "3. Registrar Gastos / Retiros"
	Escribir "4. Realizar Corte de Caja (Resultado Final)"
	Escribir "5. Salir del Sistema"
	Escribir "Seleccione una opción: " Sin Saltar
	Leer opcion
FinFuncion

Funcion esValido <- ValidarNumero(texto)
	Definir esValido Como Logico
	Definir i, puntos Como Entero
	Definir carac Como Caracter
	
	esValido <- Verdadero
	puntos <- 0
	
	Si Longitud(texto) = 0 Entonces
		esValido <- Falso
	Sino
		Para i <- 0 Hasta Longitud(texto) - 1 Hacer
			carac <- Subcadena(texto, i, i)
			Si NO (carac >= "0" Y carac <= "9") Entonces
				Si carac = "." Entonces
					puntos <- puntos + 1
				Sino
					esValido <- Falso
				FinSi
			FinSi
		FinPara
	FinSi

	Si puntos > 1 Entonces esValido <- Falso FinSi
FinFuncion

Funcion monto <- SolicitarMonto(mensaje)
	Definir monto Como Real
	Definir entrada Como Caracter
	Definir correcto Como Logico
	
	Repetir
		Escribir mensaje Sin Saltar
		Leer entrada
		correcto <- ValidarNumero(entrada)
		Si NO correcto Entonces
			Escribir "Error: Entrada no válida. Use solo números (ej: 100.50)."
		FinSi
	Hasta Que correcto
	
	monto <- ConvertirANumero(entrada)
FinFuncion

Funcion totalAcumulado <- RegistrarMovimientos(tipoMovimiento)
	Definir totalAcumulado, montoMovimiento Como Real
	Definir cantStr Como Caracter
	Definir i, cantidad Como Entero
	
	totalAcumulado <- 0
	
	Escribir "--- Registro de ", tipoMovimiento, " ---"
	Repetir
		Escribir "¿Cuántos movimientos desea ingresar?: " Sin Saltar
		Leer cantStr
	Hasta Que ValidarNumero(cantStr)
	
	cantidad <- ConvertirANumero(cantStr)
	
	Para i <- 1 Hasta cantidad Hacer
		montoMovimiento <- SolicitarMonto("Monto del movimiento #" + ConvertirATexto(i) + ": ")
		totalAcumulado <- totalAcumulado + montoMovimiento
	FinPara
	
	Escribir "Total de ", tipoMovimiento, " registrado: $", totalAcumulado
	Escribir "Presione una tecla para continuar..."
	Esperar Tecla
FinFuncion

SubProceso CalcularCorte(fondo, ventas, gastos, efectivoFisico)
	Definir saldoTeorico, diferencia Como Real
	
	saldoTeorico <- (fondo + ventas) - gastos
	diferencia <- efectivoFisico - saldoTeorico
	
	Escribir "---------------------------------------"
	Escribir "RESUMEN DE ARQUEO"
	Escribir "Fondo Inicial: $", fondo
	Escribir "(+) Ventas:    $", ventas
	Escribir "(-) Gastos:    $", gastos
	Escribir "(=) Saldo en Libros: $", saldoTeorico
	Escribir "---------------------------------------"
	Escribir "Efectivo Real en Caja: $", efectivoFisico
	
	Si diferencia = 0 Entonces
		Escribir "RESULTADO: Corte CUADRADO (Diferencia: $0)."
	Sino
		Si diferencia > 0 Entonces
			Escribir "RESULTADO: SOBRANTE de $", diferencia
		Sino
			Escribir "RESULTADO: FALTANTE de $", abs(diferencia)
		FinSi
	FinSi
	Escribir "---------------------------------------"
	Escribir "Presione una tecla para volver al menú..."
	Esperar Tecla
FinSubProceso