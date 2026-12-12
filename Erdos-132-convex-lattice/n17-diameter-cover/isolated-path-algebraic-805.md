# Finitely many distinct-palette shapes at the Erdős #132 fifteen-hull isolated path

In the fifteen-hull, ten-diameter-edge, one-diameter-tree isolated-chord case of [803](altman-isolated-chords-803.md), the two alternating turns cannot vary freely. The explicit algebraic obstruction below is nonzero. Thus every such configuration lies on a proper real algebraic curve in its two shape parameters; this is not a proof of nonexistence.

Normalize the second distance to 1 and identify the plane with the complex numbers. Take the positive angles from the orientation of [803](altman-isolated-chords-803.md), then use their reflection in the normalized plane. Put \(x=\tan((\pi-\alpha)/2),\, y=\tan((\pi-\beta)/2)\) and \(z=(1+ix)/(1-ix), w=(1+iy)/(1-iy)\). For the reflected chain, the five successive edge vectors are \(1,-z,zw,-z^2w,z^2w^2\). Let \(P_0,\ldots,P_5\) be their successive partial sums (starting at zero). By 803 their physical hull indices are \(9,1,8,0,7,14\); \(P_1,\ldots,P_4\) are diameter-isolated. Every chain pair is non-diametral: the only pair not touching these four isolated sites is \(P_0P_5\), of physical cyclic step 5, whereas a diameter has step 6 or 7. The squared chain lengths are contained in the seven rational functions \(v_{01}, v_{02},v_{13},v_{03},v_{04},v_{15},v_{05}\), where \(v_{ij}=|P_i-P_j|^2\). Indeed all edges have the same length; two-step and four-step lengths each depend only on the starting parity by rotation; all three-step lengths agree by 803. The rational functions have no poles on real \(x,y\).

Let \(V\) be this seven-entry list. Apart from the finitely many pairwise collision equations \(V_i-V_j=0\), these are exactly the seven allowable nondiametral squared lengths: the whole set has at most eight distance labels. Put \(a=P_1,b=P_2,c=P_3,e=P_4,\ U=b-a,V'=c-a\). For each triple \(A,B,C\) chosen *with repetition* from the list, solve
\[
 2U\cdot Y=A-B+|U|^2,\qquad 2V'\cdot Y=A-C+|V'|^2.
\]
The coefficient determinant is nonzero because the three anchors are strict hull vertices, hence noncollinear. Let \(X=a+Y\) be the unique solution (rational in \(x,y\) wherever the determinant survives). It realizes the triple with a valid fourth distance exactly when
\[
 |Y|^2-A=0,\qquad \prod_{D\in V}(|X-e|^2-D)=0.
\]
All thirteen points outside the four anchors must arise in this way, each from a different ordered triple.

At \(x=1/7,y=1/11\), exact rational arithmetic gives seven distinct palette entries, nonzero determinant and only four valid triples (including the two outer chain sites). This is a specialization of the parametrization, not a claimed geometric realization of the full case. To give a specific nonzero algebraic obstruction, take as factors all pairwise palette differences and the trilateration determinant. For **each invalid triple at the specialization**, include the first displayed residual if nonzero there, otherwise the second. Clear denominators. The resulting polynomial is nonzero at the specialization. If a real realization has seven distinct labels, it requires 13 successful triples: some triple outside those four must therefore succeed, annihilating its chosen factor. A palette collision already annihilates its difference factor. This proves the assertion without assuming that numerical sampling decides feasibility.

Reproduction: the standalone checker uses Python's exact fractions, no tolerances. The general isolated-path case, and the seventeen-point problem, remain open.

## A finite set of shapes when all seven chain lengths are distinct

In the seven-label case there are at most **6,161,660** possible ordered complex parameter pairs \((z,w)\), prior to enforcing unit modulus, the angle inequalities, and the rest of the geometry. This is an upper bound on possible *shapes*, not a count of counterexamples. A finite embedding bound follows: for a fixed shape the 13 outside sites belong to at most \(7^3\) uniquely trilaterated positions, and the diameter is then recovered as the maximum pair distance. We do not assert that all or any candidates are realizable.

We give a small exact factor-incidence certificate. Write \(H=z^2w^2\). Give Laurent monomials in \(z,w\) the involution \(z\mapsto z^{-1},w\mapsto w^{-1}\); on the unit circle this is complex conjugation. For a displacement \(s\) write \(L(s)=Hs\bar s\) and let \(V_0,\ldots,V_6\) be \(H\) times the seven squared lengths in the order above. They are polynomials over \(\mathbb Z\).

Consider a point whose squared distances to the four successive isolated anchors are \(A/H,B/H,C/H,D/H\), where \(A,B,C,D\) are entries from this list. Put \(U=H+B-A,\ T=H+B-C\). The consecutive anchor triple has unit short arms from its middle point and angle with cosine \(h=(w+w^{-1})/2\). Dotting the putative displacement from the middle anchor with those two unit arms gives \(U/(2H),T/(2H)\). Its squared length is \(B/H\). The \(3\times3\) Gram determinant is zero, equivalently
\[
 F_X(A,B,C)=-(X^2-1)^2BH-X^2(U^2+T^2)+X(X^2+1)UT=0,\qquad X=w .
\]
Applying the same relation at the next triple gives \(F_z(B,C,D)=0\). These are necessary; the checker never assumes that the two triple tests alone glue to a four-anchor position.

Factor all 196 (by outer-end symmetry) Gram polynomials of each orientation over \(\mathbb Q[z,w]\). A zero polynomial is valid everywhere. Remove irreducible factors of \(zw(z^2-1)(w^2-1)\prod_{i<j}(V_i-V_j)\): none can vanish for a real, nondegenerate seven-label chain. Track each remaining irreducible factor up to a scalar, and list the ordered triples which have that factor. Outside all remaining curves, the two identity lists permit only four distinct triples \(A,B,C\) for which *some* \(D\) passes. On just one curve, adjoin the triples divisible by its factor to the respective identity lists, then join the lists on the two overlapping entries. There are 388 different factors; the resulting upper bounds on compatible triples have histogram
\[
 4:320,\quad 5:57,\quad 6:5,\quad 7:1,\quad 8:4,\quad 9:1.
\]
The count of 13 necessary distinct triples is therefore possible only where two different remaining factors vanish.

Distinct irreducible polynomials over \(\mathbb Q\) have no common complex component (extension of scalars preserves coprimality of such plane polynomials, by the resultant or by conjugation). Bézout bounds their affine intersection by the product of their total degrees. The degree sum over the 388 factors is 3516, and the sum of squared degrees is 38936. The claimed bound is \((3516^2-38936)/2\). All these are exact integer polynomial operations, with the attached SymPy checker. This finite branch has not been exhausted; the palette-collision strata are not covered by the Bézout bound.

Replay: [specialization checker](verify-isolated-path-angles-805.py), [factor checker](verify-isolated-path-factors-805.py), and [factor output](isolated-path-factors-805.out).

External context: [Dwij Mehta's December 6 Lean development](https://github.com/dwijm12/erdos-132) gives an asymptotic result for the number of rare distances, with [successful Palomar preflight](https://github.com/dwijm12/erdos-132/actions/runs/47610524744). Its theorem gives no explicit cutoff, so it does not settle the 17-point case. The finite argument above is independent.
