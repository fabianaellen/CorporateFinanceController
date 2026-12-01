package view;

import java.awt.Color;
import java.awt.Component;
import java.util.List;
import javax.swing.JLabel;
import javax.swing.JTable;
import javax.swing.SwingConstants;
import javax.swing.table.DefaultTableCellRenderer;
import javax.swing.table.DefaultTableModel;
import model.Movimentacao;

/** Apoio para as tabelas Descrição | Tipo | Valor | Data. */
public final class TabelaUtil {
    private TabelaUtil() { }

    public static void configurar(JTable t) {
        t.setRowHeight(34);
        t.setFont(new java.awt.Font("Segoe UI", 0, 14));
        t.getTableHeader().setFont(new java.awt.Font("Segoe UI", 1, 14));
        t.getTableHeader().setReorderingAllowed(false);
        t.getColumnModel().getColumn(0).setPreferredWidth(240);
        t.getColumnModel().getColumn(1).setCellRenderer(new TipoRender());
    }

    public static void carregar(JTable t, List<Movimentacao> lista) {
        DefaultTableModel m = (DefaultTableModel) t.getModel();
        m.setRowCount(0);
        for (Movimentacao x : lista) {
            m.addRow(new Object[]{x.getDescricao(), x.getTipo(), Util.moeda(x.getValor()), x.getData().format(Util.DATA)});
        }
    }

    /** Pinta a coluna Tipo de verde (Receita) ou vermelho (Despesa). */
    private static class TipoRender extends DefaultTableCellRenderer {
        @Override
        public Component getTableCellRendererComponent(JTable t, Object v, boolean sel, boolean foc, int r, int c) {
            JLabel l = (JLabel) super.getTableCellRendererComponent(t, v, false, false, r, c);
            boolean rec = Movimentacao.RECEITA.equals(v);
            l.setHorizontalAlignment(SwingConstants.CENTER);
            l.setOpaque(true);
            l.setBackground(rec ? Util.VERDE_FUNDO : Util.VERMELHO_FUNDO);
            l.setForeground(rec ? Util.VERDE : Util.VERMELHO);
            return l;
        }
    }
}
