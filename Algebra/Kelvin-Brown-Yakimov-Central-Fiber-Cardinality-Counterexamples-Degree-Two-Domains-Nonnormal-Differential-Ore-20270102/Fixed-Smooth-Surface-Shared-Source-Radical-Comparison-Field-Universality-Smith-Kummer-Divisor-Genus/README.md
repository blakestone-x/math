# Universal radical comparison fields and an exact divisor criterion for rational shared-source PI realization

**January 2, 2027 · Two independently audited complementary mathematical results**

[Read the paper (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md)

This paper advances the prescribed shared-source PI multiplication problem in two directions. First, it replaces the finite generic comparison branch search for rational joint support with exact lattice and divisor arithmetic. Second, it proves a converse: every finite radical-generated extension over a finitely generated function field over an algebraically closed ground field can be the unique common field type of all generic normalized comparison branches.

## Main statements

- **One common branch field.** The active comparison face supplies a sublattice $L_0\subset L_{\rm sat}$. Smith normal form turns its generic face quotient into a finite tensor of binomial root algebras. All generic prime residue fields are isomorphic over the base function field to one compositum of radical roots.
- **Exact rational-base arithmetic, in all characteristics.** For $L=k(t)$, the tame quotient is computed by the column span of a divisor matrix modulo its common prime-to-characteristic exponent. This gives the separable degree, every tame ramification index, the genus, and the exact number of generic primes. The $p$-height of each defining function gives the exact purely inseparable degree, without changing genus.
- **Exact fixed-surface test.** After the generic tensor equations and unsaturated comparison relations pass, an irreducible rational joint support has a rational normalized witness precisely when the tame cover has no branch points, two branch points, or three index-two branch points. Every passing table has an actual split fixed-surface realization with the complete prescribed reduced joint multicone. Every failing table with this prescribed support has no such realization.
- **Converse universality.** A barycentric subdivision of a simplicial complex with prescribed integral homology torsion encodes any prescribed radical-generated extension as the common branch field. This works for all finitely generated $L/k$, not merely rational curves, over a variable normal affine center. A degree-maximal radical presentation gives exactly one generic prime.
- **Curve spectrum and PI degree.** Over $k(t)$, precisely the finite extensions whose maximal separable subextension is Galois abelian of prime-to-characteristic order arise; the purely inseparable degree is unrestricted. Such a field of degree $D$ can be forced with PI degree $O(1+\log D)$ by Newman's bounded-incidence complex. Every realization in this three-layer comparison model has PI degree at least $\sqrt{6\log D/\log 3}$. The two bounds are not asserted to be asymptotically matching.

This is a prescribed-geometry classification. It does not rule out a realization of the same tensor table with a different support, classify arbitrary reducible or nonreduced joint schemes, or compute a general higher-genus branch field by divisor residue data alone.

## Predecessors

- [Rational joint witnesses on a fixed smooth surface](https://github.com/blakestone-x/math/commit/80d4aaf3fbfdc0909ff65bc07e7f95b0097a21bd)
- [Torsion-induced genus obstruction for rational joint support](https://github.com/blakestone-x/math/commit/3152cdb59990e534693da3f7de14243f8405112f)
- [Variable-normal-center toric and exact reduced-multicone criteria](https://github.com/blakestone-x/math/commit/3c50be90cc329514e5f7ea523cc123ed87d3c0a7)

The classical Kummer degree/genus formula itself, partial-character saturation, Frobenius genus invariance, and Newman's topological construction are credited. The contribution is the exact application to shared-source PI normalized incidence and the converse realization theorem. External review and absolute priority remain provisional.

## Reproducible diagnostics

- `check.py` and `check.json`: nine finite Moore-complex examples, all 599,535 complete tripartite comparison triples checked, including 2,322 active ones; exact integer Smith forms on all original complexes and selected small barycentric subdivisions.
- `check-divisor.py` and `check-divisor.json`: eight named examples, 2,275 exhaustive divisor residue arrays, and 440 deterministic random mixed-characteristic cases. Exact finite abelian subgroup cardinalities, local orders, branch counts, genus and rationality pattern, and inseparable degree bounds are checked.

These diagnostics supplement the analytic and algebraic proofs. They neither replace the general theorems nor constitute a formal proof in Lean.
