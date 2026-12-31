package compiler.semantic.type;

import es.uned.lsi.compiler.semantic.type.TypeIF;

public class TypeRecordField {

    TypeIF type;
    String name;

    public TypeRecordField(String name, TypeIF type) {
        this.name = name;
        this.type = type;
    }

}
