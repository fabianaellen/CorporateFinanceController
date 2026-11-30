package service;

import java.util.ArrayList;
import java.util.List;
import model.Usuario;

public class AutenticacaoService {
    private final List<Usuario> usuarios = new ArrayList<>();

    public AutenticacaoService() {
        usuarios.add(new Usuario("Administrador", "admin", "admin123", "Administrador"));
        usuarios.add(new Usuario("Maria", "maria", "1234", "Usuário"));
    }

    /** Retorna o usuário autenticado ou null. */
    public Usuario autenticar(String login, String senha) {
        for (Usuario u : usuarios) {
            if (u.getLogin().equalsIgnoreCase(login) && u.getSenha().equals(senha)) return u;
        }
        return null;
    }
}
