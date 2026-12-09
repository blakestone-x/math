# The perpendicular-bisector antipodal triple cannot have a displaced fourth diameter

**Theorem.** Suppose the diameter graph on eight planar points is exactly four disjoint edges. Scale the diameter to 2. Suppose three edges have common midpoint 0 and lie along the two perpendicular coordinate axes and one axis bisector. Assume the fourth edge has a different midpoint. Then the eight points determine more than eight distances. In particular this four-old-distance antipodal triple cannot occur in a 17-point residual with exactly four disjoint diameters. The exclusion is an eight-point theorem; no multiplicity bound or assertion about the other midpoint distributions is used.

The proof requires the exact finite arithmetic in `verify.py` (Python 3 and SymPy); `replay.txt` is its deterministic output.

## 1. Anchors and the old-incidence reduction

After a rotation and reflection take the six anchors
\[
E=\{\pm(1,0),\pm(u,u),\pm(u,-u)\},\qquad u=1/\sqrt2.
\]
The old squared nondiameter values are \(O=\{2-\sqrt2,2,2+\sqrt2\}\), and the squared diameter is 4. There are thus at most four new nondiameter values. The other diameter is \(PQ\). At least one endpoint, say \(P\), is strictly outside the unit circle: otherwise \(|P-Q|=2\) forces them to be antipodal unit vectors and gives a fourth edge centered at 0. The six squared distances from either endpoint to anchors are in \((0,4)\).

All possibilities in which an outside \(P\) sees an old radius reduce to the following two exact lists.

* For at least two old incidences, choose their two distinct anchors and the two old values. The two old values may be equal.
* For exactly one old incidence, the five remaining incidences use at most four new values. Some two distinct anchors have the same squared distance from \(P\), and its position lies on their perpendicular bisector through 0. Choose this unordered anchor pair, the old anchor and the old value.

For the first list, writing \(v=B-A\), \(N=v\cdot v\), and \(J(x,y)=(-y,x)\), the intersections for radii \(R,S\in O\) are
\[
P=A+\lambda v\pm \sqrt{R/N-\lambda^2}\,Jv,qquad
\lambda=(R-S+N)/(2N).
\]
For the second list put \(v=J(B-A)\), \(N=v\cdot v\), and \(h=v\cdot C\). The intersections for old anchor \(C\) and radius \(R\in O\) are
\[
P=\frac{h\pm\sqrt{h^2+N(R-1)}}N v .
\]
The checker tests 270 and 540 signed rows respectively, including zero discriminants in both signs. It evaluates signs of \(A+B\sqrt{D}\) for \(A,B,D\in\mathbb Q(\sqrt2)\) by comparing \(A^2\) with \(B^2D\) only when signs oppose, after the exact \(D\ge0\) guard. A second application of the same sign rule computes signs in \(\mathbb Q(\sqrt2)\). Among 106 and 236 real outsider occurrences, respectively, none has all six anchor radii in \((0,4)\).

## 2. Zero-old radial charts

For any nonzero \(P\), each opposite anchor pair contributes an unordered pair of squared distances with sum \(2(1+|P|^2)\). Two different such unordered pairs are disjoint as sets of values: one common value would give the other common value by subtraction from the fixed sum. At most one pair is a singleton, since no nonzero point is perpendicular to two independent anchor directions. If all three pairs were different they would supply at least five new values. Therefore two opposite-pair profiles coincide. That is equality of the absolute projections of \(P\) onto two nonparallel anchor directions.

Reflecting in the two coordinate axes, the resulting rays are the positive rays on
\[
w=(0,1),\quad (1+u,u),\quad (1-u,-u).
\]
The other bisector of the \((u,u),(u,-u)\) pair is horizontal and gives an anchor distance greater than 2 when \(P\) is outside. Put \(P=\rho w\), \(\rho>0\). In the vertical chart the projection values \(w\cdot E_i\) have three distinct values; each nonvertical chart has four. Adjoin the respective new measured values \(1+|w|^2\rho^2-2\rho w\cdot E_i\) to the three old values. The known squared nondiameter palette has six entries in the vertical chart, seven in either other chart.

The mate \(Q\) cannot be 0: the six strict anchor bounds imply \(1+|P|^2<4\) by averaging two opposite squared radii, whereas \(|P|=2\) would be needed. A single globally unmeasured squared radius occurs at most twice among the six distances from nonzero \(Q\) to the anchors (intersect the centered unit circle with a circle about \(Q\)). Thus, even in the vertical chart, four or more radii of \(Q\) are known. The deterministic seven-triple cover in the source covers every four-subset of six; the nonvertical charts use just one fixed triple.

## 3. Exact mate test

For each relevant triple of noncollinear anchors \(A,B,C\), assign their radii from the known palette \((r_a,r_b,r_c)\). Subtracting the first circle equation from the latter two yields the unique candidate \(Q(\rho)\) as the solution of
\[
2(B-A)\cdot Q=r_a-r_b,\qquad
2(C-A)\cdot Q=r_a-r_c .
\]
Its coordinates are polynomials of degree at most two in \(\rho\) over \(\mathbb Q(\sqrt2)\). There remain two polynomial constraints
\[
|Q(\rho)-A|^2-r_a=0,\qquad |Q(\rho)-\rho w|^2-4=0.
\]
Of the 1512 vertical and 343+343 nonvertical profiles, none makes both equations identities. The checker computes their gcd, then factors its product with its quadratic conjugate over \(\mathbb Q\) to cover all possible real roots. It isolates these roots and rechecks each gcd at the positive \(\sqrt2\) embedding by interval rational sign comparison with the factor guaranteeing exact detection of zero. It filters \(\rho>0\), \(|P|>1\), strict radius bounds, distinctness of the known palette, and the missing-label budget for the other three anchor radii of \(Q\).

Exactly 30 distinct nonconstant gcds give 21 rational irreducible factors. There are 121 positive real profile occurrences passing the gcd check, and four surviving the outsider and first-palette checks. None passes the six-radius test for \(Q\). This exhausts the zero-old cases and proves the theorem.
