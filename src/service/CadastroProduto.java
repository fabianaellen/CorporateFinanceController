package service;

import model.Produto;

public class CadastroProduto {
    public void cadastrar(Produto produto){

        System.out.println("====================================");
        System.out.println("CADASTRO DE PRODUTO");
        System.out.println("====================================");
        System.out.println("Nome: " + produto.getNome());
        System.out.println("Preço: R$ " + produto.getPreco());
        System.out.println("Quantidade: " + produto.getQuantidade());
        System.out.println("Categoria: " + produto.getCategoria());
        System.out.println("Entrega: " + produto.getDataEntrega());
        System.out.println("Observação: " + produto.getObservacao());
        System.out.println();
        System.out.println("Produto cadastrado com sucesso!");
    }

    
}
