using Pkg
Pkg.activate(@__DIR__)  # Activate the docs environment
Pkg.instantiate()       # Install all dependencies

using Documenter
using NMRScreen
ENV["GKSwstype"] = "100" # https://github.com/jheinen/GR.jl/issues/278

makedocs(
    sitename="NMRScreen.jl",
    modules=[NMRScreen],
    pages=[
        "Home" => "index.md",
        "Getting started" => [
            "installation.md",
            "quickstart.md",
        ],
        "User guide" => [
            "input-files.md",
            "alignment.md",
            "analysis.md",
            "saving.md",
        ],
    ],
    authors="Chris Waudby",
    format=Documenter.HTML(; canonical="https://waudbylab.org/NMRScreen.jl/stable/"),
    warnonly=[:missing_docs],
)

deploydocs(;
    repo="github.com/waudbylab/NMRScreen.jl.git",
    versions=["stable" => "v^", "v#.#", "dev" => "main"],
)