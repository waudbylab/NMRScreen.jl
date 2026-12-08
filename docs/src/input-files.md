# Prepare your input files

To analyse a screen, you need your NMR data and four text files:

| File | Contents |
|:-----|:---------|
| `experiment.toml` | The screen: its details, where the data are, and which spectra belong to each cocktail |
| `library.toml` | The names of the two library files |
| `cocktails.csv` | The fragments in each cocktail |
| `fragments.csv` | The structure and ¹⁹F chemical shifts of each fragment |

The `screen_bsa` example contains a complete set. To find it, enter
`dirname(example("screen_bsa"))`.

## NMR data

For each cocktail, record two pseudo-2D ¹⁹F R₂ relaxation experiments on a Bruker spectrometer:

- A **reference** experiment, with the fragments alone.
- A **bound** experiment, with the fragments and the protein.

Process the data in TopSpin before the analysis. NMRScreen.jl reads the relaxation delays from
each experiment's `vdlist`. Use the same spectral window for both experiments: NMRScreen.jl
warns you if they differ.

## `experiment.toml`

```toml
[setup]
name = "BSA fragment screen"
date = "2024-11-11"
operator = "Chris Waudby"
spectrometer = "Obi-Wan"
temperature = 298.0                      # kelvin

[files]
fragment_library = "library.toml"
experiment_directory = "BSA_test"        # bound spectra
reference_directory = "BSA_test"         # reference spectra (optional)
output_directory = "out"                 # where to save results

[protein]
name = "BSA"
concentration = 0.2
concentration_unit = "mg/mL"
buffer = "50mM Tris pH 7.4, 100mM NaCl"

[[cocktails]]
id = "C1"                                # must match an ID in cocktails.csv
reference = "1"                          # experiment number, fragments alone
experiment = "101"                       # experiment number, with protein

[[cocktails]]
id = "C2"
reference = "2"
experiment = "102"
```

Add one `[[cocktails]]` section for each cocktail.

All paths are relative to the folder that contains `experiment.toml`. If you leave out
`reference_directory`, NMRScreen.jl looks for the reference spectra in `experiment_directory`.

## `library.toml`

```toml
name = "Fluorine fragment library"
cocktails = "cocktails.csv"
fragments = "fragments.csv"
```

The two paths are relative to the folder that contains `library.toml`. You can use the same
library for many screens.

## `cocktails.csv`

Each row gives a cocktail ID, a name and then the IDs of its fragments:

```
id,name,fragments
C1,Cocktail 1,BF-0702-05-F11,FS-2142-01-C04,PS-6442-06-H02
C2,Cocktail 2,DS-7111-05-C02,SS-4432-05-C11,TS-02206-05-H12
```

The first row is a header. Do not put spaces after the commas. Every fragment ID must appear in
`fragments.csv`, spelled in exactly the same way.

## `fragments.csv`

Each row gives a fragment ID, its SMILES string, its concentration in μM, and then a pair of
numbers for each ¹⁹F signal: the chemical shift in ppm and the relative height.

```
id,smiles,concentration,shifts/heights
AS-8515-02-E06,COc1ccc2c(N)nn(C)c2c1F,128.20,-160.8800661,1
PS-8226-02-B10,ClC=1(C2(=C(N=CC=1)C(F)=CC(=C2)F)),88.28,-107.4864436,1,-107.5015476,1,-119.8637491,1,-119.8788532,1
```

- The first row is a header.
- Reference the library chemical shifts in the same way as your spectra.
- NMRScreen.jl does not currently use the heights. Enter `1`.

A fragment with several signals has several peaks. NMRScreen.jl names them by adding a letter to
the fragment ID, such as `PS-8226-02-B10a` and `PS-8226-02-B10b`.

## Run the analysis

Pass the path of your `experiment.toml` file to `screen`:

```julia
using NMRScreen
screen("path/to/experiment.toml")
```

The [alignment window](alignment.md) opens.
