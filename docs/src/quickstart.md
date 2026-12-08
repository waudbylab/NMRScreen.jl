# Try the example screen

This tutorial takes you through a complete analysis of an example ¹⁹F fragment screen against
bovine serum albumin (BSA). The data come from
[NMRExampleData.jl](https://waudbylab.org/NMRExampleData.jl/stable/).

## Start the analysis

At the Julia prompt, enter:

```julia
using NMRScreen
screen(example("screen_bsa"))
```

The first time you use it, `example` downloads the data, which can take a while. It returns the
path of the screen's `experiment.toml` file, and `screen` opens the alignment window.

## Check the peak alignment

The alignment window shows one cocktail at a time, with the current peak highlighted.

1. Press the left and right arrow keys to step through the peaks.
2. Look at the two heatmaps at the bottom. Click a bright cell to jump to a peak with a large
   difference in position.
3. Click **Proceed**.

For all the controls, see [Align peaks](alignment.md).

## Explore the results

NMRScreen.jl fits the relaxation data and opens the analysis window.

1. Click a bright cell in the heatmap to see a fragment with a large ΔR₂. The window shows its
   spectrum, relaxation curves and chemical structure.
2. In the first menu, choose another quantity, such as **Relative Intensity**.
3. In the second menu, choose **UMAP** to see the fragments arranged by chemical similarity.

For what each quantity means, see [Analyse binding](analysis.md).

## Save and finish

1. Click **Save**. Saving can take a while, because NMRScreen.jl makes a plot for every peak.
2. Click **Quit**.

The results are in an `out` folder next to the example's `experiment.toml`, inside Julia's
download of the data. To find it, enter:

```julia
joinpath(dirname(example("screen_bsa")), "out")
```

To open the saved analysis again, pass that folder to `screen`:

```julia
screen(joinpath(dirname(example("screen_bsa")), "out"))
```

## Next step

[Prepare your input files](input-files.md) to analyse your own screen.
