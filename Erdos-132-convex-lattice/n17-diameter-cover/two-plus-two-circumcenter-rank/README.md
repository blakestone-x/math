# Circumcenter rank reduction for all two-plus-two midpoint clusters

**Proposition.** Suppose eight planar points have exactly four disjoint diameter pairs, with two distinct diameter midpoints each shared by two pairs. Suppose the eight points determine at most eight distances. For every fixed set of four diameter directions, the center displacement belongs to an explicit list of at most 264 vectors (132 up to sign). More strongly, the admissible angle data are contained in a finite union of proper algebraic subsets of the three-angle parameter chamber, of real dimension at most two.

This holds for nonaligned clusters as well as for common-axis classes. It does not assert a finite global list of configurations or exclude the entire midpoint partition. The exact rational specialization establishing that the angular conditions are proper is checked by the short, standard-library `verify.py`.

## 1. Sixteen distinct centered differences

Scale the diameter to 2. After translating, write the first cluster as its four unit vectors \(A=\{\pm a_0,\pm a_1\}\), and the other cluster as \(m+B\), with \(m\ne0\) and \(B=\{\pm b_0,\pm b_1\}\) also on the centered unit circle. The two clusters have no common direction: if a direction \(u\) is repeated, the two intercluster difference vectors \(m+2u,m-2u\) have mean squared norm \(|m|^2+4>4\). In particular \(A\cap B\) is empty.

Now set \(D=\{b-a:a\in A,b\in B\}\). All 16 of these vectors are distinct. Indeed, a repeated difference \(b-a=b'-a'\) with distinct pairs would give equal nonzero directed chord vectors \(b-b'=a-a'\) on the same unit circle. The starting point \(x\) of a unit-circle chord of specified nonzero vector \(v\) must satisfy \(x\cdot v=-|v|^2/2\), so the only possible chord other than a given one is its antipodal reversal. Either coincidence of oriented chords or antipodal reversal would make \(A\) and \(B\) share a unit vector, a contradiction.

## 2. At least two mixed triples force the center

The sixteen cross lengths are the distances from \(-m\) to the points of \(D\). None equals the diameter, so they use at most seven distinct values. Their equal-radius classes therefore contain either a class of size at least four or two classes of size at least three: one triple and six classes of size at most two would contribute at most 15, and smaller classes would contribute less. Three distinct members of a radius class cannot be collinear because they lie on one circle of positive radius. The center \(-m\) is consequently the circumcenter of at least two distinct three-element subsets of \(D\).

Call a triple **pure** if all its difference vectors share the same \(a\) or all share the same \(b\); otherwise call it **mixed**. Pure triples are impossible as radius classes of a valid center. A row with fixed \(a\) is on the unit circle centered at \(-a\), so \(-m=-a\) would force \(m=a\). The two cross distances between first-cluster point \(-a\) and any antipodal pair of the other cluster then have mean squared length \(|2a|^2+1=5>4\). A column with fixed \(b\) has circumcenter \(b\), and \(-m=b\) yields the same contradiction using the point \(m-b\) and any antipodal pair in the first cluster. Thus both three-element subsets above are mixed.

There are \(\binom{16}{3}-8\binom43=528\) mixed triples. For fixed angles their circumcenters, omitting collinear triples, give an explicit list. Keep only circumcenters occurring at least twice, since both radius triples are mixed. Distinct surviving locations consume disjoint sets of at least two triples, so there are at most 264 of them; the displacement is the negative circumcenter. The antipodal involution on \(D\) negates each surviving location, and zero is forbidden, giving at most 132 up to sign (the sign change corresponds to a global half-turn).

## 3. Every coincidence is a proper angular condition

Fix \(a_0=(1,0)\) by rotation. Choose unit signs of the other three direction vectors to avoid \((-1,0)\), and use the rational unit-circle chart \(((1-t^2)/(1+t^2),2t/(1+t^2))\) with one parameter for each direction. A noncollinear triple has a rational circumcenter as a function of these three parameters. Specifically, for \(d_0,d_1,d_2\in D\), its center \(C\) is given by
\[
 2(d_i-d_0)\cdot C=|d_i|^2-|d_0|^2,\qquad i=1,2,
\]
whose determinant is nonzero precisely at the allowed triples.

It remains to ensure that no two mixed circumcenter functions are identically equal. Specialize the three tangent-half-angle parameters of \(a_1,b_0,b_1\) to \(1/7,2/5,3/4\), respectively. This need not be a physically realizable angle triple: it serves as a rational nonidentity test. All 560 triples are noncollinear, and direct rational arithmetic finds 536 center values, namely eight pure values each occupied by its four row/column triples and 528 singleton mixed values. The source checks these identities and multiplicities exactly. Hence for each distinct pair of mixed maps, equality of the two coordinates, after clearing their nonzero determinants, imposes at least one genuinely nonzero polynomial equation. The finite union of such proper polynomial loci has dimension at most two in three real parameters. Every physical realization lies on this union by Section 2. In particular no open three-dimensional angular chamber can support the midpoint partition under the eight-distance bound.

For subsequent exact work, a surviving candidate center can be inserted into the sixteen cross squared lengths and the internal squared side values \(2\pm2a_0\cdot a_1,2\pm2b_0\cdot b_1\). This tests the full seven-nondiameter palette, not just its necessary circumcenter coincidence. All strict cross bounds and the nonzero separation remain mandatory.
