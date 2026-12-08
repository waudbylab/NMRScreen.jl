# Install NMRScreen.jl

NMRScreen.jl needs Julia 1.11 or later. It opens interactive windows, so run it on a computer
with a display.

## Install Julia

Follow the instructions for your operating system on the
[Julia downloads page](https://julialang.org/downloads/).

To check the installation, open a terminal (Command Prompt on Windows) and enter `julia`. The
Julia prompt, `julia>`, appears with a version number.

## Install the package

At the Julia prompt, enter:

```julia
using Pkg
Pkg.add("NMRScreen")
```

The first installation downloads many dependencies and can take several minutes.

## Check the installation

Load the package:

```julia
using NMRScreen
```

If no error appears, you are ready to [try the example screen](quickstart.md).

## Update the package

To get the latest release, enter:

```julia
using Pkg
Pkg.update("NMRScreen")
```
