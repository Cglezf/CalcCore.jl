module CalcCore

# Configuración del entorno (logging, tolerancia, utilidades)
include("../utils/LoggerConfig.jl")
using .LoggerConfig
init_logger()

include("../utils/Tolerance.jl")
using .Tolerance

using MathExprCore
# Inclusión de archivos del módulo principal
include("eval.jl")
# include("types.jl")
# include("base_overloads.jl")
# include("arithmetic.jl")
# include("comparison.jl")

# 3. Exportaciones (interfaz pública del paquete)
# Exporta también las herramientas de tolerancia si son parte del API
export evaluate
#NumberScalar,SymbolicScalar, ConstantScalar, set_tolerance!, get_tolerance, with_tolerance

end # module
