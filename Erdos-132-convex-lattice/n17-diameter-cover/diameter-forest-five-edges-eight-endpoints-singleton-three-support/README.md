# A singleton special support and exactly three supports in \(P_4+2K_2\)

**Theorem.** Let eight distinct planar points have diameter one and diameter graph \(P_4+2K_2\). The four edges of its diameter perfect matching are called dimers. For each of the six pairs of dimers, its support is the set of nonunit squares among the four cross pairs. Let the special pair consist of the two outer dimers of the \(P_4\). Suppose its support is a singleton and that there are exactly two other supports. Then there is only one endpoint geometry up to similarity. It has eight endpoint distances; the two ordinary supports each have three labels. In any extension still using at most eight distances and having no further diameter endpoints, at most two further points can be added. In particular this entire singleton-special, three-support case of the seventeen-point residual is impossible.

This includes and strengthens the separate [singleton plus small and four-label exclusion](../diameter-forest-five-edges-eight-endpoints-singleton-small-four/README.md). It does not exclude singleton-special cases with four or more supports, nonsingleton special supports, or the full five-edge branch.

## 1. An ordinary support prescribes one multiset and angle

By the [strict cross-square bound](../diameter-forest-five-edges-eight-endpoints-rank/README.md), the sum of the four cross squares of two distinct unit dimers is less than three. Order a cross array as \((a,b,c,d)=(|A-P|^2,|B-P|^2,|A-Q|^2,|B-Q|^2)\). Its twice-Gram determinant times \(-1/2\) is \(F\), and the shorter projective angle has cosine \(|a+d-b-c|/2\).

For a fixed multiset of four cross squares, every physical ordering belongs to the same orbit under the eight permutations preserving or exchanging the opposite pairs \(\{a,d\}\) and \(\{b,c\}\). To check this, the verifier lists the orbits of the five multiplicity profiles of four entries, and compares the determinant for representatives of distinct orbits by an exact polynomial identity. Each nontrivial difference is, up to sign, the cross sum minus three times two differences of distinct labels. Hence two different orbits cannot both be physical. In particular a multiset fixes a shorter angle.

For a fixed *support* the multiset itself is unique. Four different labels each occur once; one label occurs four times and the singleton determinant forces it to be \(1/2\). The four physical factors for two labels are the triple-repeat factors \(R_x=(1-x)^2-xy,R_y=(1-y)^2-xy\), the adjacent-double factor \(D=(x-y)^2-2(x+y)+2\), and the opposite-double factor \(x+y-1\). As in the small and four-label proof, \(D=R_x+R_y\), \(R_x-R_y=(x-y)(x+y-2)\), and on \(x+y=1\) none of the other factors vanishes at distinct open-unit labels. These identities force a single type and multiset.

For three labels there is one repeated label. The [three-label determinant factors](../diameter-forest-five-edges-eight-endpoints-three-three-support/README.md) are
\[
A_x=x^2+x(y-z)^2-x(y+z+2)+yz-y-z+2,\qquad O_x=(1-x)^2-yz
\]
for an adjacent or opposite repeat of \(x\), respectively. Different opposite repeats or mixed adjacent/opposite repeats are already excluded in that reference by exact factorization. Different adjacent repeats are also impossible, because
\[
A_x-A_y=-(x-y)\big[(1-x)(1-y)+2z-z^2\big].
\]
The bracket is strictly positive on the open unit box. Thus all ordinary supports of sizes one through four have one cross multiset and shorter angle. The companion verifier checks every small-support determinant identity and the displayed incompatibility identities over the rationals.

## 2. Four axis charts and canonical arithmetic

The special singleton forces the two turn gaps of the \(P_4\) to be \(\pi/5\), so the two outer axes are at \(0,2\pi/5\) and no other matching axis is on the intervening arc. Its sole label is \((3-\sqrt5)/2\ne1/2\), so no ordinary pair uses it as a singleton. The remaining five pairs therefore split between the two ordinary supports \(U,T\). Their angles differ since one fixed shorter angle cannot give a vertex three neighbors. The [960-chart rational axis calculation](../diameter-forest-five-edges-eight-endpoints-singleton-small-four/README.md) applies unchanged: it uses only the existence of two named ordinary angles. With axes numbered \(0,1,2,3\), where \(0,3\) are the special ones, the four possibilities are encoded by
\[
(15p,15q,15\,\angle U/\pi,15\,\angle T/\pi)
=(7,14,1,7),\ (7,14,7,1),\ (9,12,3,6),\ (9,12,6,3).
\]
Here \(p,q\) are the other projective axes in units of \(\pi\). All arithmetic is in the explicit canonical quotient \(\mathbb Q[Z]/(Z^8+Z^7-Z^5-Z^4-Z^3+Z+1)\), \(Z=e^{i\pi/15}\), as in that calculation. Conjugation substitutes \(Z^{-1}\), polynomial inverses are checked against this modulus, and real signs are bounded rationally at the correct root \(C=Z+Z^{-1}\) of \(C^4+C^3-4C^2-4C+1\). No shared-symbol algebraic-number representation is used.

## 3. Linear midpoint equations replace palette enumeration

Normalize the \(P_4\) as \(0,1,1-Z^3,1-Z^3+Z^6\), so its two dimer centers are fixed. Let \(p\) be the center displacement in a pair of dimers with unit directions \(u,v\). Its four cross squares are \(\lVert p+b_j\rVert^2\), for the four signed half-vector sums \(b_j\) in cross-array order. Their mean is \(\lVert p\rVert^2+1/2\). After subtracting the mean, the four entries are
\[
\lVert b_j\rVert^2-\tfrac12+2\operatorname{Re}(p\overline{b_j}).
\]
They are affine in the real coordinates of the two unknown centers, written in the basis \(1,Z-Z^{-1}\).

Within each support group choose its first pair as the reference and compare every other pair with it. Their actual arrays are related by one of the eight orbit permutations in Section 1. The signed cosine numerator \(a+d-b-c\) is already fixed by the oriented axes. It distinguishes permutations that preserve the opposite pairs from those that exchange them (the ordinary angles are not \(\pi/2\)), leaving four permutations per comparison. There are three comparisons in total. Thus \(4^3=64\) systems suffice per axis chart. For each comparison use only the first two required centered-entry equalities to form a necessary affine system in four variables; using fewer equations here is safe. Filter its solutions afterward by the exact six pairs of arrays.

In each axis chart, 48 systems are inconsistent and 16 have rank four, with only two distinct positioned tuples. Check that all ordinary cross squares are strictly between zero and one and that the full multisets within each support group coincide. The two \(7,14\) charts leave no tuple. Each \(9,12\) chart leaves one, and their endpoint sets coincide on interchanging the support names. The exact candidate has three labels in each ordinary support and seven nonunit labels in all. The special \(P_4\) has precisely its three unit edges. Thus this is one actual endpoint geometry, not just an upper-counted interval box.

## 4. Exact isolated-point completion

Because the endpoint geometry already has eight distances, any further point must have its distances to all eight anchors among the seven known nonunit values. Use the three anchors \(0,1,1-Z^3\), which are noncollinear. Enumerate the \(7^3\) assignments of squared radii to them. Subtracting the first circle equation from the other two is a nonsingular linear system over the canonical quotient; retain its solution only when all anchor distances belong to the palette. This gives three isolated-point candidates. Two pairs among them are compatible under the palette, and the largest clique has size two. These conditions are exact and allow any position in the plane. The required nine isolated points of a seventeen-point extension therefore cannot exist.

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The receipt checks the determinant/orbit identities, 960 axis systems, 256 linear midpoint systems and the exact finite completion of the single surviving endpoint geometry.
