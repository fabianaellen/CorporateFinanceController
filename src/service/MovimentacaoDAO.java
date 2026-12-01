
package service;

import conexao.Conexao;
import model.Movimentacao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MovimentacaoDAO {

    public void cadastrar(Movimentacao m) throws SQLException {

        String sql = "INSERT INTO movimentacao "
                + "(descricao, tipo, valor, data_movimentacao) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con = Conexao.conectar();
             PreparedStatement stmt = con.prepareStatement(sql)) {

            stmt.setString(1, m.getDescricao());
            stmt.setString(2, m.getTipo());
            stmt.setDouble(3, m.getValor());
            stmt.setDate(4,
                    java.sql.Date.valueOf(m.getData()));

            stmt.executeUpdate();
        }
    }

    public List<Movimentacao> listar() throws SQLException {

        List<Movimentacao> lista = new ArrayList<>();

        String sql = "SELECT * FROM movimentacao "
                + "ORDER BY data_movimentacao DESC";

        try (Connection con = Conexao.conectar();
             PreparedStatement stmt = con.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                Movimentacao m = new Movimentacao(
                        rs.getString("descricao"),
                        rs.getString("tipo"),
                        rs.getDouble("valor"),
                        rs.getDate("data_movimentacao").toLocalDate()
                );

                lista.add(m);
            }
        }

        return lista;
    }
}
