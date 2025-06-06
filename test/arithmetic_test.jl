using Test
using CalcCore

function test_arithmetic()
    a = NumberScalar(3)
    b = ConstantScalar(:π, 3.14)
    c = NumberScalar(2)
    d = ConstantScalar(:e, 2.71)
    s = SymbolicScalar(:x)
    x = 1.0
    y = 2

    # --- Operaciones aritméticas básicas ---
    @testset "Arithmetic Operations (Simple Cases)" begin
        @test isapprox(ConstantScalar(:g, 9.81) + 1.0, NumberScalar(10.81); atol=1e-8)
        @test isapprox(1.0 + ConstantScalar(:g, 9.81), NumberScalar(10.81); atol=1e-8)
        @test NumberScalar(2.5) * 2 == NumberScalar(5.0)
        @test 2 * NumberScalar(2.5) == NumberScalar(5.0)
    end

    # --- Operaciones entre diferentes combinaciones ---
    @testset "Arithmetic Scalar × Scalar" begin
        @test a + c == NumberScalar(5)
        @test isapprox(b + d, NumberScalar(5.85); atol=1e-8)
        @test isapprox(a * d, NumberScalar(3 * 2.71); atol=1e-8)
        @test isapprox(b / c, NumberScalar(3.14 / 2); atol=1e-8)
        @test a^c == NumberScalar(9)
    end

    @testset "Arithmetic Scalar × Real" begin
        @test a + 1.0 == NumberScalar(4.0)
        @test isapprox(2 + b, NumberScalar(5.14); atol=1e-8)
        @test isapprox(d * 2, NumberScalar(5.42); atol=1e-8)
        @test 3.0 * c == NumberScalar(6.0)
        @test 6 / a == NumberScalar(2.0)
        @test 2.0^c == NumberScalar(4.0)
    end

    @testset "Arithmetic Errors with SymbolicScalar" begin
        @test_throws ErrorException a + s
        @test_throws ErrorException s + a
        @test_throws ErrorException s * b
        @test_throws ErrorException d / s
        @test_throws ErrorException s^y
    end
end
