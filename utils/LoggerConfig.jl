# LoggerConfig.jl – configuración mínima y segura del logger

module LoggerConfig

using Logging

export init_logger, with_logger

"""
    init_logger()

Configura un `ConsoleLogger` global si no existe uno.
El nivel se toma de `ENV["JULIA_LOG_LEVEL"]` o por defecto es `Info`.

Ejemplos de nivel válido:
- "debug"
- "info"
- "warn"
- "error"
"""
function init_logger()
    if typeof(current_logger()) == NullLogger
        level = lowercase(get(ENV, "JULIA_LOG_LEVEL", "info"))
        lvl_sym = Symbol(uppercase(level))
        try
            global_logger(ConsoleLogger(stderr, Logging.__dict__[lvl_sym]))
        catch
            @warn "Nivel de log desconocido '$level', usando `Info`"
            global_logger(ConsoleLogger(stderr, Logging.Info))
        end
    end
end

"""
    with_logger(f; level="warn")

Ejecuta la función `f()` con un `ConsoleLogger` temporal con nivel `level`.
No afecta el logger global.

Este método se conserva como utilidad opcional.
"""
function with_logger(f::Function; level::String="warn")
    lvl_sym = Symbol(uppercase(level))
    logger = try
        ConsoleLogger(stderr, Logging.__dict__[lvl_sym])
    catch
        @warn "Nivel de log desconocido '$level', usando `Warn`"
        ConsoleLogger(stderr, Logging.Warn)
    end
    return Logging.with_logger(logger) do
        f()
    end
end

end # module
