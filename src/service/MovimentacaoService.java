
package service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import javax.swing.JOptionPane;
import model.Caixa;
import model.Movimentacao;

public class MovimentacaoService {

    private final MovimentacaoDAO dao = new MovimentacaoDAO();
    private Caixa caixa = new Caixa();

    private List<Movimentacao> lista = new ArrayList<>();

    public MovimentacaoService() {
        atualizarLista();
    }

    private void atualizarLista() {
        try {
            lista = dao.listar();
            atualizarSaldo();
        } catch (Exception e) {
            JOptionPane.showMessageDialog(
                null,
                "Erro ao consultar movimentações: " + e.getMessage()
            );
        }
    }

    private void atualizarSaldo() {
        double saldo = 0;

        for (Movimentacao m : lista) {
            if (m.isReceita()) {
                saldo += m.getValor();
            } else {
                saldo -= m.getValor();
            }
        }

        caixa = new Caixa();
        if (saldo >= 0) {
            caixa.registrarEntrada(saldo);
        } else {
            caixa.registrarSaida(Math.abs(saldo));
        }
    }

    public void adicionar(Movimentacao m) {

        try {
            dao.cadastrar(m);
            atualizarLista();

        } catch (Exception e) {
            JOptionPane.showMessageDialog(
                null,
                "Não foi possível salvar a movimentação: "
                + e.getMessage()
            );
        }
    }

    public List<Movimentacao> listar() {
        atualizarLista();

        List<Movimentacao> resultado = new ArrayList<>(lista);

        resultado.sort(
            Comparator.comparing(Movimentacao::getData).reversed()
        );

        return resultado;
    }

    public List<Movimentacao> ultimas(int n) {
        List<Movimentacao> resultado = listar();

        return resultado.subList(
            0, Math.min(n, resultado.size())
        );
    }

    public List<Movimentacao> filtrar(String texto, String tipo) {

        String t = texto == null
                ? "" : texto.trim().toLowerCase();

        boolean todos = tipo == null
                || tipo.equals("Todos os tipos");

        List<Movimentacao> resultado = new ArrayList<>();

        for (Movimentacao m : listar()) {

            if (!t.isEmpty()
                    && !m.getDescricao().toLowerCase().contains(t)) {
                continue;
            }

            if (!todos && !m.getTipo().equals(tipo)) {
                continue;
            }

            resultado.add(m);
        }

        return resultado;
    }

    public double totalReceitas(LocalDate de, LocalDate ate) {
        return total(Movimentacao.RECEITA, de, ate);
    }

    public double totalDespesas(LocalDate de, LocalDate ate) {
        return total(Movimentacao.DESPESA, de, ate);
    }

    private double total(String tipo, LocalDate de, LocalDate ate) {

        double soma = 0;

        for (Movimentacao m : listar()) {

            if (!m.getTipo().equals(tipo)) {
                continue;
            }

            if (de != null && m.getData().isBefore(de)) {
                continue;
            }

            if (ate != null && m.getData().isAfter(ate)) {
                continue;
            }

            soma += m.getValor();
        }

        return soma;
    }

    public double saldoAtual() {
        atualizarLista();
        return caixa.consultarSaldo();
    }
}
