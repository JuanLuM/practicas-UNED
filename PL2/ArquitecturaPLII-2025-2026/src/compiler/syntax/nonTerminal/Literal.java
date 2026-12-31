package compiler.syntax.nonTerminal;

public abstract class Literal extends NonTerminal {
    

    private String value;

    public Literal(String value) {
        this.value = value;
    }

    public String getValue() {
        return value;
    }

    public abstract int getType();
    public abstract String getTypeName();
    
}
