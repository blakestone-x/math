# Marked neighboring vacancies at a bare diameter and the fully marked four-component branch (3279)

Normalize the second-largest original distance to one and let \(D>1>d\) be the original largest and third-largest. Write \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). A cut is an original unit pair of diameter isolates. An ordinary double is an original isolate on the unit-lens junction at the two actual ordinary supports of an original vacant jump.

**Local theorem.** In the original vacancy geometry of [2678 §§1,4][transfer], let a genuine bare diameter component flank two original vacant jumps, and take a reciprocal cross-vacancy pair of its actual ordinary doubles. Require that for each double the **crossed leg from the other bare endpoint to the other active support of that very double** is marked (unit). If \(1<D\le\sqrt2\) and \(\delta<2\sigma\sqrt{1-D^2/4}-\sigma^2\), then the pair has length strictly below \(d\). In particular the comparison holds in the usual band \(D\le2/\sqrt3,\delta\le2p/3\), with these two required legs marked. Here reciprocal means that their true supports on the bare component are opposite ends, as required for a \(d\)-contact by [2678 §4][transfer]. The result needs only one genuine double per jump for the proposed pair, and does not assume that the other ordinary double is present, that the other crossed legs are marked, or that either within-jump pair attains \(d\). The extended numerical condition is only a local comparison, not a global geometric implication.

**Finite corollary.** At \(n=25,26\) in the no-cut low-deficit setting with an original diameter forest of four edge-bearing components, exactly one multiedge component of retained order \(R\ge8\), no original selected seam, and no missing original active flags \(b=0\) (all genuine vacant crossed legs and path switches marked), there are two distinct rare distances. The corresponding weak original-minimum case follows because [3200 §1][population] supplies the forest/no-seam hypotheses in any putative failure. This does not treat \(b>0\), pairs missing one of the two specified local legs, or the entire four-component no-cut class.

## 1. True signs at a real marked vacancy

Consider one original vacancy containing the terminal diameters \(AB=XY=D\) in original cyclic order \(A,X,B,Y\), with \(AB\) the bare component. For an actual double on \(AX\), its relevant crossed leg \(BX=1\) is marked; the other leg \(AY\le1\), since it joins distinct original diameter components. The two ordinary bases \(AX=x,\ BY=y\) lie in \((0,1)\) by [2678 §1][transfer]. Ptolemy on the four true active ends gives
\[
 D^2\le xy+BX\cdot AY\le xy+1.
\]
Consequently \(p\le xy\le x\) and \(p\le xy\le y\). The projection cosine of the base ray \(AX\) relative to \(AB\), using \(BX=1\), is
\[
 r=\frac{p+x^2}{2Dx}\le D/2,
\]
because \((x-1)(x-p)\le0\). Also \(r>x/2\), since \(p>(D-1)x^2\). The original unit-lens junction at base \(AX\) lies on the inward side of the base, the side of \(B\); this is the actual ordinary-junction placement used in [2678 §1][transfer] and [3274 §3][three]. Its unit ray at \(A\) makes angle \(\arccos(x/2)\) with the base ray toward that side, which is strictly greater than the base-to-diameter angle \(\arccos r\). Thus it lies strictly on the other side of line \(AB\) from \(X\) with actual angle \(a=\arccos(x/2)-\arccos r\) from \(AB\), and \(0<a\le T=\arcsin(D/2)\). For an actual \(B\)-supported double on \(BY\), the same reasoning uses its own required opposite crossed leg \(AY=1\) and ordinary base \(y\), not \(BX=1\). In particular no trapezoid symmetry or presence of the other double is needed for these individual angle bounds.

For a true bare component flanked by two original vacancies, the corresponding base neighbors of \(A\) at the two jumps lie on opposite sides of line \(AB\): one occurs in each of the two strict polygon arcs from \(A\) to \(B\). The same applies at \(B\), and \(X,Y\) of a **single** vacancy lie on opposite sides of \(AB\) because its other actual diameter crosses \(AB\). This is the original rolling-side order, including the endpoint exchange at a wrap, as in [2678 §4][transfer]. Accordingly the two genuine reciprocal cross readings each use same-side positions at different actual bare supports. For an existing reciprocal pair reflect if necessary and set \(A=(0,0),B=(D,0)\). Its two actual points therefore have coordinates
\[
                       (\cos a,\sin a),\qquad (D-\cos b,\sin b)
                       \qquad(0<a,b\le T).
\]
No reflection identity between the actual sizes or between the vacancies is assumed. The opposite-support requirement already excludes any other cross pairing as a potential \(d\)-pair.

## 2. Exact squared-distance bound

Subtracting coordinates, the squared separation is
\[
 f(a,b)=D^2+2-2D(\cos a+\cos b)+2\cos(a+b).
\]
It is strictly convex in either variable separately on the closed square \([0,T]^2\), since
\(\partial_a^2f=2D\cos a-2\cos(a+b)>0\) and similarly in \(b\): here \(T\le\pi/4\), so cosine decreases throughout all relevant nonnegative angles and \(\cos a,\cos b>0\). Applying one-variable convexity in succession bounds \(f\) by the greatest value at the four corners.

At \((0,0)\) the value is \((2-D)^2\). At \((T,T)\) it is \((2\cos T-D)^2\le(2-D)^2\), since \(2\cos T\ge D\) follows from \(D\le\sqrt2\). The mixed corner \(1-2\sigma\cos T+\sigma^2\) is at least \((2-D)^2\), their difference being \(2\sigma(1-\cos T)\). Thus the mixed corner bounds the whole rectangle and is strictly below \(d^2\) under the stated numerical condition. For the particular low-deficit case the band gives \(\delta\le2\sigma(D+1)/3\). The exact strict comparison
\[
  \cos T\ge\sqrt{2/3}>29/36>(5D-1)/6
\]
uses \(D\le2/\sqrt3<7/6\) and \(841<864\) after squaring \(29/36<\sqrt{2/3}\). Hence \(2\sigma\cos T-\sigma^2>2\sigma(D+1)/3\ge\delta\). Both mixed corners too are strictly below \(d^2\), including equality in the deficit hypothesis. This proves the local theorem.

## 3. Original count for the finite corollary

Suppose failure. By [3277][large] the remaining \(h=4\) candidate has \(\rho=\mu(1)-n=1\); the sole multiedge component is the long one and all three companions are genuine bare edges. Denote original omitted leaves by \(u\), pins by \(i\), ordinary doubles by \(j\). The literal no-cut original ledger of [3202 (5)][count] with \(\beta=1\) and \(b=0\) gives \(j=2+u+i\). There are four original vacancies. All original crossed legs are truly marked, so [2678 §5][transfer] excludes all pin-to-supported pairs at \(d\); pin–pin pairs are at most \(i\) by the ordinary planar diameter bound in [3202 §1 item 3][count] applied to the original pin set (if it has no \(d\), the count is zero).

Let \(x,y,z,w\in\{0,1,2\}\) be the counts of actual ordinary doubles at the original vacancies read in cyclic order from the long component, with \(x,w\) the long/bare jumps and \(y,z\) the bare/bare jumps. Non-bare-pool local costs are \(P=(2,1,1)\) at one bare end and \(G=(1,0,1)\) at two bare ends by [2678 §4][transfer] and the original reduction [3277][large]. At fill two the only such local payment is the genuine within-vacancy pair; a bare-mate single at another direction remains in its real bare pool, not this local payment. The local bare mate/cross table of [3274 §2][three] still bounds every actual shared bare, but its \((2,2)\) entry becomes zero: both ordinary directions at each true bare endpoint are protected, so there is no same-bare single payment, and the local theorem above rules out the cross term. There can be no cross-vacancy double term without an actual common bare, by the original reciprocal opposite-support test. Count each actual shared bare once. In particular the supported \(d\)-pairs are bounded by
\[
 P(x)+G(y)+G(z)+P(w)+S'(x,y)+S'(y,z)+S'(z,w),\qquad
 S'=\begin{pmatrix}2&2&1\\2&2&1\\1&1&0\end{pmatrix}.
\]
The exact tiny integer table gives maximum \(12-j\) for every \(j=x+y+z+w\), in particular for actual \(2\le j\le8\); no positions or Euclidean boxes are searched. Thus the original within-\(F\) count satisfies \(B_F\le12-j+i=10-u\). In [3202 (4)–(5)][count], substitute this for the disjoint original internal-isolate charge only; all other terms stay unchanged. With \(h=4,\beta=1,\rho=1,a_\star=0,q=g=0\), the result is
\[
   \mu(d)-n\le B_F-10+u-L-\Delta\le0 .
\]
This contradicts failure and proves the finite corollary. \(\square\)

**Replay:** run verify.js with Node.js and compare stdout with replay.txt for the exact ordered integer budget.

[transfer]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[three]: https://github.com/blakestone-x/math/blob/34c039ab608964a2a18fda6d483e95be811ecd0a/Erdos-132-convex-lattice/low-deficit-no-cut-three-components-all-population-3274/theorem.md
[large]: https://github.com/blakestone-x/math/blob/beb0e860d4b6c6ed28cc04b53e9dc2b04b199d40/Erdos-132-convex-lattice/four-or-more-components-no-cut-low-deficit-surplus-two-3277/theorem.md
[count]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
