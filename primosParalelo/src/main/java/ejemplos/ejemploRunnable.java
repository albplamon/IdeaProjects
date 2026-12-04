package ejemplos;

import java.util.concurrent.*;

public class ejemploRunnable {
    public static void main(String[] args) throws InterruptedException {
        ExecutorService pool = Executors.newFixedThreadPool(3);

        for (int i = 1; i <= 6; i++) {
            final int id = i;
            pool.execute(() -> System.out.println(
                    "Tarea " + id + " en " + Thread.currentThread().getName()));
        }

        pool.shutdown();
        pool.awaitTermination(1, TimeUnit.MINUTES);
    }
}