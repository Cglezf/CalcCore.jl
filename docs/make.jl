using CalcCore
using Documenter

DocMeta.setdocmeta!(CalcCore, :DocTestSetup, :(using CalcCore); recursive=true)

makedocs(;
    modules=[CalcCore],
    authors="Sglez",
    sitename="CalcCore.jl",
    format=Documenter.HTML(;
        canonical="https://Cglezf.github.io/CalcCore.jl",
        edit_link="main",
        assets=String[],
        checkdocs=:exports,
    ),
    pages=[
        "Home" => "index.md",
    ],
)

deploydocs(;
    repo="github.com/Cglezf/CalcCore.jl",
    devbranch="main",
)
