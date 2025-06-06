# CalcCore

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://Cglezf.github.io/CalcCore.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://Cglezf.github.io/CalcCore.jl/dev/)
[![Build Status](https://github.com/Cglezf/CalcCore.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/Cglezf/CalcCore.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/Cglezf/CalcCore.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/Cglezf/CalcCore.jl)

**CalcCore.jl** es un módulo del curso de formación profesional en Julia centrado en el modelado algebraico y operaciones básicas con una estructura idiomática del lenguaje.

## 📦 Estructura del Módulo

Este paquete define y opera sobre tipos escalares personalizados:

- `NumberScalar`: representa un número literal (`Int`, `Float64`, etc.)
- `ConstantScalar`: representa una constante nombrada con un valor fijo, como `π` o `e`
- `SymbolicScalar`: representa un símbolo algebraico (ej. `:x`, `:y`)

Todas las operaciones entre escalares están implementadas de forma extensible usando `multiple dispatch`.

### Archivos principales

- `src/scalar.jl`: definición de tipos escalares
- `src/arithmetic.jl`: sobrecarga de operaciones aritméticas básicas (`+`, `-`, `*`, `/`, `^`)

## 🚀 Uso

```julia
using CalcCore

a = NumberScalar(3)
b = ConstantScalar(:π, 3.14)

a + b              # NumberScalar(6.14)
2 * b              # NumberScalar(6.28)
a + SymbolicScalar(:x)  # Error: uso simbólico no definido en CalcCore
```

## 🧪 Pruebas

Para ejecutar los tests:

```julia
using Pkg
Pkg.test("CalcCore")
```

## 📊 Cobertura

Cobertura se ejecuta desde el archivo `test/runtests.jl` y genera un archivo `lcov.info` en el directorio `test/`:

```julia
julia --project=. -e 'using Pkg; Pkg.test(coverage=true)'
```

Este archivo puede usarse con [Coveralls](https://coveralls.io/) o [Codecov](https://about.codecov.io/) para visualización continua.

---

**Versión actual:** `v0.1.0`
**Compatibilidad:** `julia = "1.10, 1.12"`
