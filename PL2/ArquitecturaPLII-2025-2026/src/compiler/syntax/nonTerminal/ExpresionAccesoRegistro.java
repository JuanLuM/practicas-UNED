package compiler.syntax.nonTerminal;

import java.util.ArrayList;
import java.util.List;

import compiler.intermediate.Variable;
import compiler.lexical.Token;
import compiler.semantic.type.TypeRecord;
import es.uned.lsi.compiler.intermediate.IntermediateCodeBuilder;
import es.uned.lsi.compiler.intermediate.QuadrupleIF;
import es.uned.lsi.compiler.intermediate.TemporalFactory;
import es.uned.lsi.compiler.intermediate.TemporalIF;
import es.uned.lsi.compiler.semantic.ScopeManagerIF;
import es.uned.lsi.compiler.semantic.SemanticErrorManager;
import es.uned.lsi.compiler.semantic.symbol.SymbolIF;
import es.uned.lsi.compiler.semantic.type.TypeIF;
import compiler.intermediate.IntermediateCode;

public class ExpresionAccesoRegistro extends NonTerminal {

    private ExpresionAccesoRegistro expresionAccesoRegistro;
    private String id;
    private String campo;
    private TypeIF tipoObjeto;
    private Token token;
    private Token campoToken;
    private int offset = 0;
    private TemporalIF temporal;
    private List<QuadrupleIF> intermediateCode;

    private ScopeManagerIF scopeManager;

    public ExpresionAccesoRegistro(Token token, Token campoToken) {
        super();
        
        this.token = token;
        this.campoToken = campoToken;

        this.id = token.getLexema();
        this.campo = campoToken.getLexema();
    }

    public ExpresionAccesoRegistro(Token token, ExpresionAccesoRegistro expresionAccesoRegistro) {

        this(token, expresionAccesoRegistro.token);       
        this.expresionAccesoRegistro = expresionAccesoRegistro;
    }
    
    public ExpresionAccesoRegistro getExpresionAccesoRegistro() {
        return expresionAccesoRegistro;
    }

    public String getCampo() {
        return campo;
    }

    public String getId() {
        return id;
    }

    public Token getToken() {
        return token;
    }

    public Token getCampoToken() {
        return campoToken;
    }

    public TypeIF getType(ScopeManagerIF scopeManager, SemanticErrorManager semanticErrorManager) {
        this.scopeManager = scopeManager;

        if(!(tipoObjeto instanceof TypeRecord)) {
            semanticErrorManager.semanticFatalError("El tipo del objeto " + id + " no es un registro", token);
        }

        if(!((TypeRecord)tipoObjeto).containsField(campo)) { 
            semanticErrorManager.semanticFatalError("El campo " + campo + " no existe en el registro " + id + " de tipo " + tipoObjeto.getName(),token);
        }

        if(expresionAccesoRegistro == null) {
            return ((TypeRecord)tipoObjeto).getField(campo).getType(); 
        } else {
            expresionAccesoRegistro.setTipoNodo(((TypeRecord)tipoObjeto).getField(campo).getType()); 
            return expresionAccesoRegistro.getType(scopeManager, semanticErrorManager);
        }
    }

    public List<QuadrupleIF> getIntermediateCode() {
        return intermediateCode;
    }
    public List<QuadrupleIF> getIntermediateCode_Backup() {

        TemporalFactory tf = new TemporalFactory(scopeManager.getCurrentScope());
        IntermediateCodeBuilder icb = new IntermediateCodeBuilder(scopeManager.getCurrentScope());

        TemporalIF temp = tf.create();
        TemporalIF temp1 = tf.create();
        TemporalIF temp2 = tf.create();
        TemporalIF temp3 = tf.create();
        
        SymbolIF symbol = scopeManager.searchSymbol(id.toLowerCase());
        System.out.println("Buscando símbolo para el id: " + id + " " + symbol);
        Variable variable = new Variable(id, symbol.getScope());

        icb.addQuadruple(IntermediateCode.MVA_INSTR, temp1, variable); // direccion de la variable
        icb.addQuadruple(IntermediateCode.MV_INSTR, temp2, offset);    

        icb.addQuadruple(IntermediateCode.ADD_INSTR, temp3, temp1, temp2);
        icb.addQuadruple(IntermediateCode.MVP_INSTR, temp, temp3);

        temporal = temp3;

        intermediateCode = icb.create();
        
        return intermediateCode;
    }

    public TemporalIF getTemporal() {
        return temporal;
    }

    public void setTipoNodo(TypeIF tipoObjeto) {
        this.tipoObjeto = tipoObjeto;
    }

    public int getOffset(){
        return offset;
    }

    public int getOffset2() {
        if(expresionAccesoRegistro == null) {
            return ((TypeRecord)tipoObjeto).getFieldOffset(campo);
        }
        return ((TypeRecord)tipoObjeto).getFieldOffset(campo) + expresionAccesoRegistro.getOffset2();
    }

    public void calculaOffset() { // valorar si hago el trabajo en getOffset
        offset = ((TypeRecord)tipoObjeto).getFieldOffset(campo);
        if(expresionAccesoRegistro != null) {
            expresionAccesoRegistro.calculaOffset();
            offset += expresionAccesoRegistro.offset;
        }
    }

    @Override
    public String toString() {

        if(expresionAccesoRegistro == null) {
            return id + "." + campo;
        }
        return id + "." + expresionAccesoRegistro.toString();
    }
}
