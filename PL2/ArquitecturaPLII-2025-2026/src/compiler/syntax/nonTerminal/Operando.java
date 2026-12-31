package compiler.syntax.nonTerminal;

import java.util.List;

import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.intermediate.TemporalIF;
import es.uned.lsi.compiler.semantic.type.TypeIF;

public class Operando extends NonTerminal {
    TypeIF type;
    boolean isID = false;
    boolean isReference = false;
    boolean isGlobal = false;
    private List<QuadrupleIF> intermediateCode;
    private TemporalIF temporal;
    public Operando(TypeIF type) {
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

    public void setID() {
        isID = true;
    }

    public boolean isID() {
        return isID;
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
    
}
