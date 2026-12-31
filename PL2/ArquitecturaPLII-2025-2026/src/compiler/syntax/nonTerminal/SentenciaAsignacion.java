package compiler.syntax.nonTerminal;

import java.util.List;

import es.uned.lsi.compiler.intermediate.QuadrupleIF;

public class SentenciaAsignacion extends SentenciaNoReturn {

    private List<QuadrupleIF> intermediateCode;

    public SentenciaAsignacion(List<QuadrupleIF> intermediateCode) {
        this.intermediateCode = intermediateCode;
    }
    public List<QuadrupleIF> getIntermediateCode() {
        return intermediateCode;
    }
    public void setIntermediateCode(List<QuadrupleIF> intermediateCode) {
        this.intermediateCode = intermediateCode;
    }
    
}
