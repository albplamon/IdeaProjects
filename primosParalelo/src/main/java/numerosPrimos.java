
import java.util.Collections;
import java.util.Scanner;

public class numerosPrimos {

    public static void main(String[] args) throws InterruptedException {

        Scanner sc = new Scanner(System.in);

        System.out.print("Introduce el número máximo (N): ");
        int n = sc.nextInt();

        System.out.print("Introduce el número de hilos: ");
        int cantidad = sc.nextInt();

        calculador[] hilos = new calculador[cantidad];

        listaPrimos lista = new listaPrimos();

        int parte = n / cantidad;
        int inicio = 1;

        long tiempoInicio = System.currentTimeMillis();

        for (int i = 0; i < cantidad; i++) {
            int fin;

            if (i == cantidad - 1) {
                fin = n;
            } else {
                fin = inicio + parte - 1;
            }

            hilos[i] = new calculador(inicio, fin, lista);
            hilos[i].start();

            inicio = fin + 1;
        }

        int totalPrimos = 0;

        for (int i = 0; i < cantidad; i++) {
            hilos[i].join();
            totalPrimos += hilos[i].getTotal();
        }

        long tiempoFin = System.currentTimeMillis();

        Collections.sort(lista.getPrimos());

        System.out.println("\nTotal de primos encontrados: " + totalPrimos);
        System.out.println("Primos guardados en la lista: " + lista.getCantidad());
        System.out.println("Lista de primos: " + lista.getPrimos());
        System.out.println("Tiempo total: " +
                (tiempoFin - tiempoInicio) + " ms");

        sc.close();
    }
}
