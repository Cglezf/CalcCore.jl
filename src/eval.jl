# src/eval.jl

"""
    evaluate(expr::AbstractExpr, env::Dict)

Evalúa una expresión simbólica usando un diccionario de valores `env`.
Los símbolos se reemplazan por su valor, y se evalúan recursivamente las sumas, productos y potencias.
"""

evaluate(lit::Literal, _::Dict{Symbol,<:Number}) = lit.value
evaluate(var::SymbolVar, env::Dict{Symbol,<:Number}) = env[var.name]

function evaluate(sum::Sum, env::Dict{Symbol,<:Number})
    evaluate(sum.lhs, env) + evaluate(sum.rhs, env)
end

function evaluate(prod::Product, env::Dict{Symbol,<:Number})
    evaluate(prod.lhs, env) * evaluate(prod.rhs, env)
end

function evaluate(pow::Power, env::Dict{Symbol,<:Number})
    evaluate(pow.base, env)^evaluate(pow.exponent, env)
end
