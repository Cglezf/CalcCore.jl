using Test
using CalcCore

"""
    Pruebas unitarias para los tipos definidos en `CalcCore` con types.jl y base_overloads.jl

    Incluye:
    - Comparación de igualdad entre `NumberScalar`, `SymbolicScalar`, `ConstantScalar`.
    - Impresión amigable de estos tipos.
"""

function test_types()
    @testset "Type Tests" begin
        n = NumberScalar(4.14)
        s = SymbolicScalar(:x)
        c = ConstantScalar(:g, 9.81)

        @test n == NumberScalar(4.14)
        @test s == SymbolicScalar(:x)
        @test c == ConstantScalar(:g, 9.81)

        io = IOBuffer()
        show(io, n)
        @test String(take!(io)) == "4.14"

        io = IOBuffer()
        show(io, s)
        @test String(take!(io)) == "x"

        io = IOBuffer()
        show(io, c)
        @test String(take!(io)) == "g = 9.81"
    end
end
