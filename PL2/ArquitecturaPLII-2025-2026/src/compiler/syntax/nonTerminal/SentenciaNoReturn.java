package compiler.syntax.nonTerminal;

import java.util.List;

import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.semantic.type.TypeIF;

public class SentenciaNoReturn extends Sentencia {

    private List<QuadrupleIF> intermediateCode;

    @Override
    public Boolean isReturn() {
        return false;
    }

    @Override
    public TypeIF getReturnType() {
        return null;
    }

    @Override
    public List<TypeIF> collectReturnTypes() {
        return List.of(); 
    }

    public List<QuadrupleIF> getIntermediateCode() {
        return intermediateCode;
    }

    public void setIntermediateCode(List<QuadrupleIF> intermediateCode) {
        this.intermediateCode = intermediateCode;
    }




}
