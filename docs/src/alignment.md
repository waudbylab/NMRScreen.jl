# Align peaks

Before the analysis, check that each fragment signal in the library is matched to the correct
peak in your spectra.

![The alignment window, showing a cocktail's spectra above two heatmaps of position differences](./assets/registration-screenshot.png)

## Automatic alignment

When the alignment window opens, NMRScreen.jl has already:

- Picked the peaks in each spectrum.
- Matched them to the library chemical shifts.
- Corrected the overall offset of each spectrum, so that the reference spectrum agrees with the
  library and the bound spectrum agrees with the reference.

A peak is **active** if it was found in both spectra. Only active peaks are analysed and saved.

## What the window shows

- **Spectra.** The reference and bound spectra of one cocktail. Grey ticks mark the library
  chemical shifts. Blue and orange dots mark the matched positions in the reference and bound
  spectra. The current peak is highlighted, in a colour that shows whether it is active.
- **Peak details.** The cocktail, the peak name and the chemical structure of the fragment.
- **Heatmaps.** The differences in position between reference and library (left) and between
  bound and reference (right). Each row is a cocktail and each column a peak. A star marks the
  current peak.

## Check and correct the matches

1. Click a bright cell in either heatmap. A large difference can indicate a wrong match.
2. If a marker is in the wrong place, move it to the correct peak. Hold Shift to jump to the
   next peak in the spectrum, or move the marker one data point at a time.
3. If a signal is missing or cannot be assigned reliably, press Space to make the peak inactive.
4. If the automatic alignment missed a signal, move both markers onto it and press Space to make
   the peak active.
5. When you have finished, click **Proceed**. Closing the window does the same.

For fragments with several signals, use Shift with the arrow keys to compare them.

## Controls

| Key or action | Result |
|:--------------|:-------|
| Left or right arrow | Previous or next peak |
| Shift + left or right arrow | Previous or next peak of the same fragment |
| Up or down arrow | Previous or next cocktail |
| `[` or `]` | Move the reference marker left or right |
| Shift + `[` or `]` | Move the reference marker to the next peak |
| `,` or `.` | Move the bound marker left or right |
| Shift + `,` or `.` | Move the bound marker to the next peak |
| Space | Make the peak active or inactive |
| Click a heatmap cell | Select that peak |
| Mouse wheel or drag over the spectrum | Zoom |
| Right-drag | Pan |
| Control-click | Reset the zoom |

Your corrections are kept only when you [save the analysis](saving.md) from the analysis window.
