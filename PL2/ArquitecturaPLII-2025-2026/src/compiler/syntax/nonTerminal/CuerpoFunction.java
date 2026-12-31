package compiler.syntax.nonTerminal;

public class CuerpoFunction extends NonTerminal  {

    private String idString;
    private Sentencias sentencias;
    
    public CuerpoFunction(String id, Sentencias sentencias) {
        super();
        idString = id;
        this.sentencias = sentencias;
    }

    public String getIdString() {
        return idString;
    }

    public Sentencias getSentencias() {
        return sentencias;
    }
}
