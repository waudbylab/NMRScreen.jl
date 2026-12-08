# NMRScreen.jl

NMRScreen.jl is a Julia package for analysing NMR fragment screens. It currently analyses
¹⁹F R₂ relaxation measurements of fragment cocktails, recorded with and without a protein.

![The analysis window, showing spectra, a relaxation fit and a heatmap of ΔR₂](./assets/analysis-heatmap-screenshot.png)

## How it works

An analysis has three stages:

1. **Align peaks.** NMRScreen.jl matches the peaks in your spectra to your fragment library.
   You check the matches and correct them.
2. **Analyse binding.** NMRScreen.jl fits the relaxation rates and shows which fragments change
   when the protein is present.
3. **Save the results.** NMRScreen.jl writes a table, plots and a summary of each peak. You can
   reload a saved analysis later without aligning the peaks again.

## Where to start

- [Install NMRScreen.jl](installation.md).
- [Try the example screen](quickstart.md) to learn the workflow.
- [Prepare your input files](input-files.md) to analyse your own screen.

## Development status

NMRScreen.jl is in early development. The core functions work, but the API, file formats and
features might change between releases. Support for other types of NMR screening is planned.

Feedback, bug reports and contributions are welcome in the
[GitHub repository](https://github.com/waudbylab/NMRScreen.jl). If you are new to Julia, we can
help you to get started.

## Cite NMRScreen.jl

If you use NMRScreen.jl in your research, cite it using its DOI:
[10.5281/zenodo.17341691](https://doi.org/10.5281/zenodo.17341691).
