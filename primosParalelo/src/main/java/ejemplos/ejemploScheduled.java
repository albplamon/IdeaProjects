package ejemplos;

import java.util.concurrent.*;

public class ejemploScheduled {
    public static void main(String[] args) throws InterruptedException {
        ScheduledExecutorService sched = Executors.newScheduledThreadPool(1);

        sched.schedule(() -> System.out.println("Aviso único"), 2, TimeUnit.SECONDS);

        ScheduledFuture<?> periodica = sched.scheduleAtFixedRate(
                () -> System.out.println("Tick " + System.currentTimeMillis()),
                0, 1, TimeUnit.SECONDS);

        Thread.sleep(5000);
        periodica.cancel(false);
        sched.shutdown();
    }
}