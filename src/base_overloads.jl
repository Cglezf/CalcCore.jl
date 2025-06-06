# src/base_overloads.jl

"""
    Sobrecargas de funciones de `Base` para los tipos definidos en `CalcCore`.

    Incluye:
    - `==` para `NumberScalar`, `SymbolicScalar`, `ConstantScalar`
    - `show` para imprimir representaciones amigables en consola.
"""

import Base: show

# -- Sobrecargas de `show` --
function show(io::IO, x::NumberScalar)
    print(io, x.value)
end

function show(io::IO, x::SymbolicScalar)
    print(io, x.name)
end

function show(io::IO, x::ConstantScalar)
    print(io, "$(x.label) = $(x.value)")
end
