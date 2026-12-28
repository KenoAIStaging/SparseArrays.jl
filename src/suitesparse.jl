# This file is a part of Julia. License is MIT: https://julialang.org/license

# SuiteSparse.jl holds the SuiteSparse solvers and the AMD and COLAMD orderings. All of it that
# uses SparseArrays is in an extension of SuiteSparse.jl, which Julia loads once both packages
# are, so that sparse `lu`, `cholesky`, `qr` and `\` use the solvers wherever SparseArrays is
# loaded.
import SuiteSparse

# The extension owns these modules, and assigns them here in its `__init__`, for the code that
# reaches them through SparseArrays. They cannot be constants, which Julia does not add to a
# module that is already compiled, so a call such as `SparseArrays.CHOLMOD.Sparse(A)` in a
# function is not inferred; one through a constant, `const CHOLMOD = SparseArrays.CHOLMOD`,
# or a name from `using SparseArrays.CHOLMOD: Sparse`, is.
global LibSuiteSparse::Module, UMFPACK::Module, CHOLMOD::Module, SPQR::Module

# whether the extension is loaded, and the solvers with it
_suitesparse_loaded() = isdefined(@__MODULE__, :UMFPACK)
