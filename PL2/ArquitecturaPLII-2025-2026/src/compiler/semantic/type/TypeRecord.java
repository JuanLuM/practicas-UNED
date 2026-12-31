package compiler.semantic.type;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import compiler.syntax.nonTerminal.DeclCampo;
import es.uned.lsi.compiler.semantic.ScopeIF;
import es.uned.lsi.compiler.semantic.type.TypeBase;
import es.uned.lsi.compiler.semantic.type.TypeIF;

/**
 * Class for TypeRecord.
 */

public class TypeRecord
    extends TypeBase
{   

    private List<DeclCampo> declCampos;
    
    private Map<String, TypeIF> tipos;
    private Map<String, Integer> offsets;

    private Integer size;
    /**
     * Constructor for TypeRecord.
     * @param scope The declaration scope.
     */
    public TypeRecord (ScopeIF scope)
    {
        super (scope);
    }

    /**
     * Constructor for TypeRecord.
     * @param scope The declaration scope.
     * @param name The name of the type.
     */
    public TypeRecord (ScopeIF scope, String name)
    {   
        super (scope, name);
    }
   
    /**
     * Constructor for TypeRecord.
     * @param record The record to copy.
     */
    public TypeRecord (TypeRecord record)
    {
        super (record.getScope (), record.getName ());
    } 

    public TypeRecord (ScopeIF scope, String name, List<DeclCampo> declCampos) {
        super(scope, name);
        this.declCampos = declCampos;

        this.tipos = new HashMap<>();
        this.offsets = new HashMap<>();

        int offset = 0;
        size = 0;
        for(DeclCampo dc:declCampos) {
            tipos.put(dc.getName().toLowerCase(), dc.getType());
            offsets.put(dc.getName().toLowerCase(),offset);

            System.out.println("offset " + name + "." + dc.getName() + ":" + offset + " fin " + (offset + dc.getType().getSize()));            

            offset = offset + dc.getType().getSize();
            size += dc.getType().getSize();
            
        }

        System.out.println("Tamaño del tipo " + name +": " + size);
    }

    public DeclCampo searchCampo(String name) {
        for(DeclCampo campo : declCampos) {
            if(campo.getName().equalsIgnoreCase(name)) {
                return campo;
            }
        }
        return null;
    }
    
    /**
     * Returns the size of the type.
     * @return the size of the type.
     */
    @Override
    public int getSize ()
    {
        return size;
    }

    public DeclCampo getField(String campo) {

        for(DeclCampo declCampo : declCampos) {
            if(declCampo.getName().equalsIgnoreCase(campo)) {
                return declCampo;
            }
        }
        return null;
    }

    public boolean containsField(String campo) {
        return getField(campo) != null;
    }


    // Este método hace lo mismo que getFieldOffset, solo que ya esta calculado al crear la expresion acceso registro
    public Integer getFieldPosition(String campo) {

        int position = 0;
         for(DeclCampo declCampo : declCampos) {
            if(declCampo.getName().equalsIgnoreCase(campo)) {
                return position;
            }
            position += declCampo.getType().getSize();
        }
        return -1;
    }


    public Map<String, TypeIF> getTipos() {
        return tipos;
    }
    public Map<String, Integer> getOffsets() {
        return offsets;
    }
    public TypeIF getFieldType(String campo) {
        return tipos.get(campo);
    }
    public Integer getFieldOffset(String campo) {
        System.out.println("Obteniendo offset del campo " + campo + " en el registro " + getName() + ": " + offsets.get(campo.toLowerCase()));
        return offsets.get(campo.toLowerCase());
    }
}