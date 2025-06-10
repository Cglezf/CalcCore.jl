# benchmark/eval_bench.jl
using BenchmarkTools
using CalcCore
using MathExprCore

@info "Benchmark: evaluate con SymbolVar"
x = SymbolVar(:x)
env = Dict(:x => 3)
@btime evaluate($x, $env)

@info "Benchmark: evaluate con Literal"
@btime evaluate($(Literal(2)), $env)

@info "Benchmark: evaluate con Sum"
@btime evaluate($(Sum(x, Literal(2))), $env)

@info "Benchmark: evaluate con Product"
@btime evaluate($(Product(Literal(2), x)), $env)

@info "Benchmark: evaluate con Power"
@btime evaluate($(Power(x, Literal(2))), $env)
