package compiler.code;

import java.util.Arrays;
import java.util.List;

import compiler.intermediate.BooleanValue;
import compiler.intermediate.IntegerValue;
import compiler.intermediate.IntermediateCode;
import compiler.intermediate.Value;
import compiler.intermediate.Temporal;
import compiler.intermediate.Label;
import compiler.semantic.symbol.SymbolParameter;
import compiler.semantic.symbol.SymbolVariable;
import compiler.semantic.type.TypeSimple;
import compiler.intermediate.Variable;

import es.uned.lsi.compiler.code.ExecutionEnvironmentIF;
import es.uned.lsi.compiler.code.MemoryDescriptorIF;
import es.uned.lsi.compiler.code.RegisterDescriptorIF;
import es.uned.lsi.compiler.intermediate.OperandIF;
import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.semantic.symbol.SymbolIF;

/**
 * Class for the ENS2001 Execution environment.
 */

public class ExecutionEnvironmentEns2001 
    implements ExecutionEnvironmentIF
{    
    private int labelCounter = 1;
    private int currentLevel = 0;
    private int previousLevel = 0;
    private final static int      MAX_ADDRESS = 65535; 
    private final static String[] REGISTERS   = {
       ".PC", ".SP", ".SR", ".IX", ".IY", ".A", 
       ".R0", ".R1", ".R2", ".R3", ".R4", 
       ".R5", ".R6", ".R7", ".R8", ".R9"
    };
    private static final Integer POSICION_ENLACE_ACCESO = 2;
    
    private RegisterDescriptorIF registerDescriptor;
    private MemoryDescriptorIF   memoryDescriptor;
    
    /**
     * Constructor for ENS2001Environment.
     */
    public ExecutionEnvironmentEns2001 ()
    {       
        super ();
    }
    
    /**
     * Returns the size of the type within the architecture.
     * @return the size of the type within the architecture.
     */
    @Override
    public final int getTypeSize (TypeSimple type)
    {      
        return 1;  
    }
    
    /**
     * Returns the registers.
     * @return the registers.
     */
    @Override
    public final List<String> getRegisters ()
    {
        return Arrays.asList (REGISTERS);
    }
    
    /**
     * Returns the memory size.
     * @return the memory size.
     */
    @Override
    public final int getMemorySize ()
    {
        return MAX_ADDRESS;
    }
           
    /**
     * Returns the registerDescriptor.
     * @return Returns the registerDescriptor.
     */
    @Override
    public final RegisterDescriptorIF getRegisterDescriptor ()
    {
        return registerDescriptor;
    }

    /**
     * Returns the memoryDescriptor.
     * @return Returns the memoryDescriptor.
     */
    @Override
    public final MemoryDescriptorIF getMemoryDescriptor ()
    {
        return memoryDescriptor;
    }

    /**
     * Translate a quadruple into a set of final code instructions. 
     * @param cuadruple The quadruple to be translated.
     * @return a quadruple into a set of final code instructions. 
     */
    @Override
    public final String translate (QuadrupleIF quadruple)
    {      
        //TODO: Student work.
        //TODO: CAMBIAR POR IF-ELSE IF.

        System.out.println("[TRANSLATE]: Traduciendo cuadrupla " + quadruple);

        if(quadruple.getOperation().equals(IntermediateCode.MV_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            OperandIF operand = quadruple.getFirstOperand();
            OperandIF result = quadruple.getResult();
            String operandString = translateOperand(operand);
            String resultString = translateOperand(result);
            

            if(operand instanceof Variable ) {
                Variable variable = (Variable)operand;
                SymbolIF symbol = variable.getScope().getSymbolTable().getSymbol(variable.getName().toLowerCase());
                int saltos = currentLevel - symbol.getScope().getLevel();
                String address = (symbol instanceof SymbolVariable)? ((SymbolVariable)symbol).getAddress().toString() : ((SymbolParameter)symbol).getAddress().toString();
                if(variable.isGlobal()) {
                    code.append("MOVE " + operandString + ", " + resultString );
                } else {
                    code.append("MOVE .IX, .R1\n");
                    while (saltos-->0) {
                        
                        code.append("SUB .R1, #" + POSICION_ENLACE_ACCESO + "\n");
                        code.append("MOVE [.A], .R1\n");
                    }
                    code.append("SUB .R1, #" + address + "\n");
                    code.append("MOVE [.A], " + resultString);
                } 

            } else {
                code.append("MOVE " + operandString + ", " + resultString );
            }
            
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.ADD_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String operand1 = translateOperand(quadruple.getFirstOperand());
            String operand2 = translateOperand(quadruple.getSecondOperand());
            String result = translateOperand(quadruple.getResult());
            code.append("ADD " + operand1 + ", " + operand2 + "\n");
            code.append("MOVE .A, " + result );
            
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.SUB_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String operand1 = translateOperand(quadruple.getFirstOperand());
            String operand2 = translateOperand(quadruple.getSecondOperand());
            String result = translateOperand(quadruple.getResult());
            code.append("SUB " + operand1 + ", " + operand2 + "\n");
            code.append("MOVE .A, " + result );
            
            return code.toString();
            
        } else if(quadruple.getOperation().equals(IntermediateCode.MULT_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String operand1 = translateOperand(quadruple.getFirstOperand());
            String operand2 = translateOperand(quadruple.getSecondOperand());
            String result = translateOperand(quadruple.getResult());
            code.append("MUL " + operand1 + ", " + operand2 + "\n");
            code.append("MOVE .A, " + result );
            
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.AND_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String operand1 = translateOperand(quadruple.getFirstOperand());
            String operand2 = translateOperand(quadruple.getSecondOperand());
            String result = translateOperand(quadruple.getResult());

            code.append("AND " + operand1 + ", " + operand2 + "\n");
            code.append("MOVE .A, " + result );
            
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.GR_INSTR)) {
            
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String operand1 = translateOperand(quadruple.getFirstOperand());
            String operand2 = translateOperand(quadruple.getSecondOperand());
            String result = translateOperand(quadruple.getResult());

            String label = IntermediateCode.LABEL_SKIP_GR + labelCounter++;

            // Este c?digo se puede hacer asumiendo 1 y con BP BNZ
            code.append("MOVE #0, " + result + "\n");
            code.append("CMP " + operand1 + ", " + operand2 + "\n");
            code.append("BN /" + label + "\n");
            code.append("BZ /" + label + "\n");
            code.append("MOVE #1, " + result + "\n" );
            code.append(label + ": NOP");

            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.NEQ_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String operand1 = translateOperand(quadruple.getFirstOperand());
            String operand2 = translateOperand(quadruple.getSecondOperand());
            String result = translateOperand(quadruple.getResult());
            String label = IntermediateCode.LABEL_SKIP_NEQ + labelCounter++;
            code.append("MOVE #0, " + result + "\n");
            code.append("CMP " + operand1 + ", " + operand2 + "\n");
            code.append("BZ /" + label + "\n");
            code.append("MOVE #1, " + result + "\n" );
            code.append(label + ": NOP");

            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.MVA_INSTR)) {
            
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");

            OperandIF operand = quadruple.getFirstOperand();
            OperandIF result = quadruple.getResult();
            String operandString = translateOperand(operand);
            String resultString = translateOperand(result);
            Variable variable = (Variable)operand;
            Temporal temporal = (Temporal)result;
            SymbolIF symbol = variable.getScope().getSymbolTable().getSymbol(variable.getName().toLowerCase());
            System.out.println("Symbol" + symbol);
            System.out.println("level " + symbol.getScope().getLevel());

            if(variable.isGlobal()) {
                SymbolVariable symbolVariable = (SymbolVariable)symbol;
                System.out.println("[C\u00D3DIGO INTERMEDIO]: Traduciendo operando variable '" + variable.getName() + "' con direcci\u00F3n " + symbolVariable.getAddress() + " y \u00E1mbito " + (variable.isGlobal() ? "global" : "local"));
                code.append("MOVE #" + symbolVariable.getAddress() + ", " + resultString);

            } else {

                Integer saltos = currentLevel - symbol.getScope().getLevel();
                if(symbol instanceof SymbolVariable) {
                    
                    code.append("MOVE .IX, .R1\n");
                    while (saltos-->0) {
                        // code.append("MOVE #-" + POSICION_ENLACE_ACCESO + "[.R1], .R1\n");
                        code.append("SUB .R1, #" + POSICION_ENLACE_ACCESO + "\n");
                        code.append("MOVE [.A], .R1\n");
                    }
                    code.append("SUB .R1, #" + ((SymbolVariable)symbol).getAddress() + "\n");
                    code.append("MOVE .A, " + resultString);

                } else if(symbol instanceof SymbolParameter ) {
                    // TODO: aqui ver si el simbolo es del mismo nivel que el actual

                    // SymbolParameter symbolParameter = (SymbolParameter)symbol;
                    code.append("MOVE .IX, .R1\n");
                    while (saltos-->0) {
                        // code.append("MOVE #-" + POSICION_ENLACE_ACCESO + "[.R1], .R1\n");
                        code.append("SUB .R1, #" + POSICION_ENLACE_ACCESO + "\n");
                        code.append("MOVE [.A], .R1\n");
                    }
                    code.append("SUB .R1, #" + ((SymbolParameter)symbol).getAddress() + "\n");
                    code.append("MOVE .A, " + resultString);
                }
            }

            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.MVP_INSTR)) {
            // MVP TR, TO
            // TO CONTIENE UNA DIRECCION
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");

            OperandIF operand = quadruple.getFirstOperand();
            OperandIF result = quadruple.getResult();
            Temporal operandTemporal = (Temporal)operand;
            Temporal resultTemporal = (Temporal)result;
            
            if(operandTemporal.getScope().getLevel() == 0) {
                code.append("MOVE #" + operandTemporal.getAddress() + ", .R2\n"); // LA DIRECCION QUE CONTIENE LA DIRECCION A R2
                code.append("MOVE [.R2], .R2\n"); // EL VALOR DE R2 QUE ES LA DIRECCION DEL PUNTERO A R2
                code.append("MOVE [.R2], /" + resultTemporal.getAddress() + "\n");// EL VALOR DONDE APUNTA EL PUNTERO A LA DIRECCION DEL TEMPORAL RESULTADO
            } else {
                code.append("MOVE #-" + operandTemporal.getAddress() + "[.IX], .R2\n");
                code.append("MOVE [.R2], #-" + resultTemporal.getAddress() + "[.IX]\n" );
            }

            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.STP_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");

            String operand = translateOperand(quadruple.getFirstOperand());
            String result = translateOperand(quadruple.getResult());

            code.append("MOVE " + result + ", .R3\n" );
            code.append("MOVE " + operand + ", [.R3]");

            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.BRF_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String result = translateOperand(quadruple.getResult());
            String label = quadruple.getFirstOperand().toString();
            code.append("CMP " + result + ", #0\n");
            code.append("BZ /" + label);
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.BR_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            
            String label = quadruple.getResult().toString();
            code.append("BR /" + label);

            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.INL_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");

            String label = quadruple.getResult().toString();
            code.append(label + ": NOP");

            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.RET_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            OperandIF result = quadruple.getResult();
            Temporal resultTemporal = (Temporal)result;
            String resultString = translateOperand(result);
            Label label = (Label)quadruple.getFirstOperand();

            code.append("MOVE " + resultString + ", [.IX]\n");
            code.append("BR /" + label);
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.HLT_INSTR)) {
            
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            code.append("HALT");

            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.WRTSTR_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String label = quadruple.getResult().toString();
            code.append("WRSTR /" + label);
            
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.WRTINT_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String result = translateOperand(quadruple.getResult());
            code.append("WRINT " + result);
            code.append("\nWRCHAR #10");
            
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.DAT_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            Value value = (Value)quadruple.getResult(); 

            code.append("RES " + value.getValue());

            return code.toString();
            
        } else if(quadruple.getOperation().equals(IntermediateCode.CADENA_NEMO)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String cadena = quadruple.getResult().toString();
            String label = quadruple.getFirstOperand().toString();
            code.append(label + ": DATA \"" + cadena + "\\n\""); 

            return code.toString();
            
        } else if(quadruple.getOperation().equals(IntermediateCode.STARTSUB_INSTR)) {

            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");

            IntegerValue integerValue = (IntegerValue)quadruple.getResult();
            Integer levelLlamada = (Integer)integerValue.getValue();
            Integer saltos = currentLevel - levelLlamada;

            code.append("MOVE .SP, .R0\n");
            code.append("PUSH #-1\n");//valor de retorno
            code.append("PUSH .SR\n");//registro de estado
            if(saltos == 0) { 
                code.append("PUSH .IX\n");//enlace de acceso
            } else { // ascendiente
                code.append("MOVE .IX, .R2\n");
                while(saltos-->0) {
                    code.append("SUB .R2, #" + POSICION_ENLACE_ACCESO + "\n");
                    code.append("MOVE [.A], .R2\n");
                }
                code.append("PUSH .R2\n");
            }
            code.append("PUSH .IX");//enlace de control
            // La dirección de retorno se apila cuando se llama a CALL despues de los parametros
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.PRM_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String result = translateOperand(quadruple.getResult());
            code.append("PUSH " + result);
            return code.toString();
        } else if(quadruple.getOperation().equals(IntermediateCode.CALL_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            String label = quadruple.getResult().toString();
            code.append("MOVE .R0, .IX\n");

            code.append("CALL /" + label + "\n");
            code.append("SUB .R7, #1\n"); //TODO: Hacer esto en el codigo del compilador y no en el codigo compilado.
            code.append("SUB .IX, .A\n");
            code.append("MOVE .A, .SP\n");
            code.append("POP .IX\n"); // enlace de control
            code.append("POP .R4\n"); // enlace de acceso
            code.append("POP .SR\n"); // registro de estado
            code.append("POP .R9");   // valor de retorno

            return code.toString();
        } else if(quadruple.getOperation().equals(IntermediateCode.VARSUB_INSTR)) { 
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n"); 
            code.append("PUSH #0 ");
            return code.toString();
        } else if(quadruple.getOperation().equals(IntermediateCode.PUNTSUB_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            OperandIF operand = quadruple.getFirstOperand();
            code.append("SUB .IX, #" + operand +"\n");
            code.append("MOVE .A, .SP");
            return code.toString();
        } else if(quadruple.getOperation().equals(IntermediateCode.FINSUB_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");

            Label label = (Label)quadruple.getResult();

            code.append(label + ": NOP\n");
            code.append("MOVE .SP, .R8\n");
            code.append("MOVE #" + quadruple.getFirstOperand() + ", .R6\n");
            code.append("MOVE #" + quadruple.getSecondOperand() + ", .R7\n");
            code.append("ADD .R6, .R7\n" );
            code.append("SUB .IX, .A\n");
            code.append("MOVE .A, .SP\n");      
            code.append("RET");
            currentLevel = previousLevel;
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.DECLSUB_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");

            String label = quadruple.getResult().toString();
            code.append(label + ": NOP");
            OperandIF firstOperand = quadruple.getFirstOperand();
            IntegerValue integerValue = (IntegerValue)firstOperand;
            previousLevel = currentLevel;
            currentLevel = (Integer)integerValue.getValue();
            return code.toString();

        } else if(quadruple.getOperation().equals(IntermediateCode.VALORRET_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");
            OperandIF result = quadruple.getResult();
            Temporal resultTemporal = (Temporal)result;

            //TODO: Cambiar por la instrucción traducida con translateOperand
            if(resultTemporal.getScope().getLevel() == 0) {
                code.append("MOVE .R9, /"+ resultTemporal.getAddress());
            } else {
                code.append("MOVE .R9, #-" + resultTemporal.getAddress() + "[.IX]");
            }
            return code.toString();
            
        } else if(quadruple.getOperation().equals(IntermediateCode.NOT_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.toString() + "\n");

            String operand = translateOperand(quadruple.getFirstOperand());
            String result = translateOperand(quadruple.getResult());

            code.append("XOR " + operand + ", #1\n");
            code.append("MOVE .A, " + result);

            return code.toString();
        } else if(quadruple.getOperation().equals(IntermediateCode.COMMENT_INSTR)) {
            StringBuffer code = new StringBuffer();
            code.append("; " + quadruple.getResult() + "\n");
            return code.toString();

        }

        return "; " + quadruple.toString(); 
    }

    private String translateOperand(OperandIF operand) {

        System.out.println("[TRANSLATE OPERAND]: " + operand);

        if(operand instanceof Variable) {
            Variable variable = (Variable)operand;
            SymbolIF symbol = variable.getScope().getSymbolTable().getSymbol(variable.getName().toLowerCase());

            if(variable.isGlobal()) {
                SymbolVariable symbolVariable = (SymbolVariable) symbol;
                return "/" + symbolVariable.getAddress();
            } 
            if(symbol instanceof SymbolVariable){
                SymbolVariable symbolVariable = (SymbolVariable)symbol;
                return "#-" + symbolVariable.getAddress() + "[.IX]";
            } else if (symbol instanceof SymbolParameter) {
                SymbolParameter symbolParameter = (SymbolParameter)symbol;
                return "#-" + symbolParameter.getAddress() + "[.IX]";
            }
        }

        if(operand instanceof BooleanValue) {
            BooleanValue booleanValue = (BooleanValue)operand;
            return "#" + ((boolean) booleanValue.getValue() ? "1" : "0");
        }

        if(operand instanceof Value) {
            Value value = (Value)operand;
            return "#" + value.getValue();
        }

        if(operand instanceof Temporal) {
            Temporal temporal = (Temporal)operand;
            if(temporal.getScope().getLevel() == 0) {
                return "/" + temporal.getAddress();
            }
            return "#-" + temporal.getAddress() + "[.IX]";
        }

        if(operand instanceof Label) {
            Label label = (Label)operand;
            return "/" + label.getName();
        }

        return "";
    }
}
