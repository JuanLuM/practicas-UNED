package compiler.semantic.symbol;

import es.uned.lsi.compiler.semantic.ScopeIF;
import es.uned.lsi.compiler.semantic.symbol.SymbolBase;
import es.uned.lsi.compiler.semantic.type.TypeIF;

/**
 * Class for SymbolVariable.
 */

// TODO: Student work
//       Include properties to characterize parameters

public class SymbolParameter
    extends SymbolBase
{  
    Integer address = 0;
    boolean isReference = false;
   
    /**
     * Constructor for SymbolParameter.
     * @param scope The declaration scope.
     * @param name The symbol name.
     * @param type The symbol type.
     */
    public SymbolParameter (ScopeIF scope, 
                           String name,
                           TypeIF type)
    {
        super (scope, name, type);
    }

    public Integer getAddress() {
        return address;
    }

    public void setAddress(int address) {
        this.address = address;
    } 

    public boolean isReference() {
        return isReference;
    }
    public void setReference(boolean isReference) {
        this.isReference = isReference;
    }

    
}
