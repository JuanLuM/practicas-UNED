package compiler.intermediate;

import compiler.semantic.type.TypeSimple;

public class IntegerValue extends Value {

    public IntegerValue(Integer value) {
        super(value);
    }

    public String getTypeName() {
        return TypeSimple.INTEGER_NAME;
    }
}
