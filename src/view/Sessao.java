package view;

import model.Usuario;
import service.AutenticacaoService;
import service.MovimentacaoService;

/** Dados compartilhados entre as telas (usuário logado e serviços). */
public final class Sessao {
    public static Usuario usuario;
    public static final AutenticacaoService auth = new AutenticacaoService();
    public static final MovimentacaoService movs = new MovimentacaoService();

    private Sessao() { }
}
