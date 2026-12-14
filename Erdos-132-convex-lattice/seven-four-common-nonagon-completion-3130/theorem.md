# Two nonagon cores and their exact eleven-distance completions (3130)

**Abstract.** An induced seven-vertex diameter path with four equal selected displacements admits two small-palette shapes above a fixed displacement threshold. Both are realized. In each, all seven outer sites lie on a regular nonagon, and only the two missing outer vertices can be added without enlarging the palette. In particular, eleven lengths really occur on the marked sites alone; the obstruction in a rare-distance problem involves more than counting this local palette.

Let a finite planar set have greatest two distinct distances \(D>1\) and one. Suppose \(P_0,\ldots,P_6\) form an induced diameter path: successive lengths are \(D\), all nonconsecutive lengths at most one. A selection at \(1\le j\le5\) means an actual diameter-isolate \(Y_j\) at unit distance from \(P_{j-1}\) and \(P_{j+1}\). Suppose four distinct internal pivots have selections of one common displacement \(P_jY_j=q\ge1/13\).

**Theorem A (local classification).** If the eleven marked sites realize at most eleven distances, the marked pivots are consecutive. After reversal they are \(2,3,4,5\). Up to similarity and reflection, the sites are
\[
 t=\pi/9,\quad z=\cos t,\quad A=2+2z,\qquad
 P_j=(-1)^j e^{ijt}\ (0\le j\le6),\qquad Y_j=\lambda P_j\ (2\le j\le5),
\]
where precisely two values of \(\lambda\) are possible:
\[
      \mathrm{I}:\quad \lambda=\sqrt{z^2+2}-z,\qquad
      \mathrm{II}:\quad \lambda=\frac{1+\sqrt{4A-3}}{2(A-1)}.
\]
These coordinates use outer radius one, not second distance one. Both realize the required marked configuration with exactly eleven lengths. In particular, a mere count of eleven lengths on the marked sites does not suffice to exclude a consecutive run.

**Theorem B (completion and gap).** If the **whole** set realizes at most eleven distances, the only further sites possible are \(P_7,P_8\) on the same nonagon. Either, both, or neither can be added. The sharp order bound is 13, or 12 when the diameter graph must be a forest. Moreover the ratio of the second-smallest length to the smallest exceeds two, so by [1319][1319] the smallest length is rare, as is the diameter. This gap argument requires the eleven core ranks to exhaust the allowed palette. It does not depend on any enumeration of completions.

The results require no ambient forest, order, or minimum hypothesis except where explicitly stated. The local displacement guard is part of this classification. Compare [2822][2822] on a six-vertex run with four consecutive selections and ten distances. A regular nonagon traversed at step four is distinct from the six-site heptagonal model there.

## 1. Two circular pieces at one free turn

Mark four pivots, ignoring any fifth selector, and let \(M\) be the unmarked pivot index. By reversal it suffices to take \(M=1,2,3\), corresponding to marked sets \(2345,1345,1245\). These include the reflections of \(1234,1235\). All four selectors are distinct: apply the positive-disk-arc argument in [2265, §§1–2][2265] to the seven path vertices and an individual selecting site, *before* any minimum hypothesis. The restricted diameter graph is the bare path plus this isolate, and an isolate has at most two active unit supports. The distinct marked pivots require distinct pairs of supports.

By the path argument in [3055, §2][3055] the vectors \(E_j=(-1)^j(P_{j+1}-P_j)\) rotate strictly in one sense with full turn below \(\pi\), each turn in \((0,\pi/3)\). Reflect so the turns are positive. For a marked turn of span \(x=P_{j-1}P_{j+1}\le1\), the far unit-circle intersection is farther than one from \(P_j\). The near intersection gives
\[
                 q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
This increases strictly with \(x\) by rationalization, so the four marked turns have a common angle \(t\), with \(x=2D\sin(t/2)\). Write \(y\) for the remaining turn. In particular
\[
                  0<t<\pi/4,\quad 0<y<\pi/3,\quad 4t+y<\pi .
\]
The four cross distances between the endpoints of \(P_0P_1\) and \(P_4P_5\) are at most one. Their mean square is \(D^2/2\) plus the square of the distance between the two midpoints, giving \(D^2\le2\).

Put \(R=D/\sqrt{2(1+\cos t)}\). All the following coordinates are in units of \(R\). With the unmarked pivot at \(1\) in the complex plane and after a rigid motion, write \(Z_j=(-1)^j e^{ijt}\). For \(i=1,\ldots,M\) and \(j=1,\ldots,6-M\) we have
\[
 P_{M-i}=Z_{-i},\qquad P_M=1,\qquad
 P_{M+j}=1+e^{i(y-t)}(Z_j-1).                                       \tag{1}
\]
Here \(i\) in an exponential denotes the imaginary unit. Indeed the unbent model \(Z_j\) has the required spoke lengths and alternating vectors turning by \(t\); rotating the right part about 1 by \(y-t\) changes just the unmarked turn. Successive displacements then determine the path.

Each marked pivot on its own piece has mate midpoint on the radius through the pivot, on the other side of the circle center. The near intersection therefore replaces its \(Z\) by \(\lambda Z\) in (1), with \(\lambda=1-q/R\). This holds even at the first marked pivot next to \(M\), since its shared mate \(P_M\) belongs to both pieces. We have \(0<\lambda<1\), as \(R>1/2\) and
\(q\le(\sqrt7-\sqrt3)/2<1/2\). This is the two-piece version of the concentric construction of [2816][2816].

## 2. Squared distances to be tested

Use squared units \(R^2\) and put
\[
 A_h=2-2(-1)^h\cos(ht),\qquad
 B_h=\lambda^2 A_h,\qquad C_h=(1-\lambda)^2+\lambda A_h,\qquad
 U=C_1.
\]
Here \(A_1=D^2/R^2,\ U=1/R^2\). The longer piece (right, up to a tie) supplies
\[
       A_1,\ldots,A_{6-M};\qquad B_1,\ldots,B_{4-M};
                     \qquad C_0,\ldots,C_{5-M}.
\]
They cover all distances within either piece: the \(A\)'s use path pairs, \(B\)'s use selector pairs, \(C\)'s use mixed pairs. Each displayed lag occurs, including mixed lag zero at a marked pivot.

For a cross pair at offsets \(-i,j\) let \(a,b\in\{0,1\}\) indicate path site (0) or selector (1) on the left and right. The end indices \(i=M\) and \(j=6-M\) admit only 0 on their respective sides. Write \(F_{h,0}=A_h,\ F_{h,1}=C_h\), and
\[
                    W_k=(-1)^k\cos(y+(k-1)t),\quad 0\le k\le6.
\]
Subtract the common pivot in (1) and expand the squared difference. This gives
\[
 F_{i,a}+F_{j,b}-
     2\left(\lambda^{a+b}W_{i+j}+W_0-\lambda^a W_i-\lambda^b W_j\right).
                                                                         \tag{2}
\]
In particular the path pair across the unmarked turn, \((i,j,a,b)=(1,1,0,0)\), has squared distance \(2A_1(1-\cos y)\), used directly. Every cross value is positive and at most \(U\), since each path pair across the pivot is nonconsecutive and every selector is a diameter-isolate.

## 3. Classification by interval components

Cover the three parameters as described in §4. Each displayed side or cross length is an actual pair of marked sites. A box contradicting \(A_1\le2U\), \(169(1-\lambda)^2\ge U\), or \(A_h\le U\) for \(h\ge2\) in the side list is rejected. For cross pairs the enclosure must admit a positive value at most \(U\): reject if its lower endpoint exceeds \(\sup U\) or its upper endpoint is nonpositive, and otherwise clip to \([0,\sup U]\).

A family of twelve pairwise disjoint interval enclosures forces at least twelve lengths. To find such a family, traverse intervals in increasing order of upper endpoint, accepting one precisely if its lower endpoint exceeds the previous accepted upper endpoint. The initial upper endpoint is \(-1/S\); the side intervals used here have nonnegative upper endpoints, so a first accepted interval intersecting zero is harmless (every true marked distance is positive). This test is applied before and after adding the cross pairs.

There is a second stopping rule only for \(M=1\). Join intersecting intervals, with closed endpoints, and compute the connected components by sweeping in increasing order of lower endpoint. If there are exactly eleven components, then under the palette premise all lengths in any one component are equal: different components cannot share a value, and all entries correspond to actual positive distances. We stop as exceptional only if these components also force
\[
 \begin{array}{rl}
   2A_1(1-\cos y)&=A_2,\\
   A_4&=A_5,\\
   A_3=C_1&\quad\text{or}\quad B_1=C_3 .
 \end{array}                                                           \tag{3}
\]
The first comparison uses the cross entry \((1,1,0,0)\). This test uses no assumption that overlap alone means equality.

The first equality gives \(y=t\), because \(A_2=2A_1(1-\cos t)\) and both angles lie in \((0,\pi)\). The second gives \(\cos4t+\cos5t=2\cos(9t/2)\cos(t/2)=0\), hence \(t=\pi/9\) in the allowed interval. Thus (1) is a single step-four nonagon up to a rigid motion, with the same contraction throughout. With \(A=A_1=2+2\cos(\pi/9)\), now \(A_3=3\). The last alternatives of (3) give respectively
\[
      \lambda^2+2z\lambda-2=0,\qquad
      (A-1)\lambda^2-\lambda-1=0.
\]
Their positive roots are I and II.

## 4. Exact cover and reproduction

Write \(T=\tan(t/2)\), \(V=\tan(y/2)\). The intervals in the checker have integer endpoints in units of \(1/S\), \(S=2^{22}\), with products rounded outwards using the four corner products. At a grid endpoint \(u/S\) of a half-angle tangent range, the corresponding unit complex number has exact numerator \(S^2-u^2+2iSu\) and denominator \(S^2+u^2\). Products and powers of these triples give exact cosines and sine signs at the needed endpoints before directed rounding.

The cover includes \(T\in[0,5/12]\), \(V\in[0,3/5]\), with the upper endpoints rounded up; \(\sqrt2-1<5/12,\ 1/\sqrt3<3/5\). All \(ht\) for \(1\le h\le5\) and \(y+(k-1)t\) for \(1\le k\le6\) stay in \([0,2\pi)\) even on these outer ranges, by \(\arctan x\le x\). The least cosine is therefore at an endpoint or at \(\pi\), included whenever the endpoint sine signs go from nonnegative to nonpositive. The largest is at an endpoint. For \(y-t\in(-\pi,\pi)\), the smallest cosine is at an endpoint and the largest is 1 if zero is included, otherwise at the endpoint nearer zero. The sign of the sine of the lower argument of \(4t+y\) rules out a box when even this lower endpoint exceeds \(\pi\).

The factor \(\lambda\) is covered on \([0,1]\). A live box splits at the floor midpoint in grid units of a longest coordinate, ties broken in order \(T,V,\lambda\), retaining both closed halves. Work, depth or precision exhaustion raises an error. The [classification checker](verify.py) visits 6,539, 8,443 and 14,579 nodes respectively for \(M=1,2,3\), to depth at most 26. Only the first tree has exceptional leaves (four of type I and six of type II). No box is unresolved. This proves necessity in Theorem A.

## 5. Actual configurations and the rank gap

For a regular nonagon the path coordinates have period nine and are distinct modulo nine, since the step has absolute residue four. The outer squared distances therefore are \(A_1,\ldots,A_4\) using minimum cyclic lag. Among the four inner sites only lags one through three occur, giving \(B_1,B_2,B_3\). Mixed lags zero through four all occur, giving \(C_0,\ldots,C_4\). Every listed value occurs even before adding either omitted outer vertex.

The [second checker](complete.py) verifies the following strict orders after merging just the defining equality, by directed rational intervals:
\[
\begin{array}{ll}
\mathrm I:& C_0<B_2<C_2<A_2<C_4<A_4<B_3<B_1<C_3<A_3=C_1<A_1,\\
\mathrm {II}:& C_0<B_2<C_2<A_2<C_4<A_4<B_3<B_1=C_3<A_3<C_1<A_1.
\end{array}
\]
In both cases \(0<\lambda<1,\ 169C_0>C_1,\ B_2>4C_0\). Thus there are exactly eleven lengths, diameters only between step-neighbors on the outer row, and the four contracted sites really are diameter-isolates unit from both adjacent mates after rescaling by \(1/\sqrt{C_1}\). Their common displacement then exceeds \(1/13\). The strict first gap proves the stated rarity when no additional length is allowed; no information from §6 is used here. Adding either or both missing outer points keeps all ranks because it adds no new lag type. This proves sufficiency in Theorem A and attainability in Theorem B.

## 6. Excluding every other additional site

In outer-radius units let \(p,r\) range over the eleven squared labels as proposed squared distances of a new site to \(P_0,P_1\), respectively. Put \(v=P_1-P_0\), let \(Jv\) be its positive quarter-turn, and write
\[
 x=\frac{p-r+A}{2A},\qquad h=\frac pA-x^2,\qquad
                 W=P_0+xv\ \pm\sqrt h\,Jv .
\]
Subtracting the two circle equations proves this list exhaustive. The checker treats both signs for all \(11^2\) ordered pairs for each scale. A strictly negative upper bound on \(h\) rejects both signs; otherwise it clips \(h\) to the nonnegative range, including a possible tangency. A further rejection requires one listed anchor among the eleven sites for which the squared-distance interval is disjoint from **every** label enclosure. In particular an existing point cannot count as a new site.

| Scale | Signed pairs | Negative \(h\) | Rejected by anchor | Remaining |
|---|---:|---:|---:|---:|
| I | 242 | 80 | 160 | 2 |
| II | 242 | 76 | 164 | 2 |

In both cases the remaining ordered triples \((p,r,\text{sign})\) are \((A_2,A_3,+)\) and \((A_1,A_2,-)\). These are exactly \(P_7,P_8\): their distances follow from cyclic lags and the determinant of \(v\) with their displacement from \(P_0\) has respectively positive and negative sign. The checker certifies both signs strictly, so the identification uses exact circle uniqueness for the chosen sign, not agreement of approximate coordinates. Hence the whole set has at most thirteen sites. Both extra outer sites close the diameter nine-cycle; either one alone extends the seven-path to an eight-path. This proves the sharp forest bound as well. \(\square\)

**Certification details.** In [complete.py](complete.py), \(z\) is isolated by evaluating \(8z^3-6z-1\) at \(.93969262078590838\) and \(.93969262078590839\). This polynomial vanishes at \(\cos(\pi/9)\) and is strictly increasing on \((1/2,1)\). Interval endpoints are integers in units of \(10^{-70}\); products and reciprocals round outward, positive square roots use integer floor and one extra upper unit, and no interval containing zero is inverted. The [signed witness table](completion.tsv) records the rejection anchor and how many labels lie strictly below its squared-distance interval, or the surviving outer point. The singleton representative for the one exact alias is justified algebraically by (3).

Run in this directory with Python's standard library:

```sh
(python3 -IB verify.py && python3 -IB complete.py) | cmp - replay.txt
python3 -IB complete.py --table | cmp - completion.tsv
```

See the [replay](replay.txt) and [pinned antecedents](antecedents.tsv).

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2816]: https://github.com/blakestone-x/math/blob/f886aef30b241aa9cd301d2273f948830b90a5dc/Erdos-132-convex-lattice/concentric-all-pair-seam-normal-form-2816/theorem.md
[2822]: https://github.com/blakestone-x/math/blob/3491fbf8d9a6505e05ea3e4365b859d70cfd056b/Erdos-132-convex-lattice/four-equal-seam-run-heptagon-2822/theorem.md
[3055]: https://github.com/blakestone-x/math/blob/e10426bede68a52dc9f0df8520f66baa08d2bd78/Erdos-132-convex-lattice/sharp-odd-path-diameter-ratio-3055/theorem.md
