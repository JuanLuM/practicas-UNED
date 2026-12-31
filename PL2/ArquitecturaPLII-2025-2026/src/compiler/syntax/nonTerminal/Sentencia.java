package compiler.syntax.nonTerminal;

import java.util.List;

import es.uned.lsi.compiler.semantic.type.TypeIF;

public abstract class Sentencia extends NonTerminal {

    // Creo que este metodo debe ser abstract
    // Para despues implementarlos en cada tipo de sentencia
    // de manera que una sentencia return devuelva true directamente
    // y las otras depende de si tienen sentencia return entre sus sentencias
    public abstract Boolean isReturn();

    public abstract TypeIF getReturnType();

    public abstract List<TypeIF> collectReturnTypes();

}
