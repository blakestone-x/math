# Exact disjoint-terminal system-of-distinct-representatives minimum

Companion to Cano et al., arXiv:2403.06291v3, Conjecture 13, and the sharp disjoint-terminal range-count proof. The Lean module defines actual finite SDR range sets recursively on lists of finite sets of colors, with a full membership recursion, permutation invariance, concatenation equivalence, and deletion–contraction cardinal inequality.

## Actual formal results
* `no_terminal_count` proves at least binom(L,r) distinct SDR ranges for r indexed clique rows each of size at least L≥r, including zero.
* `terminal_count` proves the exact lower bound [binom(L,r+1)+(N−L)binom(L,r)] times the product of remaining terminal sizes when the selected terminal has size N=min, all terminal lists pairwise disjoint, and every clique row has size at least L. Terminal sizes need not be sorted or equal. Proof is strong induction on L+number of other terminals, after actual permutation sort; the L=r boundary uses a greedy SDR, exact disjoint intersection loss budget and a natural-number product-loss inequality. The containing/avoiding-color branches are actual distinct SDR range families. The no-overlap branch removes one terminal and uses exact Pascal and bracket inequalities.
* `exact_minimum` states universal lower bound **and actual attained equality** for arbitrary prescribed pairwise disjoint terminal lists and sizes. Equal clique lists are an L-element subset of the smallest terminal. Exact ranges with one terminal are counted by disjoint powerset-cardinality families, and an actual finite injective image for outside colors. Product of the remaining terminals is exact.
* `disjoint_core_lower` and `disjoint_core_sharp` prove the exact finite blocking threshold binom(k,r+1)k^m for r clique rows and m+1 disjoint terminal rows, all k=r+m+1. Each outside row is an actual k-element list. Extendability means there is a core SDR range not containing any outside row, so every outside row has an available color. Sharp obstruction enumerates all SDR ranges and pads to any specified larger outside row count.

The actual core and outside-row argument for disjoint lists is verified. The overlapping terminal-list coloring extension, explicit graph-coloring correspondence for K_t join K_{a,b}, and final generalized Ohba threshold translation are in the manuscript, not claimed by this module.

## Reproduction
Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `bash build.sh` with MATHLIB_ROOT and LEAN_BIN set. The build checks exact source hashes, compiles a named module and fresh importer and compares all 41 axiom reports, permitting standard axioms only. No native_decide or admitted proof.
