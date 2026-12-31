package compiler.syntax.nonTerminal;

import java.util.List;

public class DeclCampos extends NonTerminal {

    private List<DeclCampo> declCampos;

    public DeclCampos(List<DeclCampo> declCampos) {
        super();
        this.declCampos = declCampos;
    }

    public List<DeclCampo> getDeclCampos() {
        return declCampos;
    }
}
