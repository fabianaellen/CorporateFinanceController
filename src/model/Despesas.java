package model;

public class Despesas {
    private String produtoComprado;
    private int quantidade;
    private double custo;

    public Despesas(String produtoComprado, int quantidade, double custo) {
        this.produtoComprado = produtoComprado;
        this.quantidade = quantidade;
        this.custo = custo;
    }

    public String getProdutoComprado() {
        return produtoComprado;
    }

    public int getQuantidade() {
        return quantidade;
    }

    public double getCusto() {
        return custo;
    }
    
}
