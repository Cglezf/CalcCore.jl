# CalcCore

```@meta
CurrentModule = CalcCore
```

Módulo es un paquete base diseñado para construir y extender operaciones de cálculo simbólico y numérico en Julia. Implementa estructuras algebraicas fundamentales, funciones paramétricas y simplificación simbólica.

---

## Tabla de Contenidos

```@contents
Pages = ["index.md"]
Depth = 2
```

---

## Tipos de escalares

Estos tipos representan las unidades matemáticas básicas del sistema simbólico:

```@docs
CalcCore.NumberScalar
CalcCore.SymbolicScalar
CalcCore.ConstantScalar
```

---

## Sobrecargas aritméticas

Se han sobrecargado operadores aritméticos para que trabajen con cualquier combinación de `NumberScalar`, `ConstantScalar` y tipos nativos `Real`. Todas las operaciones devuelven un `NumberScalar` evaluado, excepto cuando interviene un `SymbolicScalar`, lo que produce un error.

```@docs
Base.:+
Base.:-
Base.:*
Base.:/
Base.:^
```

---

## Funciones internas auxiliares

Las funciones `_value` y `_binop` encapsulan la lógica de extracción del valor numérico de cada escalar y la aplicación de operaciones binarias, permitiendo una extensión controlada del comportamiento de los tipos.

```@docs
CalcCore._value
CalcCore._binop
```

---

## Errores intencionales y comportamiento simbólico

Cuando se intenta operar aritméticamente con un `SymbolicScalar`, el sistema lanza un error explícito para evitar evaluaciones numéricas erróneas. Este comportamiento está diseñado para delegar las operaciones simbólicas a módulos posteriores como `SymbolicCore.jl`.

```julia
julia> NumberScalar(3) + SymbolicScalar(:x)
ERROR: SymbolicScalar no tiene valor numérico. Usa SymbolicCore para operaciones simbólicas.
```

---

## 🔗 Enlaces

- 📦 Repositorio: [CalcCore](<<https://github.com/Cglezf/CalcCore.jl>)

© 2025 Sglez — CalcCore Licensed under the MIT License.
