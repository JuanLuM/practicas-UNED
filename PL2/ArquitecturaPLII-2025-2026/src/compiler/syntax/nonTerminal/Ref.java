package compiler.syntax.nonTerminal;

import java.util.List;

import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.intermediate.TemporalIF;
import es.uned.lsi.compiler.semantic.type.TypeIF;

public class Ref extends NonTerminal {

    private List<QuadrupleIF> intermediateCode;
    private TemporalIF temporal;
    private Boolean isGlobal = false;
    
    private TypeIF type;
    public Ref(TypeIF type) {
        super();
        this.type = type;
    }
    public TypeIF getType() {
        return type;
    }
    public void setIntermediateCode(List<QuadrupleIF> intermediateCode) {
        this.intermediateCode = intermediateCode;
    }
    public void setTemporal(TemporalIF temporal) {
        this.temporal = temporal;
    }

    public List<QuadrupleIF> getIntermediateCode() {
        return intermediateCode;
    }
    public TemporalIF getTemporal() {
        return temporal;
    }
    public Boolean isGlobal() {
        return isGlobal;
    }
    public void setGlobal(Boolean isGlobal) {
        this.isGlobal = isGlobal;
    }
    
}
