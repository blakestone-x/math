
# Exact full-lift refinement for the symmetric AP-four template (complete)

**Theorem (sharp).** The six-anchor template `{t,u,tu,t²u,t³u,t²u²}` with eight old distances permits at most two points off its circle in an eight-distance planar set. The bound is attained even in the universal-rank-two locus. If t,u are multiplicatively independent modulo torsion, at most one outsider is possible.

The [earlier complete filtered projection](six-circle-symmetric-row-geometry.md) yields the safe cap nine. This refinement retains the same 589 projected a-factors and exact reflection restoration but attempts every projected record. It first rejects many records over small finite fields with a provably necessary test.

Fix an irreducible rational a-factor h in the projection, and one retained q-polynomial (f(a,q)) and its remaining allowed-radius rows. For a prime p in a fixed short list, choose a root a₀ of the reduction of h in F_p. Reduce each coefficient by `a ↦ a₀`; if a denominator is zero or f drops degree in q, skip this test. Otherwise a chosen prime above p in Q(a) has this residue for a, and the polynomial f has unit leading coefficient there. Any root q of f is integral at every prime above that chosen place in an extension field (normalize f to be monic). If the characteristic-zero root also satisfies an alternative in each guard row, its residue satisfies the corresponding reduced alternatives. Consequently intersection of their unions of gcd roots in F_p[q] is nonempty. A reduction that makes it empty rigorously discards the record; a nonempty reduction proves nothing and the record still receives the full number-field gcd/lcm test. This works even if the residue field extension is larger than F_p, since a collection of coprime univariate polynomials over F_p cannot have a common root in its algebraic closure.

After exact lifting restore actual reflected pins as before. For a parameter factor, compute the pair distances among all its outside pins, including the center if its radius 1 is old. If two pin coordinate numerators in the Gram basis differ by ((P,R)), the squared pair distance is

    (J P² + K P R + K R²)/(H² D²).

Compare this to the old labels v_i/D, i.e. require (J P²+K P R+K R²-H²D v_i=0) in the joint factor field. The center–pin edge is tested by (HD+U-Hv_i=0). A valid outside group is a clique in this exact compatibility graph. Any nonphysical factor is retained unless separately ruled out, making the final capacity a proved upper bound.

The exact completed run has 589 projection factors and 1,685 representative profile records. The modular sieve rejects 1,215 records and passes 470 to the exact field lift. There are 259 finite noncentral fibers after reflection, 257 with one pin and two with two pins. The exact compatibility graph maximum is two. In every factor where two is possible its size-two clique uses the center (there is only one noncentral pin in each such factor). Thus independent parameters admit at most one outsider, since the center would require an old squared chord 1, a torsion monomial relation.

For a sharp universal-rank-two witness use (a=(1+3sqrt5)/4), (q=1/2). The quadratic (a²-a/2-11/4=0) has the specified real root in ((-2,2)), and the trace-conic chart produces unit t,u. The old squared labels are distinct and nonzero. Pin (6,0,0) is an exact off-circle point with remaining radius labels (6,4,4); old label 4 is the center radius 1, and old label 3 is the distance squared between the center and this pin. No old squared radius is 4, so the six anchors have no antipodal pair. Their eight old colors therefore yield exactly seventeen directed angular differences, the same as the formal monomial mask. No additional difference relation occurs, and the universal rank is two. This witness is actual multiplicatively dependent (u is a sixth root of unity); it is not an actual-independent sharpness witness.

Exact replay:

    python verify_six_circle_rank_two_symmetric_row_sharp.py

The complete characteristic-zero survivor and pair graph run exited zero. The separate exact witness calculation checked all polynomial remainders for the specified quadratic parameters. The prior faster cap-nine checker is unchanged.
