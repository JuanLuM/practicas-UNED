package compiler.syntax.nonTerminal;

import compiler.semantic.type.TypeSimple;

public class LiteralBoolean extends Literal {

    public LiteralBoolean(String value) {
        super(value);
    }

    @Override
    public int getType() {
        return TypeSimple.BOOLEAN;
    }

    @Override
    public String getTypeName() {
        return TypeSimple.BOOLEAN_NAME;
    }
    
}
