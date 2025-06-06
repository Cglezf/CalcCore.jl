# src/comparison.jl

"""
    Sobrecarga de comparaciones para tipos escalares definidos.

Define `==`, `<`, `>`, `<=`, `>=` para comparar NumberScalar, ConstantScalar, y Float64.
La sobrecarga retorna `Bool` y habilita la comparación lógica entre entidades escalares.
"""

import Base: ==, <, >, <=, >=, isapprox

# -- Igualdad y desigualdad (NumberScalar vs ConstantScalar)--
@inline ==(a::NumberScalar, b::NumberScalar) = a.value == b.value
@inline ==(a::ConstantScalar, b::ConstantScalar) = a.value == b.value && a.label == b.label
@inline ==(a::NumberScalar, b::ConstantScalar) = a.value == b.value
@inline ==(a::ConstantScalar, b::NumberScalar) = a.value == b.value

# -- Igualdad y desigualdad (float vs Scalar) --
@inline ==(a::NumberScalar, b::Float64) = a.value == b
@inline ==(a::Float64, b::NumberScalar) = a == b.value
@inline ==(a::ConstantScalar, b::Float64) = a.value == b
@inline ==(a::Float64, b::ConstantScalar) = a == b.value

# -- Igualdad y desigualdad (integer vs Scalar) --
@inline ==(a::NumberScalar, b::Integer) = a.value == b
@inline ==(a::Integer, b::NumberScalar) = a == b.value
@inline ==(a::ConstantScalar, b::Integer) = a.value == b
@inline ==(a::Integer, b::ConstantScalar) = a == b.value

# -- Relaciones (NumberScalar vs ConstantScalar) --
@inline <(a::NumberScalar, b::NumberScalar) = a.value < b.value
@inline <(a::ConstantScalar, b::ConstantScalar) = a.value < b.value && a.label < b.label
@inline <(a::NumberScalar, b::ConstantScalar) = a.value < b.value
@inline <(a::ConstantScalar, b::NumberScalar) = a.value < b.value

# -- Relaciones (NumberScalar, ConstantScalar vs Float) --
@inline <(a::NumberScalar, b::Float64) = a.value < b
@inline <(a::ConstantScalar, b::Float64) = a.value < b
@inline <(a::Float64, b::NumberScalar) = a < b.value
@inline <(a::Float64, b::ConstantScalar) = a < b.value

# -- Relaciones (NumberScalar, ConstantScalar vs integer) --
@inline <(a::NumberScalar, b::Integer) = a.value < b
@inline <(a::ConstantScalar, b::Integer) = a.value < b
@inline <(a::Integer, b::NumberScalar) = a < b.value
@inline <(a::Integer, b::ConstantScalar) = a < b.value

# -- Relaciones (NumberScalar vs ConstantScalar) --
@inline >(a::NumberScalar, b::NumberScalar) = a.value > b.value
@inline >(a::ConstantScalar, b::ConstantScalar) = a.value > b.value && a.label < b.label
@inline >(a::NumberScalar, b::ConstantScalar) = a.value > b.value
@inline >(a::ConstantScalar, b::NumberScalar) = a.value > b.value

# -- Relaciones (NumberScalar, ConstantScalar vs Float) --
@inline >(a::NumberScalar, b::Float64) = a.value > b
@inline >(a::ConstantScalar, b::Float64) = a.value > b
@inline >(a::Float64, b::NumberScalar) = a > b.value
@inline >(a::Float64, b::ConstantScalar) = a > b.value

# -- Relaciones (NumberScalar, ConstantScalar vs integer) --
@inline >(a::NumberScalar, b::Integer) = a.value > b
@inline >(a::ConstantScalar, b::Integer) = a.value > b
@inline >(a::Integer, b::NumberScalar) = a > b.value
@inline >(a::Integer, b::ConstantScalar) = a > b.value

# -- Menor o igual (<=) --
@inline <=(a::NumberScalar, b::NumberScalar) = !(b < a)
@inline <=(a::ConstantScalar, b::ConstantScalar) = !(b < a)
@inline <=(a::NumberScalar, b::ConstantScalar) = !(b < a)
@inline <=(a::ConstantScalar, b::NumberScalar) = !(b < a)

@inline <=(a::NumberScalar, b::Float64) = !(b < a)
@inline <=(a::ConstantScalar, b::Float64) = !(b < a)
@inline <=(a::Float64, b::NumberScalar) = !(b < a)
@inline <=(a::Float64, b::ConstantScalar) = !(b < a)

@inline <=(a::NumberScalar, b::Integer) = !(b < a)
@inline <=(a::ConstantScalar, b::Integer) = !(b < a)
@inline <=(a::Integer, b::NumberScalar) = !(b < a)
@inline <=(a::Integer, b::ConstantScalar) = !(b < a)

# -- Mayor o igual (>=) --
@inline >=(a::NumberScalar, b::NumberScalar) = !(a < b)
@inline >=(a::ConstantScalar, b::ConstantScalar) = !(a < b)
@inline >=(a::NumberScalar, b::ConstantScalar) = !(a < b)
@inline >=(a::ConstantScalar, b::NumberScalar) = !(a < b)

@inline >=(a::NumberScalar, b::Float64) = !(a < b)
@inline >=(a::ConstantScalar, b::Float64) = !(a < b)
@inline >=(a::Float64, b::NumberScalar) = !(a < b)
@inline >=(a::Float64, b::ConstantScalar) = !(a < b)

@inline >=(a::NumberScalar, b::Integer) = !(a < b)
@inline >=(a::ConstantScalar, b::Integer) = !(a < b)
@inline >=(a::Integer, b::NumberScalar) = !(a < b)
@inline >=(a::Integer, b::ConstantScalar) = !(a < b)

# Comparación de aproximación para NumberScalar
@inline isapprox(a::NumberScalar, b::NumberScalar; kwargs...) = isapprox(
    a.value, b.value; kwargs...
)

# Comparación de aproximación para ConstantScalar
@inline isapprox(a::ConstantScalar, b::ConstantScalar; kwargs...) = isapprox(
    a.value, b.value; kwargs...
)

# Comparación cruzada si hace falta
@inline isapprox(a::NumberScalar, b::ConstantScalar; kwargs...) = isapprox(
    a.value, b.value; kwargs...
)

@inline isapprox(a::ConstantScalar, b::NumberScalar; kwargs...) = isapprox(
    a.value, b.value; kwargs...
)
