package compiler.syntax.nonTerminal;

import java.util.ArrayList;
import java.util.List;

public class ListaParametrosInvocacion extends NonTerminal {

    List<Expresion> listaParametrosInvocacion = new ArrayList<Expresion>();

    public void add(Expresion ex) {
        listaParametrosInvocacion.add(ex);
    }
    public List<Expresion> getLista() {
        return listaParametrosInvocacion;
    }
    
}
