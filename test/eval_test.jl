using Test
using CalcCore
using MathExprCore

function test_eval()
    @testset "Evaluación simbólica numérica" begin
        x = SymbolVar(:x)
        env = Dict(:x => 3)

        @test evaluate(x, env) == 3
        @test evaluate(Literal(2), env) == 2
        @test evaluate(Sum(x, Literal(2)), env) == 5
        @test evaluate(Product(Literal(2), x), env) == 6
        @test evaluate(Power(x, Literal(2)), env) == 9
    end
end
