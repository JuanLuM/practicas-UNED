package compiler.semantic.type;

import es.uned.lsi.compiler.semantic.ScopeIF;

public class TypeInteger extends TypeSimple {

    public TypeInteger(ScopeIF scope) {
        super(scope, TypeSimple.INTEGER_NAME);
    }
    
}
