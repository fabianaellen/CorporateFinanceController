package view;

import java.awt.Color;
import java.text.NumberFormat;
import java.text.ParseException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.format.ResolverStyle;
import java.util.Locale;
import javax.swing.JFormattedTextField;
import javax.swing.JFrame;
import javax.swing.text.MaskFormatter;

/** Funções de apoio das telas. */
public final class Util {
    public static final Color VERDE = new Color(0x00A650);
    public static final Color VERMELHO = new Color(0xD00000);
    public static final Color VERDE_FUNDO = new Color(0xA0CDB0);
    public static final Color VERMELHO_FUNDO = new Color(0xEFB0B0);

    private static final NumberFormat MOEDA = NumberFormat.getCurrencyInstance(Locale.forLanguageTag("pt-BR"));
    public static final DateTimeFormatter DATA =
            DateTimeFormatter.ofPattern("dd/MM/uuuu").withResolverStyle(ResolverStyle.STRICT);

    private Util() { }

    public static String moeda(double v) {
        return MOEDA.format(v).replace(' ', ' ');
    }

    /** Retorna null se a data for inválida. */
    public static LocalDate lerData(String s) {
        try {
            return LocalDate.parse(s.trim(), DATA);
        } catch (DateTimeParseException e) {
            return null;
        }
    }

    /** Aceita "1.250,50", "1250,50" ou "1250.50". Retorna null se inválido. */
    public static Double lerValor(String s) {
        String t = s.trim().replace("R$", "").replace(" ", "");
        if (t.isEmpty()) return null;
        if (t.contains(",")) t = t.replace(".", "").replace(',', '.');
        try {
            return Double.parseDouble(t);
        } catch (NumberFormatException e) {
            return null;
        }
    }

    /** Aplica a máscara ##/##/#### a um campo. */
    public static void mascaraData(JFormattedTextField campo) {
        try {
            MaskFormatter m = new MaskFormatter("##/##/####");
            m.setPlaceholderCharacter('_');
            m.install(campo);
        } catch (ParseException ignorada) {
            // sem máscara, a validação da data continua funcionando
        }
    }

    /** Tamanho útil da janela (área de conteúdo), centralizada e fixa. */
    public static void prepararJanela(JFrame f, int largura, int altura) {
        f.getContentPane().setBackground(Color.WHITE);
        f.getContentPane().setPreferredSize(new java.awt.Dimension(largura, altura));
        f.setResizable(false);
        f.pack();
        f.setLocationRelativeTo(null);
    }
}
