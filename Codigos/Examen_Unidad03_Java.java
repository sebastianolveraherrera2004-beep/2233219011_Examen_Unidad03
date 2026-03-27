import java.io.BufferedReader;
	import java.io.InputStreamReader;
	import java.io.IOException;
public class Examenu3 {

	    private static BufferedReader reader = new BufferedReader(new InputStreamReader(System.in));

	    public static void main(String[] args) {
	        double fondo = 0, ventas = 0, gastos = 0, real = 0;
	        String opcion = "";

	        do {
	            opcion = mostrarMenu();
	            switch (opcion) {
	                case "1": fondo = solicitarMonto("Ingrese Fondo Inicial: "); break;
	                case "2": ventas = registrarMovimientos("VENTAS"); break;
	                case "3": gastos = registrarMovimientos("GASTOS"); break;
	                case "4": 
	                    real = solicitarMonto("Ingrese Efectivo Real: ");
	                    calcularCorte(fondo, ventas, gastos, real);
	                    break;
	                case "5": System.out.println("Cerrando sistema..."); break;
	                default: System.out.println("Opción inválida.");
	            }
	        } while (!opcion.equals("5"));
	    }

	    public static String mostrarMenu() {
	        System.out.print("\n1.Fondo 2.Ventas 3.Gastos 4.Corte 5.Salir\nSeleccione: ");
	        try {
	            return reader.readLine();
	        } catch (IOException e) {
	            return "";
	        }
	    }

	    public static double solicitarMonto(String mensaje) {
	        String entrada = "";
	        boolean valido = false;
	        double numero = 0;

	        while (!valido) {
	            System.out.print(mensaje);
	            try {
	                entrada = reader.readLine();
	                if (validarRegex(entrada)) {
	                    numero = Double.parseDouble(entrada);
	                    valido = true;
	                } else {
	                    System.out.println("(!) Error: Use solo números.");
	                }
	            } catch (IOException | NumberFormatException e) {
	                System.out.println("(!) Error de entrada.");
	            }
	        }
	        return numero;
	    }

	    public static double registrarMovimientos(String tipo) {
	        System.out.print("¿Cuántos movimientos de " + tipo + "?: ");
	        int cant = 0;
	        try {
	            cant = Integer.parseInt(reader.readLine());
	        } catch (Exception e) { cant = 0; }

	        double total = 0;
	        for (int i = 1; i <= cant; i++) {
	            total += solicitarMonto("Monto #" + i + ": ");
	        }
	        return total;
	    }

	    public static boolean validarRegex(String texto) {

	        return texto.matches("^[0-9]+(\\.[0-9]+)?$");
	    }

	    public static void calcularCorte(double f, double v, double g, double r) {
	        double teorico = (f + v) - g;
	        double dif = r - teorico;
	        System.out.printf("\n--- RESULTADO ---\nTeórico: $%.2f\nReal: $%.2f\n", teorico, r);
	        
	        if (Math.abs(dif) < 0.01) System.out.println("ESTADO: CUADRADO");
	        else if (dif > 0) System.out.printf("ESTADO: SOBRANTE DE $%.2f\n", dif);
	        else System.out.printf("ESTADO: FALTANTE DE $%.2f\n", Math.abs(dif));
	    }
	}