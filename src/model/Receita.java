package model;

public class Receita {
    private String venda;
    private String produto;
    private double valorVenda;

    public Receita(String venda, String produto, double valorVenda) {
        this.venda = venda;
        this.produto = produto;
        this.valorVenda = valorVenda;
    }

    public String getVenda() {
        return venda;
    }

    public String getProduto() {
        return produto;
    }

    public double getValorVenda() {
        return valorVenda;
    }
    
    
}
