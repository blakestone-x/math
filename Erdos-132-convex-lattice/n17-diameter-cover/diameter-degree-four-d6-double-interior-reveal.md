# The last six-chord double-contact case: two interior novel reveals

**Proposition.** In the degree-four six-chord case at seventeen points, a true crossing with both opposite extreme contacts cannot reveal its novel label at an interior anchor of each endpoint. In combination with the [all-old](diameter-degree-four-d6-all-old.md), [single-interior](diameter-degree-four-d6-one-interior-reveal.md), [single-near](diameter-degree-four-d6-one-near-reveal.md), [duplicate-near](diameter-degree-four-d6-duplicate-near-novel.md) and [mixed double-reveal](diameter-degree-four-d6-mixed-double-reveal.md) exclusions, this closes **all six-chord double contacts**. Zero or one extreme contact is still open. In particular, under the [degree-four diameter-trunk reduction](diameter-degree-four-structure.md#2-exact-odd-trunk-profiles-when-the-diameter-has-multiplicity-at-most-ten), a six-chord degree-four star at seventeen points cannot lie on a diameter \(C_5\).

Use the [degree-four six-chord framework](diameter-degree-four-d6-novel-profiles.md): the ordered arc gaps are \(x,y,z>0\), oriented \(x<z\), with \(\delta=x+y+z<\pi/3\). Set \(\ell_s=2\sin(s/2)\), \(S_s=\ell_s^2\); the novel angle label is \(n\). Both endpoints use it at an interior slot. All label lists in this note are in direct anchor order \(A_0,A_1,A_2,A_3\), including those for \(Q\).

## 1. Exactly 83 asymmetric profiles require interval work

The exact Fourier–Motzkin angular contraction ledger begins with 191 paired profiles for these two reveals. If their two near labels are equal, symmetry follows from their matching far units, and [the symmetric-support theorem](diameter-degree-four-d6-symmetric.md) excludes larger extensions. There are 45 such profiles. For the others use [the shared-label span comparison](diameter-degree-four-d6-one-near-reveal.md#1-shared-label-spans-impose-a-consistent-radius-ordering). The sign of every span difference is fixed by the common novel-to-unit interval. If \(P\) reveals at \(A_i\) and \(Q\) at \(A_j\), that sign is the sign of \(\delta-\alpha_i-\alpha_j\), where \(\alpha_1=x,\alpha_2=x+y\). It is strictly nonzero in a six-chord chamber: the possibilities reduce to \(y+z-x\), \(z-x\), or \(z-x-y\), and \(x<z\) and \(z\ne x+y\). A positive sign requires that \(P\) have smaller radius; conversely for a negative sign. The strict linear comparisons for all shared labels eliminate 63 further profiles:

| Chamber | Initial | Symmetric | Shared-span exclusions | Interval rows |
|---:|---:|---:|---:|---:|
| 0 | 47 | 10 | 15 | 22 |
| 1 | 8 | 2 | 5 | 1 |
| 2 | 63 | 15 | 16 | 32 |
| 3 | 21 | 6 | 10 | 5 |
| 4 | 52 | 12 | 17 | 23 |

## 2. Support and finite extension checks

The two near labels \(\alpha,\beta\) are old, and in diameter coordinates \(P=0,Q=1\), \(A_0=1-e^{-i\alpha}\), \(A_3=e^{i\beta}\). Use \(V=e^{-i\delta}-1\), \(D=|V|^2=2-2\cos\delta\), \(\Delta=A_3-A_0\). The chord and coordinate relations from [the double-contact certificate](diameter-degree-four-d6-double-contact-old.md#2-reconstruction-in-diameter-coordinates) give \(|\Delta|^2=D\), \(VO=A_0V-\Delta\), \(VA_i=A_0V+\Delta(e^{-is_i}-1)\) for offsets \(s_1=x,s_2=x+y\). Test all the known incidences, the two radial incidences against the palette and their required order, and a common recovered novel squared label \(S_n\) at the two missing slots. The interval of the latter is narrowed by its angular box and by the old neighboring tags. If the reveal is at the same anchor \(A_i\), then \(2\operatorname{Re}A_i=1\). If at distinct anchors \(A_i,A_j\), subtracting squared distances at each one and adding cancels the novel value and gives
\[
 2\operatorname{Re}(A_i+A_j)=2+|P-A_j|^2-|Q-A_i|^2.
\]
These are additional exact interval tests.

The span is strictly greater than \(\pi/5\) by the same double-contact chord bound, since both near angles are below \(\delta\). We use each closed normalized ratio polygon and the overinclusive scale interval \([3/5,22/21]\). This is the preceding outward-rounded fixed-point certificate with exact Taylor bounds. We also use the [eight-label finite completion test](diameter-degree-four-d6-one-interior-reveal.md#2-rigorous-enlargement-tests-on-regular-cells). For each physical realization of a cell a triple of distances to \(P,Q\) and a third noncollinear reference determines at most one candidate point. A rigorous upper count below ten among the 512 assignments excludes enlargement to seventeen, even if the cell contains an exact seven-point support.

## 3. Boundary refinements with two separated bands of large distances

The [earlier small-cluster argument](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates) showed how to use a genuine distance gap without treating collapsed support coordinates as admissible. We add a robust lemma for two large squared-distance bands.

**Two-band lemma.** There are not six planar points all of whose 15 squared distances are within \(1/200\) of \(1\) or within \(1/200\) of \(m\), for either \(m=267949/10^6\) or \(m=381966/10^6\). To verify it, take the doubled three-vector Gram determinant for each set of four points, with every one of the six squared inputs constrained to one of these two rational intervals. The 64 local binary patterns leave 28 and 21 determinant intervals containing zero, respectively. The verifier checks all 32,768 binary assignments on six points and finds none for which every four-point induced pattern is still possible. These are interval inclusions of exact determinant polynomials, not evaluations at the band centers.

If the remaining labels have lengths at most \(1/4\), they form tiny clusters: two such steps have length at most \(1/2\), strictly below either large band. The two-band lemma says there are at most five clusters, by picking one representative from each. Apply this in two named situations.

* \(P=(y+z,n,\delta,1)\), \(Q=(1,n,x+y,x)\) or \((1,n,y,x)\). When the replayed cell has small \(x\), the three squared labels \(y,z,x+y\) in the \(267949/10^6\) band and \(y+z,\delta,n,1\) in the band at one, the clusters have only their single tiny label \(x\) internally. Each is equilateral of size at most three. The total is at most fifteen.
* \(P=(x+y,y+z,n,1)\), \(Q=(1,n,x+y,y)\). When a cell has small \(x,z\), the four squared labels \(y,x+y,y+z,\delta\) in the \(381966/10^6\) band and \(n,1\) in the band at one, we also check both radial squares in \([7/20,21/50]\). The common transition from \(n\) to the unit takes spans \(z\) at \(P\) and \(x\) at \(Q\). On that common range the squared angleified derivative is
\[
 1-\frac{2A}{1+\cos\lambda}-\frac{A^2}{\sin^2\lambda},
 \quad A=(1-r^2)/2 .
\]
Here \(29/100\le A\le13/40\), and \(1/2\le\cos\lambda\le21/40\) even using the looser lower bound \(S_n\ge0.95\). Thus the derivative squared is strictly between \(2/5\) and \(3/5\), by exact rational substitution of inequalities. The mean-value theorem gives \(z/x<\sqrt{3/2}<\sqrt2\). Since \(\ell_z/\ell_x<z/x\), a tiny cluster with its two lengths \(\ell_x,\ell_z\) cannot have four points: the diameter divided by the minimum distance is less than \(\sqrt2\). The elementary four-point bound is the one used in the [earlier clustering argument](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates). Again the total is at most \(5\cdot3=15\).

## 4. Remaining boundary refinements

These also refer to [the exact small-distance and aligned two-scale lemmas](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates). A palette split with all its small labels at most \(1/4\) and large labels at least \(3/4\) has at most three primary clusters. Two available lengths in a primary cluster allow at most five points. An aligned three-length set \(a,b,c\) with \(a/b<1/100\) and \(0.95a<c-b<a\) allows at most four.

* If \(P=(x,z,n,1)\), \(Q=(1,\delta,n,y)\) or \(Q=(1,\delta,n,x+y)\), and the gates give \(x,z\) small but every other label including \(n\) large, there are just two small labels, giving at most fifteen points.
* If \(P=(z,y+z,n,1)\), \(Q=(1,\delta,n,x+y)\), the split under consideration has small \(x,y,x+y\) and all other lengths large. The additional gates are \(x,y\le1/1000,\ \sin z\ge1/2,\ r_P\le1/250\). For the last one, the checker may use a radius interval or the sector bound \(r_P(2\sin\delta-1)<1-S_z\) from the known near value \(P A_0=\ell_z\), as in [the mixed boundary proof](diameter-degree-four-d6-mixed-double-reveal.md#3-three-boundary-refinements). The first \(P\) mean slope is \(y/x\le r_P/\sin z\le1/125\). Thus for \(a=\ell_y,b=\ell_x,c=\ell_{x+y}\), one has \(a/b<1/100\) and \(c-b\ge y\cos((x+y)/2)>0.95a\) and \(c-b<a\). Aligned two-scale clustering gives at most twelve points.
* In the chamber \(y<x<z,\ z>x+y\), if \(P=(y+z,n,\delta,1)\), with \(Q=(1,n,y+z,x)\) or \(Q=(1,n,y+z,x+y)\), \(P\)'s mean angleified slope between \(A_0,A_2\) is \(x/(x+y)>1/2\). The derivative bound \(F'\le r_P/\sin(y+z)\) forces \(r_P>\sin(y+z)/2\). This is an exact interval rejection condition at the otherwise collapsed end of the profile.

All gates are checked on the entire interval cell before using the corresponding counting or derivative conclusion. No argument assumes that a collapsed endpoint of a closed ratio polygon is a physical support.

## 5. Replay and conclusion

The checker regenerates the profile table, both exact two-band determinant certificates, and all interval subdivisions. Any unclosed interval cell at the declared depth/work limit is a failure. The 83 asymmetric rows are fully discharged in 118,062 exact interval cells of maximum depth 36, respecting the previous 45 symmetric exclusions and 63 shared-span exclusions. No decimal root estimate or floating arithmetic is used.

**Replay.** Standard Python 3, no external packages:
`python diameter-degree-four-d6-double-interior-reveal.py | diff -u diameter-degree-four-d6-double-interior-reveal-replay.txt -`.
