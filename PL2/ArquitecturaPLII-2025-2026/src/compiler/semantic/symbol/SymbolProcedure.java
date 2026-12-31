package compiler.semantic.symbol;

import java.util.List;

import compiler.syntax.nonTerminal.Expresion;
import compiler.syntax.nonTerminal.ListaParametrosInvocacion;
import es.uned.lsi.compiler.semantic.ScopeIF;
import es.uned.lsi.compiler.semantic.symbol.SymbolBase;
import es.uned.lsi.compiler.semantic.type.TypeIF;

/**
 * Class for SymbolProcedure.
 */

// TODO: Student work
//       Include properties to characterize procedure calls

public class SymbolProcedure
    extends SymbolBase
{
    
    private List<SymbolParameter> parameters;
    /**
     * Constructor for SymbolProcedure.
     * @param scope The declaration scope.
     * @param name The symbol name.
     * @param type The symbol type.
     */
    public SymbolProcedure (ScopeIF scope, 
                            String name,
                            TypeIF type)
    {
        super (scope, name, type);
    } 

    public SymbolProcedure (ScopeIF scope, 
                           String name,
                           TypeIF type,
                           List<SymbolParameter> parameters)
    {
        super (scope, name, type);
        this.parameters = parameters;
    }

    public void setParameters(List<SymbolParameter> parameters) {
        this.parameters = parameters;
    }

    public List<SymbolParameter> getParameters() {
        return parameters;
    }

    public Boolean isCompatible(List<Expresion> expresionesEnLlamada) {

        if(parameters.size() != expresionesEnLlamada.size()) {
            return false;
        } else {
            for(int i = 0; i < parameters.size(); i++) {
                System.out.println(parameters.get(i).getType().getName() + " equals "+ expresionesEnLlamada.get(i).getType().getName() + ": " + parameters.get(i).getType().equals(expresionesEnLlamada.get(i).getType()));
                if(!parameters.get(i).getType().equals(expresionesEnLlamada.get(i).getType()) || (parameters.get(i).isReference() == true && !expresionesEnLlamada.get(i).isID())) { // TODO: asegurarme de que da un resultado correcto, si no hacerlo con los nombres de los tipos
                    return false;
                }
            }
        }
        return true;
    }

    public Boolean isCompatible(ListaParametrosInvocacion listaParametrosInvocacion) {

        List<Expresion> expresionesEnLlamada = listaParametrosInvocacion.getLista();

        if(parameters.size() != expresionesEnLlamada.size()) {
            return false;
        } else {
            for(int i = 0; i < parameters.size(); i++) {
                System.out.println(parameters.get(i).getType().getName() + " equals "+ expresionesEnLlamada.get(i).getType().getName() + ": " + parameters.get(i).getType().equals(expresionesEnLlamada.get(i).getType()));
                System.out.println(parameters.get(i).isReference() + " is reference, and " + expresionesEnLlamada.get(i).isID() + " is ID"); 
                System.out.println(parameters.get(i).getName() + "  " + expresionesEnLlamada.get(i));   
                if(!parameters.get(i).getType().equals(expresionesEnLlamada.get(i).getType()) || (parameters.get(i).isReference() == true && !expresionesEnLlamada.get(i).isID()) ) { // TODO: asegurarme de que da un resultado correcto, si no hacerlo con los nombres de los tipos
                    return false;
                }
            }
        }
        return true;
    }
}
