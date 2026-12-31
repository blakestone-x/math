# Ueno pentagonal Kempe annular amplifier (Lean)

These three independent modules formalize the strengthened finite and local graph components of the Ueno pentagonal Kempe gap counterexample, arXiv:2612.46238v1, Conjectures 7.1, 7.4, and 7.6. The accompanying counterexample manuscript gave a 131-vertex bound using balanced sign words; the all-sign path connectivity theorem enables the explicit 111-vertex improvement. 

## Actual checked scope

* `UenoPath.lean`: `same_endpoints_reachable` proves all two-sign words of equal length and equal total residue in ZMod 3 are linked by adjacent swaps and triple flips. `walk` maps sign words to actual proper paths using three colors; `move_walk` maps the two local replacements to actual singleton or consecutive two-color changes in the path list, with equal exterior color. `all_fixed_paths_connected` proves every proper fixed-endpoint path filling is linked by these local changes. `fillings_mem`, `fillings_nodup` and `fillings_length` give the exact finite enumeration of all actual path lists, and `wordCount_exact` proves the closed counts U=(2^L+2(-1)^L)/3 and V=(2^L−(-1)^L)/3. `path_count9` evaluates U=170, V=171; `path_count13` verifies the older length. `twoColor_tail_unique` proves uniqueness under a two-color palette.
* `UenoBoundary.lean`: finite typed cyclic boundary functions ZMod5→Fin4. The actual nonfull compatible outer-word filter includes proper outer adjacency, diagonal adjacency and the odd-length unequal-apex endpoint constraint. `base_normalization` proves every full proper inner pentagonal boundary is a cyclic shift and color renaming of the same pattern (0,1,0,2,3). Actual count invariance follows by reindexing. `boundaryTypes_exact` verifies the six compatible outer assignments for that pattern and `uniform_bound_formula` proves the exact weighted bound U²V²+UV³+2UV²+V³+V² for arbitrary U,V. For L9, the weight is 1710072162 per core coloring. `nonfull_total_bound` gives 820834637760 for at most 480 core colorings; `exact111_ratio` establishes the 17/21 lower fraction if the full count is at least 24·170·171⁴.
* `UenoSeed111.lean`: actual finite graph adjacency on Fin111, generated from the licensed Righi 66-vertex disk plus the length-nine five-fan annulus. The graph is simple symmetric, contains the Righi disk induced and has the correct induced outer pentagon. Every internal fan vertex's four neighbors are checked, and all vertices are covered by their concrete types. The seed has exactly one equal-endpoint path and four unequal-endpoint paths, so the checked product is 170·171⁴; the global color relabelings inject into actual proper colorings. The particular seed is a proper full outer copy, and the singleton at vertex 67 is isolated in its two-color induced subgraph so changing it gives an actual proper nonfull outer state. `single_preserves`, `pair_preserves`, `singleton_fan_swap` and `two_vertex_fan_swap` connect the local color-change patterns to actual graph Kempe component predicates and prove they preserve properness.

The final global counting proof in the accompanying paper uses these finite graph/path facts, the persistence and size of the Righi core class, and the annulus embedding and restriction argument. This module set does **not** claim a Lean theorem about the entire global Kempe equivalence class cardinality, nor a Lean formalization of the topological disk embedding or Ueno's implications among conjectures. The exact fraction inequality is formalized under the numerical full-count and nonfull-count inputs; the global connection from those counts to the entire same class is the source manuscript argument. No external solver is used for the new kernel enumerations.

## Righi prior and data license

The core adjacency and seed derive from Michael Amor Righi, [GitHub repository](https://github.com/righi/kempe-degree-five), [Zenodo](https://doi.org/10.5281/zenodo.25365237). The prior [Witness67.lean](https://raw.githubusercontent.com/righi/kempe-degree-five/main/lean/Witness67.lean) gives the normalized 20-class closure, sphere and spanning-cycle checks. These are prior work and not rechecked in this module. Source witness text SHA256 8bf9ac4fa23047012639febfc81db2e09ba64ca20ef9dc56e9b6d901e0379a2c. The source's [MIT license](https://raw.githubusercontent.com/righi/kempe-degree-five/main/LICENSE) is included verbatim in the seed module containing the derived data, and accompanies the parent paper.

## Reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. 

```sh
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean ./build.sh
```

The clean build checks exact source hashes, compiles all named modules and independent import-only axiom reporters, and compares all 90 reports (42+18+30). The typed graph and boundary census can take several minutes in the kernel. 
