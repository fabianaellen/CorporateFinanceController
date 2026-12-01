package model;
public class Produto {
    private String nome;
    private double preco;
    private int quantidade;
    private String categoria;
    private String dataEntrega;
    private String observacao;

    public Produto(String nome, double preco, int quantidade, String categoria, String dataEntrega, String observacao) {
        this.nome = nome;
        this.preco = preco;
        this.quantidade = quantidade;
        this.categoria = categoria;
        this.dataEntrega = dataEntrega;
        this.observacao = observacao;
    }

    public String getNome() {
        return nome;
    }

    public double getPreco() {
        return preco;
    }

    public int getQuantidade() {
        return quantidade;
    }

    public String getCategoria() {
        return categoria;
    }

    public String getDataEntrega() {
        return dataEntrega;
    }

    public String getObservacao() {
        return observacao;
    }
    
}
