# Verification record

## Mathematical source

The paired manuscript was prepared from two separate frozen proofs and consolidates their common generic face lemma once.

- Frozen divisor-arithmetic proof: 19,734 bytes, complete exact branch fields, Smith divisor matrix, separable/inseparable degree, prime count, genus, and rationality pattern.
- Frozen universality proof: 12,016 bytes, arbitrary finite radical extension over any finitely generated $L/k$, prescribed diagonal lattice basis, exact comparison realization, rational-base field spectrum, and quantitative degree bounds.
- Joint source `paper.tex`: draft 36,891 bytes, SHA-256 `a7c16653d4f8d3fd9b1bfe6532eba1c79302da3d44400080648877a26be0db18`. Any later typographic or bibliography-only change must be separately recorded against the reviewed final source and manifest.

## Independent mathematical checks

The divisor-arithmetic proof was independently cold-audited by the research lead and the separate coupled-grid verification lane, both passing. These audits checked the nilpotent outside-face quotient and exact group-algebra localization, Smith root equations, all-prime field equality and prime count, tame Kummer pairing and local ramification, exact $p$-height in a separable extension, purely inseparable degree and genus invariance, and the three-branch case in the rationality classification.

The universality proof was independently cold-audited by the source/branch arithmetic lane and the coupled-grid verification lane, both passing. These audits checked arbitrary radical extensions, exact face exposure on barycentric boundary lattices, enlargement by disjoint filled triangles to permit the specified non-divisibility-ordered Smith diagonal, field recovery from a target's chosen basis, variable-normal full multicone realization, maximal separable and purely inseparable curve-field classification, the bounded-incidence Newman Lemma 1 upper bound, and the Hadamard lower bound.

The paired manuscript cites and does not replace the previously audited rational-witness and elliptic-support obstruction papers. A separate final source-fidelity review and actual compilation are to be recorded by the integrator after staging the exact publication revision. No external peer review or formal theorem-prover verification is claimed.

## Exact executable diagnostics

### Topological construction

The separately executed `check.py` (SymPy exact integer Smith normal form) and `check.json` cover nine finite complexes for cyclic-factor lists
`[2], [3], [4], [5], [6], [7], [2,2], [2,3], [3,4]`.
The checker explicitly constructs mapping-cylinder Moore complexes, verifies original integral cycle-boundary Smith invariants (including non-Smith-ordered input lists), and tests the exposed face of the complete tripartite comparison cone. It checks 599,535 triples overall, 2,322 active; three small cyclic cases and the `[2,2]` case have an independent direct barycentric Smith computation. (Four direct subdivision Smith checks in total.) All assertions passed in the recorded execution. This is a finite implementation check, not the general bounded-incidence construction.

### Divisor arithmetic

The Python diagnostic `check-divisor.py` and `check-divisor.json` have a final successful exact execution, repeated twice (exit status 0). Eight named cases include the RP2 elliptic obstruction, rational Klein-four field, genus-one $C_3^2$ field, duplicate radicals, pure $p$-height, mixed tame and pure roots, constant roots, and an empty radical list. The checker enumerates 2,275 exhaustive degree-zero two-column divisor residue arrays at common exponent $m=1,\ldots,6$, plus 440 reproducible random cases with varying exponents, divisors and characteristic. It compares finite row and column subgroup cardinalities, row order to the gcd expression, verifies the sum-zero row relation, genus integrality/nonnegativity, exact genus-zero branch-pattern characterization, and divisibility of the predicted branch and field degrees. All final assertions passed.

An initial implementation attempt of this diagnostic incorrectly included zero divisor entries in the minimum $p$-valuation calculation; this produced a well-defined checker error (not a mathematical counterexample). The final checker filters zero entries as required by the formula and was rerun successfully twice. No test failure is hidden by the final record.

## Source and priority gate

Exact pinned prerequisites:
- `80d4aaf3fbfdc0909ff65bc07e7f95b0097a21bd`: rational shared-source joint witness and finite generic branch criterion, including chart invariance, no explicit Smith/divisor characterization.
- `3152cdb59990e534693da3f7de14243f8405112f`: explicit RP2 index-two torsion elliptic obstruction, one construction rather than universal radical fields.
- `3c50be90cc329514e5f7ea523cc123ed87d3c0a7`: connected variable-normal-center normalized incidence and full reduced-multicone prerequisites.

Current main screened at `a6b2f16e73f86bdc41d33eade5c679da531a6a0b`; targeted searches across repository code, indexes and archives examined related Kummer/Northcott and exceptional-genus programs and exact predecessors. Rolling 90-day search (October 4, 2026–January 2, 2027) and historical searches used alternative terminology including Kummer comparison fields, toric incidence, shared-source tensor multiplication, fiber cone Moore space saturation, and divisor genus.

Strong adjacent primary literature explicitly credited:
- Grosselli–Mohajer, [Shimura subvarieties in the Prym locus of ramified Galois coverings](https://doi.org/10.1007/s13348-021-00342-5), Section 3.5, equations (3.1.4) and (3.1.5): the exact classical tame abelian-cover divisor matrix genus and degree formula over the complex numbers. No priority claim for that formula.
- Eisenbud–Sturmfels, [Binomial ideals](https://arxiv.org/abs/alg-geom/9401001), Theorem 2.1 and Corollary 2.2: partial-character lattice saturation.
- Newman, [Small simplicial complexes with prescribed torsion in homology](https://arxiv.org/html/1707.09271v2), Lemma 1: dimension-two complexes with $O(\log |G|)$ vertices and bounded face-incidence degrees; hence $O(\log |G|)$ faces, as used here.
- Stacks Project [Tag 09I6](https://stacks.math.columbia.edu/tag/09I6), Kummer extensions; [Tag 0CD0](https://stacks.math.columbia.edu/tag/0CD0), purely inseparable maps and genus invariance in the smooth/perfect-base setting.

Live OpenAI/math pin `a2bbc6fd79ca59f967fa6599169d1e688ca75185` unchanged; live Formal Conjectures and isitsolved screened for related new claims. The official Erdős Problems website was unavailable to the public web lookup, so there is no claim of exhaustive registry coverage. No matching application to the PI comparison realization framework was found in the reviewed literature. This is a bounded source gate, not a proof of originality.

## Limitations

All constants are algebraically closed. The divisor test assumes a rational function field and a given parameterization, not arbitrary higher-genus Picard data. The universal radical extension construction allows arbitrary finitely generated $L/k$ and uses a variable normal affine center. The $O(1+\log D)$ bound in actual field degree is given for the degree-maximal presentations realized for rational base, not general redundant radical lists. The full nonreduced normalized generic comparison algebra is not classified beyond its face-quotient description and reduced branch fields. The three-layer Hadamard estimate is not a general lower bound for all PI algebra constructions.

## Final integrator receipt (January 2, 2027)
Two independent manuscript fidelity reviews passed on the 36,891-byte source. The final changes are the aligned display for a formerly overfull line and explicit characteristic-not-two scope for two illustrative examples; no theorem change. Final source SHA-256 64773ce07f7708258d8372e4a1afa297c924ccd627e9891e8c8bf8b4e99fa88a; nine-page PDF SHA-256 ba4ba606336866865654679874fe602936191d78c3af607c81b9f8b4f80d8c5b; compiled cleanly and all pages visually inspected. Independent replay of the topology diagnostic matched byte-for-byte; divisor diagnostic JSON matched exactly (only trailing newline differs).
