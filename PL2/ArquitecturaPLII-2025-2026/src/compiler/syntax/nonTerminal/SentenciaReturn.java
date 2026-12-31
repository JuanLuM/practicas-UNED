package compiler.syntax.nonTerminal;

import java.util.List;

import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.semantic.type.TypeIF;

public class SentenciaReturn extends Sentencia {

    private TypeIF type;
    private List<QuadrupleIF> intermediateCode;


    public SentenciaReturn(TypeIF type) {
        this.type = type;
    }

    @Override
    public Boolean isReturn() {
        return true;
    }

    @Override
    public TypeIF getReturnType() {
        return type;
        
    }

    @Override
    public List<TypeIF> collectReturnTypes() {
        return List.of(type); // Devolvemos una lista con el tipo de return de esta sentencia, para que luego se puedan comparar con los tipos de return de otras sentencias.
    }

    public List<QuadrupleIF> getIntermediateCode() {
        return intermediateCode;
    }

    public void setIntermediateCode(List<QuadrupleIF> intermediateCode) {
        this.intermediateCode = intermediateCode;
    }

    

}
