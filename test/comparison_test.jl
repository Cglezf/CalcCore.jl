# test/comparison_test.jl

using Test
using CalcCore

function test_comparison()
    @testset "Comparisons between Scalar types and primitive types" begin
        n = NumberScalar(9.81)
        c = ConstantScalar(:g, 9.81)

        # == Comparisons
        @test n == NumberScalar(9.81)
        @test c == ConstantScalar(:g, 9.81)
        @test n == c
        @test c == n
        @test n == 9.81
        @test 9.81 == n
        @test c == 9.81
        @test 9.81 == c
        @test n == 10 - 0.19
        #@test n == 981 // 100

        # < Comparisons
        @test NumberScalar(1.0) < NumberScalar(2.0)
        @test ConstantScalar(:a, 1.0) < ConstantScalar(:b, 2.0)
        @test NumberScalar(1.0) < ConstantScalar(:b, 2.0)
        @test ConstantScalar(:a, 1.0) < NumberScalar(2.0)
        @test NumberScalar(1.0) < 3.0
        @test 1.0 < NumberScalar(3.0)
        @test ConstantScalar(:a, 1.0) < 3.0
        @test 1.0 < ConstantScalar(:a, 3.0)
        @test NumberScalar(1.0) < 4
        @test 1 < NumberScalar(4.0)
        @test ConstantScalar(:a, 1.0) < 5
        @test 1 < ConstantScalar(:a, 5.0)

        # >, <=, >= inferred from < and ==
        @test NumberScalar(3.0) > NumberScalar(1.0)
        @test ConstantScalar(:c, 3.0) >= ConstantScalar(:c, 3.0)
        @test NumberScalar(2.0) <= 2.0
        @test 2.0 <= NumberScalar(2.0)
    end
end
