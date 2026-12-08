module NMRScreen

using CairoMakie
using Distances
using FileIO
using GLMakie
using LinearAlgebra
using LsqFit
using Measurements
using MolecularGraph
using NMRExampleData: example
using NMRTools
using Peaks
using RDKitMinimalLib
using Statistics
using TOML
using UMAP

export screen
export smilestoimage
export example

# Include other source files
include("types.jl")
using .Types

include("config.jl")
include("library.jl")
include("cocktails.jl")
include("smiles.jl")
include("registration/Registration.jl")
include("relaxation/Relaxation.jl")

using .Registration
using .Relaxation


"""
    screen(path)

Entry point for the NMR fragment screening analysis application.

# Arguments
- `path`: Path to the experiment configuration TOML file, or to a saved output folder
  to reload its peak positions and active peaks

# Example
```julia
screen("experiment.toml")      # new analysis
screen("out")                  # reload a saved analysis
screen(example("screen_bsa"))  # try it on example data
```
"""
function screen(path::String)
    saved = isdir(path) ? path : nothing
    experiment_toml = isnothing(saved) ? path : joinpath(saved, "experiment.toml")
    GLMakie.activate!(;float=true, focus_on_show=true, title="NMRScreen.jl")
    config = parseconfig(experiment_toml)           # Load configuration
    library = parselibrary(config)                  # Load library definitions (fragments + cocktails)
    cocktails = loadcocktails(config, library)      # Load cocktail experimental data

    cocktails, regstate = registration(config, library, cocktails; saved)    # Start the registration analysis GUI

    while true
        finished = relaxation(config, library, cocktails)       # Start the relaxation analysis GUI

        finished && break
        cocktails, regstate = registration(regstate)            # Return to registration analysis
    end
end


"Entry point for command line usage."
function (@main)(args)
    try
        # Check for command line arguments
        if length(args) != 1
            println("Usage: nmrscreen <experiment_toml | saved_output_folder>")
            return 1
        end
        
        # Run main function with provided configuration
        screen(args[1])
        
        return 0
    catch
        Base.invokelatest(Base.display_error, Base.catch_stack())
        return 1
    end
end

end # module

