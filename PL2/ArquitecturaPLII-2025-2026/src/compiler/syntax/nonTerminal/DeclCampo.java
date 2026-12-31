package compiler.syntax.nonTerminal;

import es.uned.lsi.compiler.semantic.type.TypeIF;

public class DeclCampo extends NonTerminal
{

    private TypeIF tipo;
    private String name;

    
    public DeclCampo (String name, TypeIF tipo)
    {
        super();
        this.name = name;
        this.tipo = tipo;
    }

    public TypeIF getType() {
        return tipo;
    }

    public String getName() {
        return name;
    }
  
}
