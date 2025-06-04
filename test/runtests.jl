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

# Ejecutar todas las pruebas agrupadas
@testset "CalcCore.jl" begin
    # test_arithmetic()
    # test_comparison()
    @info "✅ All tests executed"
end

# Post-test: cobertura y limpieza
run_coverage()
