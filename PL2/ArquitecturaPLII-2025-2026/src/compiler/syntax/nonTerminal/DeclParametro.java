package compiler.syntax.nonTerminal;

import java.util.List;

import compiler.lexical.Token;
import es.uned.lsi.compiler.semantic.type.TypeIF;

public class DeclParametro extends NonTerminal{

    private List<Token> tokens;
    private TypeIF type;
    private Boolean isReference = false;

    public DeclParametro(List<Token> tokens, TypeIF type) {
        super();
        this.tokens = tokens;
        this.type = type;
    }

    public List<Token> getTokens() {
        return tokens;
    }
    public TypeIF getType() {
        return type;
    }

    public Boolean isReference() {
        return isReference;
    }
    public void setReference() {
        isReference = true;
    }

}
