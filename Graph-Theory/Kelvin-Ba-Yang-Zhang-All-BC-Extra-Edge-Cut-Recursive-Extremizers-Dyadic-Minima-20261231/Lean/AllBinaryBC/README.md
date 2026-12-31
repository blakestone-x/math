# Lean: actual binary bijective-connection graph extremizers, minimum extra cuts, and dyadic minimizing orders

Parent: *All-order minimum extra edge-cut structure in bijective connection graphs*, commit 4dc1350bf2e92072b7cd0455ae7a585a493d7127, Graph-Theory/Kelvin-Ba-Yang-Zhang-All-BC-Extra-Edge-Cut-Recursive-Extremizers-Dyadic-Minima-20261231. Exact source TeX Git blob f6fa7f722d8b8b336cdb14c52ac4fa5d61011726 is included. The parent credits the classical Harper–Lindsey–Bernstein–Hart profile, Zhang–Meng–Yang–Tian's prior BC numerical profile and cut formula, and Ellis–Keller–Lifshitz's ordinary cube equality theorem.

## Exact results

* **`BC.source_extremizers`** and **`BC.extremal_join_iff`**: every actual graph in the recursive binary perfect-matching family has maximum induced-edge count E(r) at every order r. The full recursive equality iff requires extremal children, exactly min(a,b) matched cross edges, and equality of the numerical digital-count bound. Every extremal set and its complement are connected when nonempty.
* **`BC.source_extra_cuts`**: for every actual such graph of dimension n≥1 and feasible m≥1, there is a minimum valid extra edge-cut; its value is the exact minimum of ξ_n(r) over m≤r≤2^(n−1); **every** actual minimum cut is precisely the boundary of an extremal subset of a minimizing order, and conversely. The actual number of residual connected components is exactly two.
* **`BC.source_candidate_orders`**, **`BC.all_minimizing_candidates`**: the set of all minimizing integer orders is exactly the minimizing subset of at most n explicit dyadic ceilings. The statement also classifies every actual minimum extra cut using its extremal subset and candidate order. The full aligned-block identity is proved, and a strict midpoint argument excludes every noncandidate point.

The underlying graph is not an abstract numerical recurrence. `Graph n` is the complete recursively matched family with arbitrary permutation at every merge. `edgeSet` is a finite set of actual oriented vertex pairs on Fin(2^n), with unique increasing orientation. `induced`, `boundary`, and residual edge deletion are actual finite edge-set operations. Connectivity and components are defined by the reflexive transitive closure of the corresponding undirected adjacency relation. The actual numeric popcount bound is proved directly by strong induction on the four parity cases, so no unformalized cube edge-isoperimetric theorem is assumed.

The paper's arithmetic-operation cost analysis, cube-specific automorphic lexicographic shape theorem, and separate sharp multiplicity/saturation theorem are not asserted as formalized in this package. The theorem statements above are the unconditional arbitrary-BC structural theorems and the complete all-minimizer dyadic candidate characterization.

## Proof modules

* Digital: literal population-count sum, direct superadditivity E(a+b)≥E(a)+E(b)+min(a,b), full power-of-two and complement identities.
* Graph: arbitrary recursive perfect-matching graph, actual edge sets, exact induced-edge decomposition.
* Extremal: upper bound and attainment, recursive equality iff, induced path-lifting and connectivity.
* Boundary: regular complement identity by direct recursive counting, extremal complementary connectivity, actual edge partition and exact boundary count.
* Cuts: exact residual adjacency/components, boundary restoration and cut validity, full actual minimum-cut iff and two-component theorem.
* SourceTheorem: actual finite min-cut existence and profile value, source Theorems 1–2.
* Dyadic and Complete: actual digital profile chord, candidate containment and full optimal-order iff.

## Reproduce

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with required imports built. All eight proof modules are compiled into a fresh temporary directory and source axiom reports compared byte-for-byte to a fresh final import. Only three standard Lean axioms are accepted; no native decision, admissions, or nonstandard axioms. No compiled files included.
