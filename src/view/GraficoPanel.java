package view;

import java.awt.*;
import java.awt.geom.AffineTransform;
import java.time.LocalDate;
import javax.swing.JPanel;
import service.MovimentacaoService;

/** Gráfico mensal: receitas (verde, para cima) e despesas (vermelho, para baixo). */
public class GraficoPanel extends JPanel {
    private static final String[] MESES = {"Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho",
        "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro"};
    private final double[] rec = new double[12];
    private final double[] des = new double[12];
    private int ano;

    public GraficoPanel() {
        setBackground(Color.WHITE);
    }

    public void carregar(MovimentacaoService movs, int ano) {
        this.ano = ano;
        for (int m = 1; m <= 12; m++) {
            LocalDate ini = LocalDate.of(ano, m, 1);
            LocalDate fim = ini.withDayOfMonth(ini.lengthOfMonth());
            rec[m - 1] = movs.totalReceitas(ini, fim);
            des[m - 1] = movs.totalDespesas(ini, fim);
        }
        repaint();
    }

    @Override
    protected void paintComponent(Graphics g0) {
        super.paintComponent(g0);
        Graphics2D g = (Graphics2D) g0.create();
        g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
        int w = getWidth(), h = getHeight();
        int margemBaixo = 58, topo = 18, esq = 10;
        double maxR = 0, maxD = 0;
        for (int i = 0; i < 12; i++) {
            maxR = Math.max(maxR, rec[i]);
            maxD = Math.max(maxD, des[i]);
        }
        if (maxR + maxD == 0) {
            g.setColor(Color.GRAY);
            g.setFont(new Font("Segoe UI", Font.PLAIN, 14));
            g.drawString(ano == 0 ? "Clique em Buscar para gerar o gráfico." : "Sem movimentações em " + ano + ".", 20, h / 2);
            g.dispose();
            return;
        }
        double escala = (h - margemBaixo - topo) / (maxR + maxD);
        int base = topo + (int) (maxR * escala);
        int slot = (w - esq) / 12;
        int larg = Math.max(8, slot / 2);
        g.setColor(Color.LIGHT_GRAY);
        g.drawLine(esq, base, w - 4, base);
        g.setFont(new Font("Segoe UI", Font.PLAIN, 11));
        FontMetrics fm = g.getFontMetrics();
        for (int i = 0; i < 12; i++) {
            int x = esq + i * slot + (slot - larg) / 2;
            if (rec[i] > 0) {
                int bh = Math.max(2, (int) (rec[i] * escala));
                g.setColor(Util.VERDE);
                g.fillRect(x, base - bh, larg, bh);
                g.setColor(Color.DARK_GRAY);
                String s = String.format("%.0f", rec[i]);
                g.drawString(s, x + (larg - fm.stringWidth(s)) / 2, base - bh - 3);
            }
            if (des[i] > 0) {
                int bh = Math.max(2, (int) (des[i] * escala));
                g.setColor(Color.RED);
                g.fillRect(x, base, larg, bh);
                g.setColor(Color.DARK_GRAY);
                String s = String.format("%.0f", des[i]);
                g.drawString(s, x + (larg - fm.stringWidth(s)) / 2, base + bh + 12);
            }
            AffineTransform old = g.getTransform();
            g.setColor(Color.DARK_GRAY);
            g.translate(x + larg / 2, h - margemBaixo + 20);
            g.rotate(-Math.PI / 4);
            g.drawString(MESES[i], -fm.stringWidth(MESES[i]) + 6, 0);
            g.setTransform(old);
        }
        g.dispose();
    }
}
