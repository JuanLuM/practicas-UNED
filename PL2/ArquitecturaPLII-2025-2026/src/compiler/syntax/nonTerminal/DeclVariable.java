package compiler.syntax.nonTerminal;

import es.uned.lsi.compiler.semantic.type.TypeIF;

public class DeclVariable extends NonTerminal {

    private TypeIF type; 
    public DeclVariable(TypeIF type) {
        this.type = type;
    }  
    
    public TypeIF getType() {
        return type;
    }    
}
