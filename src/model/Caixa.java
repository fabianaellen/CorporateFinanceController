package model;

public class Caixa {
    private double saldo;

    public void registrarEntrada(double valor) {

        saldo += valor;

    }

    public void registrarSaida(double valor) {

        saldo -= valor;

    }

    public double consultarSaldo() {

        return saldo;

    }
    
}
