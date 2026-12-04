
class calculador extends Thread {

    private int inicio;
    private int fin;
    private int total = 0;
    private listaPrimos lista;

    public calculador(int inicio, int fin, listaPrimos lista) {
        this.inicio = inicio;
        this.fin = fin;
        this.lista = lista;
    }

    public void run() {
        for (int i = inicio; i <= fin; i++) {
            boolean primo = true;

            if (i < 2) {
                primo = false;
            } else {
                for (int j = 2; j < i; j++) {
                    if (i % j == 0) {
                        primo = false;
                        break;
                    }
                }
            }

            if (primo) {
                total++;
                lista.agregar(i);
            }
        }

        System.out.println("Hilo [" + getName() + "] calculó " + total +
                " primos en el rango [" + inicio + " - " + fin + "]");
    }

    public int getTotal() {
        return total;
    }
}


