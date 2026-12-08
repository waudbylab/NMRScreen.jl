# Analyse binding

The analysis window shows how each fragment peak changes when the protein is present.

![The analysis window, showing spectra, a relaxation fit and a heatmap of ΔR₂](./assets/analysis-heatmap-screenshot.png)

## Quantities

NMRScreen.jl fits each peak in the reference and bound spectra to a single exponential decay,
``I(t) = I_0 \exp(-R_2 t)``. Choose what to display from the first menu:

| Menu option | Meaning | What to look for |
|:------------|:--------|:-----------------|
| **ΔR₂** | R₂ of the bound spectrum minus R₂ of the reference | A positive value suggests binding |
| **Relative Intensity** | Peak height in the bound spectrum divided by that in the reference, at the first delay (I/I₀) | A value below 1 suggests binding |
| **Chemical Shift Perturbation** | Bound chemical shift minus reference chemical shift, shown as its size | A change can indicate binding |
| **Reference R₂** | R₂ of the fragment without protein | A high value can indicate aggregation |
| **Reduced χ²** | How well the exponential fits, averaged over both spectra | A value well above 1 suggests a poor fit |

## What the window shows

- **Spectra.** The reference and bound spectra of the current cocktail.
- **Relaxation curves.** The data and fits for the current peak, with its values above.
- **Heatmap.** The chosen quantity for every active peak. Each row is a cocktail, and peaks are
  ordered by chemical shift.
- **Chemical space map.** Choose **UMAP** from the second menu. Each point is a peak, placed
  according to the structure of its fragment and its ΔR₂. Nearby points are similar, so a cluster
  of high values can show related binders. The layout includes random choices and differs each
  time you run the analysis.

![The analysis window with the chemical space map](./assets/analysis-umap-screenshot.png)

## Check your hits

- Look at the relaxation curves, not only at the numbers.
- Compare ΔR₂ with the relative intensity.
- Check the reference R₂ for signs of aggregation.
- Be careful with overlapping peaks in a cocktail spectrum.

## Controls

| Key or action | Result |
|:--------------|:-------|
| Left or right arrow | Previous or next peak |
| Shift + left or right arrow | Previous or next peak of the same fragment |
| Up or down arrow | Previous or next cocktail |
| Click a heatmap cell or map point | Select that peak |
| Mouse wheel over the spectrum | Zoom |
| Drag over the spectrum or map | Zoom to the selected area |
| Mouse wheel over an empty part of the window | Adjust the colour scale |
| Right-drag | Pan |
| Control-click | Reset the zoom |

## Buttons

- **Back** returns to the [alignment window](alignment.md). Closing the window does the same.
- **Save** [writes the results](saving.md) to the output folder.
- **Quit** ends the analysis. Quit does not save, so click **Save** first.
