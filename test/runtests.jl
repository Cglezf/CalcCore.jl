# Activar logging según configuración del entorno
ENV["JULIA_DEBUG"] = "CalcCore"

# Configuración temprana (loggers, paths, etc.)
include("../utils/LoggerConfig.jl")
using .LoggerConfig
init_logger()

# Cargar el módulo principal
using CalcCore
using Test

# Utilidades
include("../utils/CoverageConfig.jl")
include("../utils/Tolerance.jl")
using .CoverageConfig
using .Tolerance

# Tests específicos
include("scalar_test.jl")
include("comparison_test.jl")
include("arithmetic_test.jl")

# Ejecutar todas las pruebas agrupadas
@testset "CalcCore.jl" begin
    test_types()
    test_comparison()
    test_arithmetic()
    @info "✅ All tests executed"
end

# Post-test: cobertura y limpieza
run_coverage()
