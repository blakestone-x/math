# Lean: explicit counterexample to strong-equistability substitution closure

This formalization proves the literal 44-vertex versus 45-vertex counterexample in the accompanying Mahadev–Peled–Sun manuscript. The 1994 conjecture was restated as open by Milanič–Trotignon (arXiv:1407.1670v1 §6, JGT 83 (2016)). Their equistarable/line-graph connection and C11({1,3}) gadget are credited. The manuscript's infinite family is not asserted in Lean; the single explicit 44→45 counterexample is sufficient to disprove closure.

## Exact objects and theorems

`EquistableBase.lean` defines H by 20 vertices and 44 distinct unordered edges, with the 17 internal H0 edges (1 distinguished, 12 ordinary P–N, 4 special P–N), 22 step-1/step-3 edges in the disjoint 11-circulant, and 5 attachments. Internal edge order differs harmlessly from the manuscript's sorted fixture, because the two circulant steps are listed separately. The endpoint function, adjacency and graph order are literal. `Gadj` is disjointness of endpoint sets, i.e. the complement of the line graph. `Stable` and `MaxStable` are exact usual independence/maximality predicates on finite vertex sets. `maxStable_iff` proves these sets are precisely the full stars, using the checked triangle-free H and pairwise-incidence argument. `explicit_positive_normal` verifies the exact positive weight numerators over 400 in the manuscript.

`G2adj` is the actual K2 substitution at distinguished edge 0, on 45 vertices. `twins_adjacent`, `twin_same_neighbors`, and `G2_symm`/loopless show actual true-twin adjacency. The projection and lifting theorems prove the lifts used are maximal stable sets. `twin_normal` forces both twins' weight equal and produces an actual normal weighting of G. `obstruction_equation` derives 2w(e)+Σ_attach w(f)=1 using the signed P/N vertex-potential sum. `forbidden_card`, `forbidden_not_stable`, and `forbidden_weight` prove the concrete seven-element forbidden set is nonstable but always weight one for every real normal weighting of G'. Thus `substituted_not_equistable` is an unconditional theorem using the exact definition of ordinary equistability.

`EquistableStrong.lean` proves the original G is genuinely strongly equistable for arbitrary real weights, not only rational fixtures or bounded samples. The actual incidence linear map and edge-set functional use Mathlib linear maps. `constant_annihilates` proves a functional constant on every positive normal vector annihilates the kernel by explicit real perturbation, preserving positivity and all normal equations. `constant_potential` uses the field dual-map range annihilator theorem to derive real vertex potentials for every purported constant-weight edge set; their sum equals the constant.

The circulant potential classification first derives exact alternating integer double potentials from the eleven Hamilton bits. The aggregate bound limits the number of one-bits to two. The compact finite certificate handles the empty, singleton and all pair cases over Fin 11 by ordinary kernel `decide` (not native_decide); it checks the precise step-three constraints and proves every such double potential is zero or one-hot with value two. The two disconnected-block normal weights and nonnegative potential sum are checked explicitly. `H0_zero` uses the five-cycle and remaining incidences to force zero potentials; `H0_binary_if_Zzero` proves all H0 potentials are binary by the explicit P/N inequalities, excluding negative N potentials. `all_potential_classify` combines the two blocks and attachment conditions and proves the actual constant-weight indicator with nonempty support and weight ≤1 is a full star.

The final unconditional theorem
```lean
theorem actual_counterexample :
  StrongEquistable Gadj ∧ ¬ EquistableGraph G2adj
```
proves the exact finite counterexample. `explicit_sizes` gives 20, 44, 45. Definitions use finite indexed adjacency and finite sets, rather than Mathlib SimpleGraph, to avoid unnecessary dependencies. There are no unproved algebraic hypotheses or numeric-only proxy claims. The infinite-family extension, not needed for the negative answer, remains in the manuscript.

## Reproduction

Lean 4.30.0-rc1 commit 714601ba; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Point MATHLIB_ROOT at a built pinned checkout and LEAN_BIN at this executable; run `bash build.sh`. The two named modules are rebuilt in an empty temporary output directory, then fresh import checkers repeat exact axiom reports. Author verified 44 base and 31 supplemental named declarations with standard axioms only (propext, Classical.choice, Quot.sound or fewer), no warnings, admissions, native_decide or custom axioms. The independent replay is performed separately.
