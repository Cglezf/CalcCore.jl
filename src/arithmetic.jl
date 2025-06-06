# src/arithmetic.jl

"""
    Sobrecarga aritmética para tipos escalares definidos en `Scalar`.

Se definen `+`, `-`, `*`, `/`, `^` para operar entre `NumberScalar`, `ConstantScalar` y cualquier tipo `Real`.
Cada operación retorna un `NumberScalar` con el valor evaluado. Las operaciones con `SymbolicScalar` lanzan error
por no estar definidas en este módulo.
"""

import Base: +, -, *, /, ^

# -- Valor numérico base para cada tipo --
@inline _value(x::Real) = x
@inline _value(x::NumberScalar) = x.value
@inline _value(x::ConstantScalar) = x.value
@inline _value(x::SymbolicScalar) = error(
    "SymbolicScalar no tiene valor numérico. Usa SymbolicCore para operaciones simbólicas."
)

# -- Operación binaria genérica --
@inline _binop(op::Function, a, b) = NumberScalar(op(_value(a), _value(b)))

# -- Sobrecargas aritméticas: Scalar ⨯ Scalar --
@inline +(a::Scalar, b::Scalar) = _binop(+, a, b)
@inline -(a::Scalar, b::Scalar) = _binop(-, a, b)
@inline *(a::Scalar, b::Scalar) = _binop(*, a, b)
@inline /(a::Scalar, b::Scalar) = _binop(/, a, b)
@inline ^(a::Scalar, b::Scalar) = _binop(^, a, b)

# -- Sobrecargas aritméticas: Scalar ⨯ Real --
@inline +(a::Scalar, b::Real) = +(a, NumberScalar(b))
@inline +(a::Real, b::Scalar) = +(NumberScalar(a), b)
@inline -(a::Scalar, b::Real) = -(a, NumberScalar(b))
@inline -(a::Real, b::Scalar) = -(NumberScalar(a), b)
@inline *(a::Scalar, b::Real) = *(a, NumberScalar(b))
@inline *(a::Real, b::Scalar) = *(NumberScalar(a), b)
@inline /(a::Scalar, b::Real) = /(a, NumberScalar(b))
@inline /(a::Real, b::Scalar) = /(NumberScalar(a), b)
@inline ^(a::Scalar, b::Real) = ^(a, NumberScalar(b))
@inline ^(a::Real, b::Scalar) = ^(NumberScalar(a), b)
