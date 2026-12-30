# Boolean non-redundancy R181: exact finite conditional link reduction

Pinned Lean 4.30.0-rc1 and Mathlib. This formalization verifies the finite reduction underlying the Brakensiek–Guruswami–Putterman R181 subcubic upper bound, but not the external asymptotic triangle-removal theorem.

## Principal theorem
`BooleanNRD181.finite_reduction_bound` states: for any finite variable type V, any finite set E of ordered quadruples from V (including repeated coordinates), and any natural number M, if E is R181-nonredundant in the literal shared-variable witness sense, and every finite ordered triple instance on three independent V-parts conditionally nonredundant for the literal pair P'={001,011,101,110}, Q'=P'∪{000} has cardinality at most M, then
  |E| ≤ 16 |V|² + |V| M.
The actual source Lemma 4.7 supplies M=O(n²/2^{Ω(log* n)}) for these links, giving the prose subcubic result. This external estimate is the explicit premise, not smuggled in as a conclusion.

## What is actually checked
- Literal R181 relation and weighted P,Q after the fourth coordinate flip; exact truth tables verified by kernel `decide`, no native oracle.
- Original shared-variable witnesses become independent partite assignments, preserving repeated-coordinate semantics. Q-witnesses can also be lifted explicitly to V×Fin 4, with injective edge map and evaluation equality.
- Exact partition G,H of all P constraints, disjoint, such that G is conditionally nonredundant P|Q and H is Q-nonredundant. The single conditional violation is 1111. For every fixed first coordinate, literal link witness has the first and three remaining selected bits true. The complement of the last three bits gives the source's exact P'|Q' (R299 link). Actual witness maps, not counting assumptions.
- Every label d induces a matching; for any distinct labels d,d', its endpoint set contains at most two edges of the d'-matching. This is proved for arbitrary finite B,C by actual witness constraints and union of two at-most-one-edge classes, not a finite enumeration of example graphs.
- Exact degree-two polynomial w(w−2) over ZMod 3 vanishes precisely on Q. Explicit feature coefficients in V×V encode all repeated-variable monomials; actual linear evaluation map on those coefficients yields polynomial equality. A diagonal evaluation on nonredundancy witnesses proves actual linear independence, hence at most |V|² Q-nonredundant constraints. This slightly looser finite bound than 1+N+binom(N,2) in the paper suffices and does not claim the sharper count. The lifted 4n variable bound gives 16n².
- Exact fiberwise link-size summation via bijection and cardinality, combined with the actual partition and Q bound.
- Arbitrary finite real multiplicity array deletion inequality: if ∑(ell²−ell)≤2n² and entries nonnegative, then ∑ell≤r+√(2n²r), with r the set cardinality. This is the Cauchy–Schwarz and corrected linear-term estimate used after triangle removal, including r=0.

## Scope
The source R299 Lemma 4.7 and its Fox triangle-removal quantitative asymptotic, the graph triangle/removal interpretation and asymptotic absorption are not formalized. The source paper's lower bound and full classification also remain outside the formal theorem. No claim this resolves R181 exactly, no claim that the graph triangle-removal theorem itself is Lean-verified. Priority and independent research reception are separate.

## Reproduce
Set MATHLIB_ROOT and LEAN_BIN to the pinned checkouts/executable, MATHLIB_DEPS if dependencies are separate. Run ./build.sh to compile Full.lean into a fresh directory, then Check.lean in a separate import. The source and importer each report exactly 32 declaration axiom sets; only standard propext, Classical.choice, Quot.sound or fewer. No sorry/admit/native_decide. Exact frozen source stdin compile returned exit zero, no warnings or errors. Independent root replay required before public release.
