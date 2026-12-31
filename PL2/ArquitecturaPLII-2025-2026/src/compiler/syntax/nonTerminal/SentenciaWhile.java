package compiler.syntax.nonTerminal;

import java.util.List;

import es.uned.lsi.compiler.semantic.type.TypeIF;

public class SentenciaWhile extends SentenciaNoReturn {

    private Sentencias sentencias;

    public SentenciaWhile(Sentencias sentencias) {
        super();
        this.sentencias = sentencias;
    }

    @Override
    public List<TypeIF> collectReturnTypes() {
        return sentencias.collectReturnTypes();  
    }

}
