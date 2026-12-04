import java.util.ArrayList;

public class listaPrimos {

    private ArrayList<Integer> primos = new ArrayList<>();

    public synchronized void agregar(int numero) {
        primos.add(numero);
    }

    public synchronized int getCantidad() {
        return primos.size();
    }

    public synchronized ArrayList<Integer> getPrimos() {
        return primos;
    }
}

