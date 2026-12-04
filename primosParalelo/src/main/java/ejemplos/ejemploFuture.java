package ejemplos;

import java.util.*;
import java.util.concurrent.*;

public class ejemploFuture {
    public static void main(String[] args) throws Exception {
        ExecutorService pool = Executors.newFixedThreadPool(4);

        List<Future<Integer>> resultados = new ArrayList<>();
        for (int n = 1; n <= 4; n++) {
            final int limite = n * 1000;
            resultados.add(pool.submit(() -> {
                int suma = 0;
                for (int i = 1; i <= limite; i++) suma += i;
                return suma;
            }));
        }

        for (Future<Integer> f : resultados) {
            try {
                System.out.println("Resultado: " + f.get(5, TimeUnit.SECONDS));
            } catch (ExecutionException e) {
                System.out.println("La tarea falló: " + e.getCause());
            } catch (TimeoutException e) {
                f.cancel(true);
            }
        }
        pool.shutdown();
    }
}