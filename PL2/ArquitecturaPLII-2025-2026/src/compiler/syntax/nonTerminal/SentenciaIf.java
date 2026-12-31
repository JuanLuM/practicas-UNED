package compiler.syntax.nonTerminal;

import java.util.List;

import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.semantic.type.TypeIF;

public class SentenciaIf extends Sentencia {

    private List<QuadrupleIF> intermediateCode;
    
    private Sentencias sentencias;
    private Sentencias sentenciasElse;

    public SentenciaIf(Sentencias sentencias) {
        this.sentencias = sentencias;
    }

    public SentenciaIf(Sentencias sentencias, Sentencias sentenciasElse) {
        this(sentencias);
        this.sentenciasElse = sentenciasElse;
    }

    @Override
    public Boolean isReturn() {

        // Si tiene else y hay return en el if y en el else -> tiene return.
        if(sentenciasElse != null) { 
            return sentencias.hasReturn() && sentenciasElse.hasReturn();
        }
        // Si no tiene else, puede no entrar en el if y por tanto, que tenga return el if no garantiza que tenga return la función.
        // Comprobar los casos en los que es seguro que entra en el if, se complicaria demasiado.
        return false;
       
    }

    @Override
    public TypeIF getReturnType() {
        if(isReturn()) {
            TypeIF sentenciasType = sentencias.getReturnType();
            TypeIF sentenciasElseType = sentenciasElse.getReturnType();

            if(!sentenciasType.equals(sentenciasElseType)) {
                return null; // Mirar si devolver aqui un tipo especial que identifique el error.
                             // No se soporta el polimorfismo, por tanto, esta comprobación está bien
            }
            return sentenciasType;
        }
        return null;
    }

    @Override
    public List<TypeIF> collectReturnTypes() {
        List<TypeIF> returnTypes = sentencias.collectReturnTypes();
        if(sentenciasElse != null) {
            returnTypes.addAll(sentenciasElse.collectReturnTypes());
        }
        return returnTypes;    
    }

    public List<QuadrupleIF> getIntermediateCode() {
        return intermediateCode;
    }

    public void setIntermediateCode(List<QuadrupleIF> intermediateCode) {
        this.intermediateCode = intermediateCode;
    }
}
