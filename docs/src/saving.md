# Save and reload an analysis

## Save the results

In the analysis window, click **Save**. NMRScreen.jl writes the results to the
`output_directory` named in your [`experiment.toml`](input-files.md) file. It does not save
automatically.

!!! warning "Saving replaces earlier results"
    If the output folder already exists, NMRScreen.jl renames it by adding `_previous`, for
    example `out_previous`. Any older `_previous` folder is deleted. To keep a set of results,
    copy or rename its folder.

## Reload an analysis

To continue with a saved analysis, pass its output folder to `screen`:

```julia
using NMRScreen
screen("path/to/out")
```

The alignment window opens with your saved peak positions and active peaks. Click **Proceed** to
return to the analysis. If you click **Save** again, the results go to the original output folder.

Keep these points in mind:

- The output folder holds copies of your experiment and library files, but not the spectra. Keep
  the spectra in the same place relative to the output folder. You can move the whole project
  folder.
- Positions that you moved on inactive peaks are not saved.
- The chemical space map has a different layout each time.
- NMRScreen.jl restores positions relative to its automatic alignment. A future release that
  changes the automatic alignment could shift restored positions, so check them after an update.

### Results saved before version 0.1.0

Output folders from earlier versions lack the input files. To reload one:

1. Copy your `experiment.toml` file into the output folder.
2. In the copy, add `../` to the start of `fragment_library`, `experiment_directory` and, if you
   use it, `reference_directory`.
3. In the copy, set `output_directory` to `"../out"`, replacing `out` with the name of your
   output folder.

These steps assume that the output folder is directly inside the folder that holds your
`experiment.toml` file.

## Output files

| File or folder | Contents |
|:---------------|:---------|
| `results.csv` | The numerical results for every active peak |
| `peaks/` | A one-page PDF summary of each peak |
| `heatmaps/` | A heatmap of each quantity |
| `umap/` | A chemical space map of each quantity |
| `top_fragments.pdf` | The 15 peaks with the highest ΔR₂, and the distribution of ΔR₂ |
| `experiment.toml`, `library.toml`, `cocktails.csv`, `fragments.csv` | Copies of the inputs, used to reload the analysis |

![The 15 peaks with the highest ΔR₂ and a histogram of all values](./assets/top_fragments.png)

![A summary of one peak, with its relaxation curves, values and structure](./assets/1F-380S-01-C01a.png)

### Columns of `results.csv`

| Column | Meaning |
|:-------|:--------|
| `cocktail_id`, `fragment_id`, `peak_id`, `smiles` | Which peak this is |
| `umap_x`, `umap_y` | Position on the chemical space map |
| `library_shift`, `reference_shift`, `bound_shift` | Chemical shifts in ppm |
| `intensity_ratio`, `intensity_ratio_error` | Relative intensity, I/I₀ |
| `chemical_shift_perturbation` | Bound shift minus reference shift, in ppm |
| `reference_R2`, `reference_R2_error` | R₂ without protein, in s⁻¹ |
| `bound_R2`, `bound_R2_error` | R₂ with protein, in s⁻¹ |
| `DeltaR2`, `DeltaR2_error` | ΔR₂, in s⁻¹ |
| `reduced_chi2` | Quality of fit, averaged over both spectra |
