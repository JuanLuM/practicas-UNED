package compiler.syntax.nonTerminal;

import compiler.semantic.type.TypeSimple;

public class LiteralInteger extends Literal {
    
    public LiteralInteger(String value) {
        super(value);
    }

    @Override
    public int getType() {
        return TypeSimple.INTEGER;
    }

    @Override
    public String getTypeName() {
        return TypeSimple.INTEGER_NAME;
    }
    
}
