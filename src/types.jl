# src/types.jl

"Tipo abstracto para representar un escalar matemático genérico"
abstract type Scalar end

"Representa un escalar puramente numérico"
struct NumberScalar <: Scalar
    value::Real
end

"Representa un escalar simbólico, como 'x'"
struct SymbolicScalar <: Scalar
    name::Symbol
end

"Representa una constante simbólica con valor numérico, como 'π = 3.14'"
struct ConstantScalar <: Scalar
    label::Symbol
    value::Real
end
