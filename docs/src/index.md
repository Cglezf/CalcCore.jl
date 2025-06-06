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

## Sobrecarga de operadores aritméticos

Los operadores aritméticos `+`, `-`, `*`, `/`, `^` han sido sobrecargados para operar con tipos del módulo `CalcCore`. Devuelven siempre un `NumberScalar` como resultado, excepto si se involucra un `SymbolicScalar`, en cuyo caso se lanza un error.

Las combinaciones soportadas son:

- `Scalar ⨯ Scalar`
- `Scalar ⨯ Real`
- `Real ⨯ Scalar`

---

## Funciones internas auxiliares

Las funciones `_value` y `_binop` encapsulan la lógica de extracción del valor numérico de cada escalar y la aplicación de operaciones binarias, permitiendo una extensión controlada del comportamiento de los tipos.

---

## Funciones auxiliares (no implementadas completamente)

```@docs
CalcCore.Tolerance.with_tolerance
CalcCore.Tolerance.get_tolerance
CalcCore.Tolerance.set_tolerance!
CalcCore.LoggerConfig.init_logger
CalcCore.LoggerConfig.with_logger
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

- 📦 Repositorio: [CalcCore](https://github.com/Cglezf/CalcCore.jl>)

© 2025 Sglez — CalcCore Licensed under the MIT License.
