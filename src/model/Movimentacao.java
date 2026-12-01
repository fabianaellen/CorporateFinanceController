package model;

import java.time.LocalDate;

/** Lançamento financeiro (receita ou despesa) exibido nas telas. */
public class Movimentacao {
    public static final String RECEITA = "Receita";
    public static final String DESPESA = "Despesa";

    private final String descricao;
    private final String tipo;
    private final double valor;
    private final LocalDate data;

    public Movimentacao(String descricao, String tipo, double valor, LocalDate data) {
        this.descricao = descricao;
        this.tipo = tipo;
        this.valor = valor;
        this.data = data;
    }

    public String getDescricao() { return descricao; }
    public String getTipo() { return tipo; }
    public double getValor() { return valor; }
    public LocalDate getData() { return data; }
    public boolean isReceita() { return RECEITA.equals(tipo); }
}
