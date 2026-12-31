package compiler.syntax.nonTerminal;

import java.util.ArrayList;
import java.util.List;

import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.semantic.type.TypeIF;

public class Sentencias extends NonTerminal {

    private List<Sentencia> sentencias = new ArrayList<>();
    private List<QuadrupleIF> intermediateCode;

    public List<QuadrupleIF> getIntermediateCode() {
        return intermediateCode;
    }

    public void setIntermediateCode(List<QuadrupleIF> intermediateCode) {
        this.intermediateCode = intermediateCode;
    }

    public Boolean hasReturn() {
        for(Sentencia sentencia : sentencias) {
            if( sentencia.isReturn() ) {
                return true;
            }
        }
        return false;
    }

    public TypeIF getReturnType() {
        for(Sentencia sentencia : sentencias) {
            if( sentencia.isReturn() ) {
                return sentencia.getReturnType();
            }
        }
        return null;
    }


    public void addSentencia(Sentencia sentencia) {
        sentencias.add(sentencia);
    }

    public List<TypeIF> collectReturnTypes() {
        List<TypeIF> returnTypes = new ArrayList<>();
        for(Sentencia sentencia : sentencias) {
            returnTypes.addAll(sentencia.collectReturnTypes());
        }
        return returnTypes;
    }

}
