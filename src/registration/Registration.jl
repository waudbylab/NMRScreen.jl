module Registration

using CairoMakie
using FileIO
using GLMakie
using LinearAlgebra
using LsqFit
using Measurements
using MolecularGraph
using NMRTools
using Peaks
using Statistics
using TOML

using ..NMRScreen
using ..Types

export registration

include("types.jl")
include("nestedobservable.jl")
include("rpm.jl")
include("peaks.jl")
include("cocktails.jl")
include("state.jl")
include("gui.jl")
include("screeningpeaks.jl")


"""
    registration(config, library, cocktails; saved=nothing)

Start the registration analysis interface. If `saved` is an output folder, peak positions
and active peaks are restored from its `results.csv`.

# Returns
- `cocktails`: Updated cocktails data structure
- `state`: Updated state data structure (for returning to the GUI)
"""
function registration(config, library, cocktails; saved=nothing)
    # 1. prepare registration cocktails
    regcocktails = prepcocktails(cocktails)
    isnothing(saved) || restorepeaks!(regcocktails, joinpath(saved, "results.csv"))

    # 2. initialise state for GUI
    state = initialisestate(config, library, regcocktails)

    # 3. show GUI
    registration(state)
end

# start registration from state - for returning to the GUI
function registration(state)
    gui!(state)

    # 4. generate updated cocktails from state
    cocktails = recreatecocktails(state)

    return cocktails, state
end

end