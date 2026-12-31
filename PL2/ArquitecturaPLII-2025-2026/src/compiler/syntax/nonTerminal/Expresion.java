package compiler.syntax.nonTerminal;

import java.util.List;

import compiler.lexical.Token;
import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.intermediate.TemporalIF;
import es.uned.lsi.compiler.semantic.type.TypeIF;

public class Expresion extends NonTerminal {

    private TypeIF type;
    private List<QuadrupleIF> intermediateCode;
    private TemporalIF temporal;
    private boolean isID = false;
    private boolean isReference = false;
    private boolean isGlobal = false;
    private boolean isFunction = false;
    private Token token;

    public Expresion(TypeIF type) {
        super();
        this.type = type;
    }

    public TypeIF getType() {
        return type;
    }

    public void setIntermediateCode(List<QuadrupleIF> intermediateCode) {
        this.intermediateCode = intermediateCode;
    }

    public List<QuadrupleIF> getIntermediateCode() {
        return this.intermediateCode;
    }

    public void setTemporal(TemporalIF temporal) {
        this.temporal = temporal;
    }

    public TemporalIF getTemporal() {
        return this.temporal;
    }

    public boolean isID() {
        return isID;
    }
    public void setID(boolean isID) {
        this.isID = isID;
    }

    public boolean isReference() {
        return isReference;
    }
    public void setReference(boolean isReference) {
        this.isReference = isReference;
    }

    public boolean isGlobal() {
        return isGlobal;
    }

    public void setGlobal(boolean isGlobal) {
        this.isGlobal = isGlobal;
    }

    public void setIsFunction(boolean isFunction) {
        this.isFunction = isFunction;
    }

    public boolean isFunction() {
        return isFunction;
    }

    public Token getToken() {
        return token;
    }

    public void setToken(Token token) {
        this.token = token;
    }

    
}
