package view;

import java.awt.*;
import javax.swing.Icon;

/** Logo do sistema desenhado em Java2D (barras, seta e moeda). */
public class LogoIcon implements Icon {
    private final int tam;
    private final Color cor;

    public LogoIcon(int tam, Color cor) {
        this.tam = tam;
        this.cor = cor;
    }

    @Override public int getIconWidth() { return tam; }
    @Override public int getIconHeight() { return tam; }

    @Override
    public void paintIcon(Component c, Graphics g0, int x, int y) {
        Graphics2D g = (Graphics2D) g0.create();
        g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
        g.translate(x, y);
        g.scale(tam / 100.0, tam / 100.0);
        g.setColor(cor);
        g.fillRect(4, 60, 16, 35);
        g.fillRect(26, 45, 16, 50);
        g.fillRect(48, 30, 16, 65);
        g.setStroke(new BasicStroke(7, BasicStroke.CAP_ROUND, BasicStroke.JOIN_ROUND));
        g.drawLine(8, 40, 45, 18);
        g.drawLine(45, 18, 62, 28);
        g.drawLine(62, 28, 92, 8);
        g.fillPolygon(new int[]{96, 76, 92}, new int[]{4, 6, 24}, 3);
        g.fillOval(64, 58, 36, 36);
        g.setColor(Color.WHITE);
        g.setFont(new Font("SansSerif", Font.BOLD, 24));
        g.drawString("$", 75, 84);
        g.dispose();
    }
}
