# This file is a part of Julia. License is MIT: https://julialang.org/license

module SparseAquaTests

using Test, LinearAlgebra, SparseArrays

include("aquahelper.jl")

# The ambiguity check is the `ambiguous` suite.
with_aqua() do Aqua
    @testset "code quality" begin
        # Serialization is only loaded through SuiteSparse.jl, see `__init__` in src/suitesparse.jl
        Aqua.test_all(SparseArrays; ambiguities=false, piracies=(; broken=true),
                      stale_deps=(; ignore=[:Serialization]))
    end
end

end # module
