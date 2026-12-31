package compiler.intermediate;

import compiler.semantic.type.TypeSimple;

public class BooleanValue extends Value {

    public BooleanValue(Boolean value) {
        super(value);
    }

    public String getTypeName() {
        return TypeSimple.BOOLEAN_NAME;
    }

}
