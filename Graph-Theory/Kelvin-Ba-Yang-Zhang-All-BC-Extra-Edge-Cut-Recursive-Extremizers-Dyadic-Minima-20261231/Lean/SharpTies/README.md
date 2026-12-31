# Lean: sharp saturation and exact maximum multiplicity of BC extra-cut orders

This is the separate complete formalization of **Theorem 4** of the parent *All-order minimum extra edge-cut structure in bijective connection graphs*, commit 4dc1350bf2e92072b7cd0455ae7a585a493d7127, Graph-Theory/Kelvin-Ba-Yang-Zhang-All-BC-Extra-Edge-Cut-Recursive-Extremizers-Dyadic-Minima-20261231. Original exact parent TeX (Git blob f6fa7f722d8b8b336cdb14c52ac4fa5d61011726) is included. The theorem is a continuation of the separately frozen actual-graph Theorems 1–3 formalization. The eight original proof modules are byte-identical; their frozen source and artifact manifests are included for comparison, and all dependencies are rebuilt from source here.

## Exact theorem

**`BC.source_sharp_ties`** proves for every actual arbitrary binary bijective-connection graph of dimension n≥1, and every feasible integer threshold 1≤m≤N=2^(n−1):

* The sharp cutoff M=(N+2)/3 (integer division, i.e. ceiling(N/3)) is itself feasible.
* The actual minimum extra edge-cut value is N iff m≥M.
* In the saturation interval, **all** optimal smaller-component orders are exactly the dyadic ceilings from M intersected with the feasible interval [m,N].
* The number of distinct optimal smaller-component orders is at most floor(n/2)+1, attained **if and only if** m=M.

This is the full unrestricted mathematical statement of the parent's sharp multiplicity and saturation theorem, including n=1,2,3. The actual graph/cut/optimal-order semantics are inherited from the already verified base modules, rather than assumed as an abstract finite sequence.

## Proof

* Valuation: actual dyadic factorization and unique trailing-bit valuation; exact characterization of dyadic rounding, monotonicity; next distinct candidate is r+2^v2(r), and candidate valuations strictly increase. The exact profile slope is 2^v2(r)(n−2 pop(r)−v2(r)). If the next candidate advances valuation by just one, its population count stays the same.
* TieBound: any pair of distinct optimal **nonterminal** orders has a valuation gap of at least two. A gap of one would force an adjacent tied step and then a strictly decreasing next step. Thus floor(v2/2) is injective into a set of floor(n/2) possible labels for the nonterminal optimal orders; the terminal order contributes at most one more.
* Saturation: the elementary recurrence T_0=0, T_(h+1)=4T_h+2 gives the binary pattern with h set bits. U_h=T_h+1 is odd with h+1 set bits and 3U_h=2^(2h+1)+1. This produces the exact threshold and all its dyadic ceiling candidates, including the final terminal carry; every candidate has zero slope and hence the profile equals N. The candidate list is proved exhaustive, and its cardinality is exactly floor(n/2)+1.
* Sharp and TieTheorem: the profile at M−1 is strictly less than N whenever it is a feasible earlier order; this establishes the sharp threshold. At thresholds above M the full optimum set loses M, proving strict decrease in multiplicity. The final theorem transfers the numerical optimum to the actual graph's minimum cut value and actual smaller-component-order set.

The earlier paper's arithmetic-operation cost bound and ordinary cube automorphic lexicographic classification are not formalized here; the new structural, full-argmin, and sharp multiplicity assertions are.

## Reproduce

Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with built Mathlib dependencies. All 13 modules are rebuilt into a fresh directory and their exact theorem axiom reports compared byte-for-byte with a fresh final import. No native decisions, admissions, or nonstandard axioms accepted. No compiled artifacts included.
