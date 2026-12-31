package compiler.intermediate;

import java.util.List;
import compiler.syntax.nonTerminal.NonTerminal;
import es.uned.lsi.compiler.intermediate.QuadrupleIF;

public class IntermediateCode {

    public static final String ADD_INSTR 	    = "ADD";
    public static final String SUB_INSTR 	    = "SUB";
    public static final String AND_INSTR 	    = "AND";
    public static final String GR_INSTR 	    = "GR";
    public static final String NEQ_INSTR 	    = "NEQ";
    public static final String MULT_INSTR 	    = "MUL";
    public static final String MVA_INSTR	    = "MVA";
    public static final String MVP_INSTR 	    = "MVP";
    public static final String MV_INSTR         = "MV";
    public static final String STP_INSTR        = "STP";
    public static final String BRF_INSTR        = "BRF";
    public static final String BR_INSTR         = "BR";
    public static final String INL_INSTR        = "INL";
    public static final String RET_INSTR        = "RET";
    public static final String HLT_INSTR        = "HALT";
    public static final String WRTSTR_INSTR     = "WRITESTRING";
    public static final String WRTINT_INSTR     = "WRITEINT";
    public static final String DAT_INSTR        = "DATA";
    public static final String PRM_INSTR        = "PARAM";
    public static final String STARTSUB_INSTR   = "STARTSUBPROGRAM";
    public static final String VALORRET_INSTR   = "VALORRET";
    public static final String CALL_INSTR       = "CALL";
    public static final String VARSUB_INSTR     = "VARSUBPROGRAMA";
    public static final String PUNTSUB_INSTR    = "PUNTEROSUBPROGRAMA";
    public static final String FINSUB_INSTR     = "FINSUBPROGRAMA";
    public static final String DECLSUB_INSTR    = "DECLSUB";
    public static final String NOT_INSTR        = "NOT";
    public static final String COMMENT_INSTR    = "COMMENT";

    public static final String CADENA_NEMO      = "CADENA";

    public static final String LABEL_SKIP_GR    = "LABEL_SKIP_GR_";
    public static final String LABEL_SKIP_EQ    = "LABEL_SKIP_EQ_";
    public static final String LABEL_SKIP_NEQ   = "LABEL_SKIP_NEQ_";
    
    public static void printIntermediateCode(List<QuadrupleIF> intermediateCode, NonTerminal nonTerminal) {
    
        System.out.println("*** [CÓDIGO INTERMEDIO]: " + nonTerminal);

        for(QuadrupleIF cuadrupla: intermediateCode) {            
            System.out.println("*** \t"  /* + "\u001B[90m"*/ + cuadrupla /*+ "\u001B[34m"*/);
        }
    }

}
