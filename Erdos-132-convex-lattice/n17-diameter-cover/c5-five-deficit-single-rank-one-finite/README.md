# Finite phases for the single-novel split chart of a five-deficit diameter pentagon

**Proposition.** In an at-most-eight-distance planar set with subcubic diameter graph, diameter cover at least four, and a diameter pentagon with five distinct deficits, suppose the three chosen consecutive-support leaves use exactly one novel label among their endpoint splits. Then the trunk and its three-leaf witness have only finitely many configurations up to similarity. This is a finite algebraic reduction, not an exclusion of the remaining configurations. A second novel label may occur at nonsplit incidences.

This is the single-column rank-one chart of the [five-deficit dimension reduction](../c5-five-deficit-dimension/README.md). Its rank-zero and mixed rank-one companions are excluded separately. Each leaf split is a sum of two smaller angleified levels, and two consecutive old rim angles sum to more than π/3 by the [angleified span contraction](../c5-five-deficit-old-only-splits/README.md#1-exact-affine-reduction).

## 1. Exact finite angular labels

Sort the five old deficits and insert the sole split-used novel label in its strictly ordered position. It cannot be larger than every old label, since some target uses it as a strictly smaller addend. Consider every rim order up to rotation and reversal, and every possible pair of unchosen sides at nonadjacent rim positions (equivalently adjacent support sites in the star). At each of the three chosen targets, assign an unordered pair of smaller old-or-used-novel ranks. At least one pair must use the novel rank.

Eliminating the three targets in increasing order expresses all six angular values as nonnegative integer combinations of the three unsplit levels. Write these root angles as m,n,h. The sum of the **five old** levels is `A m+B n+C h=π`; all coefficients are positive, since both unchosen old roots occur themselves and the novel root appears in at least one target. Substituting out h, the strictly increasing ranks, positivity, angular aperture, and strict neighboring old sums are rational affine inequalities in m/(π/3), n/(π/3). Exact two-variable Fourier–Motzkin gives
```
29,106 split/selection assignments → 6,900 sorted feasible → 1,277 adjacent feasible.
```
The 1,277 surviving labeled charts give 868 distinct sequences of rim coefficient vectors (356 old angle rowspaces in fixed rim order). Labels not used in these equations do not affect the trunk or the three selected leaf positions.

## 2. Coprimality by exact modular specialization

On an angular chart put
```
η=exp(−iπ/C),   u=exp(−im/C),   v=exp(−in/C).
```
For an old angle `p m+q n+r h` the directed edge step is `−η^r u^(Cp−Ar) v^(Cq−Br)`. Read the rim angles by step two, form the five prefix monomials starting at one, and impose both their sum and its conjugate reciprocal. After clearing only monomials these are polynomials P,Q over Q(η). Any physical trunk gives a common zero of P,Q with u,v nonzero.

The checker certifies that each of the two elimination resultants `Res_u(P,Q), Res_v(P,Q)` is nonzero. It does not substitute a numerical approximation for η. Instead, choose a prime p≡1 mod 2C and reduce the integral coefficient ring `Z[η]` to the residue field by sending η to an explicitly generated root of exact order 2C. Such a root satisfies the cyclotomic polynomial of η modulo p; hence this is a valid coefficient homomorphism. Check that the original top degrees of both polynomials in both variables have not dropped. For each elimination direction, specialize the other variable to a finite residue where the specialized degrees are preserved and the two remaining one-variable polynomials have gcd of degree zero. The Sylvester resultant in that residue is nonzero. Therefore the corresponding resultant over the original number field is not identically zero. The modular test is a sufficient certificate of nonvanishing, not a claim that arbitrary modular solutions lift physically.

All 868 toric profiles pass both resultants. Their complex common zero sets project to finite sets on both axes and hence are finite. Each such pair determines the normalized trunk, and the chosen split profile determines the three leaf phases: its sole used novel angle is fixed by the split equations. This proves the proposition, without asserting any surviving pair physically realizes all incidences.

**Replay:** run `python verify.py` using SymPy. It regenerates the affine ledgers and all 1,736 modular resultant witnesses with exact finite-field arithmetic. No phase sample or approximation is used.
