# NMRScreen.jl

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://waudbylab.github.io/NMRScreen.jl/stable)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://waudbylab.github.io/NMRScreen.jl/dev)
[![DOI](https://zenodo.org/badge/890318550.svg)](https://doi.org/10.5281/zenodo.17341691)

![NMRScreen logo](logo.png)

NMRScreen.jl is a Julia package for analysing NMR fragment screens. It currently analyses
¹⁹F R₂ relaxation measurements of fragment cocktails, recorded with and without a protein.

![The analysis window, showing spectra, a relaxation fit and a heatmap of ΔR₂](./docs/src/assets/analysis-heatmap-screenshot.png)

## Quick start

With Julia 1.11 or later, install the package and try it on an example screen:

```julia
using Pkg
Pkg.add("NMRScreen")

using NMRScreen
screen(example("screen_bsa"))   # downloads the example data on first use
```

To analyse your own screen, and to reload a saved analysis:

```julia
screen("experiment.toml")   # new analysis
screen("out")               # reload the results saved in the folder "out"
```

## Documentation

The [documentation](https://waudbylab.github.io/NMRScreen.jl/stable) explains how to prepare your
input files, align peaks, analyse binding, and save your results.

## Development status

NMRScreen.jl is in early development. The core functions work, but the API, file formats and
features might change between releases. Feedback, bug reports and contributions are welcome. If
you are new to Julia, we can help you to get started.
