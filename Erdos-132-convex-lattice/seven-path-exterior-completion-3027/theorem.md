# A tenth long distance from one exterior endpoint: a sharp seven-path extension (3027)

Let \(S\) be a finite set of distinct planar sites with two greatest distinct distances \(D>1\) and one. Join pairs at distance \(D\) in the diameter graph. A diameter-isolate has no such partner. Assume the graph is a forest with at least two components containing edges. To describe retained paths suppress only the original true leaves strictly intermediate in a fan of diameter mates; retain the two actual extremes.

Let \(P_0,\ldots,P_6\) be seven consecutive vertices of a retained path. Suppose two distinct diameter-isolates \(Y_i,Y_j\) at distinct indices \(i,j\in\{1,\ldots,5\}\) satisfy
\[
 |Y_rP_{r-1}|=|Y_rP_{r+1}|=1,\quad q_r=|Y_rP_r|\quad(r=i,j),
 \qquad Q=\max(q_i,q_j)\ge 1/13.
\]
Put \(A=\{P_0,\ldots,P_6,Y_i,Y_j\}\). Call a realized length **long** if it is strictly greater than \(2Q\). There is no equal-shift, minimum, switch, cut, or pin premise.

**Theorem.** For **every** original diameter edge \(EF\) in a different component, **at least one** of \(A\cup\{E\}\) and \(A\cup\{F\}\) realizes at least ten distinct long distances. Ten is sharp. Even allowing both exterior endpoints does not improve this universal lower bound. If only one internal selector is required, even nine long distances in the whole set need not follow.

**Rarity corollaries.** Call a distance rare if it occurs on at most \(n=|S|\) original unordered pairs. With at most eleven distinct original lengths, \(D\) and \(Q\) are both rare in any order. Without a bound on the number of distinct lengths, there are two distinct rare distances whenever \(n\le24\). These are statements under the geometric hypotheses above, not unrestricted order bounds.

The local nine-distance bound [3018] is sharp before an exterior point is used. The new step is to test whether the entire set of points compatible with those nine long lengths can contain a diameter pair. This avoids guessing which exterior contact must be new.

## 1. A general extension criterion

For any nonempty finite anchor set \(A\), write \(\Lambda(A)\) for its distinct long distances with a fixed cutoff \(R<D\), and suppose \(R\le1<D\) and its only possible length above one is \(D\). Define
\[
 K(A)=\{X\in\mathbb R^2:\ \forall P\in A,\quad
          |XP|\in [0,R]\ \cup\ (\Lambda(A)\cap(0,1])\}.
\]
A point \(X\) at distance at most one from **each** anchor fails to introduce a new long distance exactly when it is in \(K(A)\). If \(\operatorname{diam} K(A)<D\), then for any pair at distance \(D\) whose endpoints are each within distance one of each anchor, at least one endpoint introduces a new long distance. Equivalently, among any collection of such outside points, the points adding a new length meet every \(D\)-edge. For the empty set of compatible points the same conclusion is immediate. This argument requires no assertion about unit flags or the number of low labels.

In the present application \(R=2Q<1\) by the bounds below. Every endpoint of an exterior diameter is within one of all nine anchors: different diameter components cannot have a cross diameter, and both selectors are isolates. We prove the following alternative:
\[
 \boxed{\quad |\Lambda(A)|\ge10\quad\text{or}\quad
       \bigl(|\Lambda(A)|=9\ \text{and}\ \operatorname{diam}K(A)<D\bigr).\quad}       \tag{1}
\]
The criterion proves the theorem from (1). We prove (1) using the same rank enclosures as [3018], continuing past the first nine disjoint intervals.

## 2. Exact local inputs

Here are the inputs retained from [3018, §§1–3][3018]. They involve the seven actual path sites even when other original spokes are unmeasured. Write
\[
 \psi=\arccos(1/D),\quad \tau=\arccos((D+1)/(2D)),\quad
 W=\pi-4\psi.
\]
By the lifted half-period of [1964] and [2870, §1][2870], each intercomponent jump costs at least \(2\psi\) by the exchanged-head vector sum. The five full mate angles \(\theta_1,\ldots,\theta_5\) have disjoint interiors outside those jumps, so their sum is at most \(W\). Their spans \(x_k=2D\sin(\theta_k/2)\) are below \(2-D\) by crossing both spokes with the exterior diameter and comparing opposite sides with the two cross-component diagonals. In particular \(x_k<1\). The selected inward bisector shifts obey
\[
 q_r=\sqrt{D^2-x_r^2/4}-\sqrt{1-x_r^2/4}.
\]
The far unit-circle intersection is beyond one from its pivot. The shift increases with both parameters. The larger shift gives \(D>1.067\) via \(D^2=1+q_r^2+2q_r\sqrt{1-x_r^2/4}\).

For each simple three-edge path the end chord is at most one by the forest premise. Ptolemy and log-sine concavity as in [3018] give \(\theta_k\theta_{k+1}\ge\tau^2\). Thus contiguous blocks of \(0,1,2,3,4,5\) turns have lower sums \(0,0,2\tau,2\sqrt2\,\tau,4\tau,2\sqrt6\,\tau\), respectively. The last exceeds \(W\) at \(D=1.097\), so \(D<1.097\). The spans and pair products give \(.05<\theta_k<.91\) and \(W<2\); also \(2Q\le2q(1.097,1)<1\) writing \(q(D,x)\) for the displayed shift function.

Reflect if necessary and normalize \(P_0=(0,0),P_1=(D,0)\). Put \(\phi_0=0\), \(\phi_k=\sum_{h=1}^k\theta_h\). In complex coordinates,
\[
 P_{k+1}-P_k=(-1)^k D e^{\mathrm i\phi_k},\qquad
 Y_r-P_r=(-1)^r q_r e^{\mathrm i(\phi_{r-1}+\phi_r)/2}.            \tag{2}
\]
These are the original extreme-spoke directions. No lower bound on the unmeasured minimum is used.

For the local lengths the exact verifier retains [3018]'s arithmetic and formulas, including:

* Closed six-variable boxes in \(D,\theta_1,\ldots,\theta_5\), three contraction rounds by the block-sum and neighboring-product bounds, and separate displacement enclosures for both selectors. An inconsistent turn, span or shift rejects.
* Path lengths from (2), with the tighter two-, three- and four-step expressions and two-step mixed expression in [3018, §2][3018]. The three-step deficit \(8D^2\sin(a/2)\sin(b/2)\cos((a+b)/2)\) increases in both angles here, and uses unclipped upper spans at the joint upper endpoint. All other sums are rotated to the central edge frame. Every nondiameter path chord is at most one by acyclicity, and all selector contacts are at most one by isolation.
* Integer grid \(10^{-8}\) for lengths and radians and \(10^{-16}\) for squared lengths, outward division including signs, exact integer square roots rounded outwards. The directed Taylor bounds of degrees 14/16 for cosine and 15/17 for sine are valid on \([0,2]\) by alternating tails. Cosine decreases there and sine's maximum is bounded by one unless endpoint signs of cosine prove monotonicity. Angle endpoints are bracketed by cosine bisection as in [3018]. The companion includes all scale checks.

All six selector pairs up to reflection are tested. The exact unified diff against the pinned public [3018 verifier][3018v] is supplied, as well as the new full standalone verifier.

## 3. Completing the rank test with exterior points

For a current parameter box let \(D_-\) be its lower diameter endpoint and \(Q^+\) the larger of the two displacement upper bounds. Start at right endpoint \(4(Q^+)^2\). Pass through the squared-length enclosures in increasing order of upper endpoint. Take the next interval only if its lower end strictly exceeds the current right end, then replace the right end by the new upper end. Ten witnessed intervals prove the first alternative of (1). Testing some intervals first can already suffice; otherwise all local lengths from §2 are included before the exterior test.

Suppose a node supplies exactly nine such intervals \(I_1,\ldots,I_9\). They do **not** by themselves certify that there are only nine long lengths. If more than nine occur, the first alternative already holds. Therefore it suffices here to consider a true realization having exactly nine long lengths. For that realization each \(I_k\) contains one of the nine, in squared units, and all nine occur this way. The final interval is for \(D^2\), the only one beyond one. Therefore for every \(X\in K(A)\) and \(P\in A\),
\[
               |XP|^2\in [0,4(Q^+)^2]\ \cup\ \bigcup_{k=1}^8 I_k .             \tag{3}
\]
In particular no positive lower bound or discrete rank restriction is placed on **any** short exterior distance. The bands are not assumed to be exact, or to come from one common interior parameter of the box.

The following closed rectangular cover implements (3).

1. Compute outward coordinate rectangles for the nine sites by (2), now in one common frame. At loop index \(k\), the selector (if present) is computed **before** adding \(\theta_k\) to the running angle, so its bearing is \(\phi_{k-1}+\theta_k/2\). Then the edge bearing is \(\phi_k\). Upper bounds are clipped only to the proven full-angle budget \(W\) rounded up.
2. All possible \(X\) belong to \([D_--1,1]\times[-1,1]\), from the disks at \(P_0,P_1\). Split both axes at their grid midpoints rounded down, keeping all four closed children. For a child \(C\) and an anchor enclosure \(B_P\), enclose the squared norm of \(C-B_P\) by summing the squared minimum and maximum absolute values in each coordinate. Discard \(C\) only if **some** anchor's squared interval is disjoint from **every** closed band in (3); touching endpoints count as intersection.
3. On the surviving cells examine all ordered pairs \(C,C'\), **including \(C=C'\)**. If every upper squared norm for \(C-C'\) is strictly below \(D_-^2\), their union has diameter strictly less than \(D\). The same test succeeds for no survivors. This proves the second alternative for every possible nine-length realization in the parameter box.

The auxiliary cover is attempted only at parameter depth at least 42 with nine packed intervals. Eight rounds without a proof, or more than 256 surviving cells, return *inconclusive* and lead to further parameter subdivision. They never exclude a placement. The main bisection as in [3018] splits the greatest weighted width (140 for \(D\), 29 for \(\theta_i\), 20 otherwise), retaining both closed children. Main depth or width exhaustion is a hard error, not a rejecting leaf.

| Selected pivots | Parameter boxes | Maximum depth | Exterior-cover leaves | Unresolved |
|---|---:|---:|---:|---:|
| 2,4 | 424,209 | 63 | 2,028 | 0 |
| 2,3 | 301,489 | 42 | 220 | 0 |
| 1,5 | 364,741 | 35 | 0 | 0 |
| 1,4 | 320,129 | 42 | 2 | 0 |
| 1,3 | 250,117 | 34 | 0 | 0 |
| 1,2 | 333,939 | 37 | 0 | 0 |

The 1,994,624 parameter nodes include 2,250 leaves using the exterior criterion. Other terminal nodes either give ten disjoint intervals on the nine named anchors or are incompatible with the necessary original constraints. The replay lists each exclusion and split; each row has one root plus two children per split. This proves (1).

## 4. Why ten is sharp and one selector does not suffice

Use the exact [3018, §4][3018] regular-eleven construction, replayed here. Let
\[
 t=\pi/11,\quad z=2\cos t,\quad D=(z-1)^{-1},\quad r=-e^{\mathrm i t},
 \quad Z=D/(1-r),\qquad P_a=Z(1-r^a).
\]
Keep outer sites \(P_0,\ldots,P_6,P_8,P_9\). Let \(x=D\sqrt{2-z}\), \(q=q(D,x)\), \(\rho=1-q/|Z|\), and \(Y_a=Z(1-\rho r^a)\). The two selectors are \(Y_2,Y_4\). The separate diameter is \(P_8P_9\); no distance from its endpoints to \(P_0,\ldots,P_6\) is a diameter since no such cyclic index difference is one.

With the smaller cyclic difference \(k\), the five outer labels are \(A_1=D,A_2=x,A_3=1,A_4=zx,A_5=z-D\). Mixed distances have \(B_k^2=q^2+\rho A_k^2\), including \(B_0=q,B_1=1\), and \(Y_2Y_4\) has length \(C=\rho x\). The integer sign and root bounds from [3018] give \(q\in[.08913883,.08915097]\); the five \(A\)'s, four \(B_2,\ldots,B_5\) and \(C\) are distinct above \(2q\), with the greatest two \(D,1\). Among the original nine anchors \(B_5\) is absent; either \(Y_2P_8\) or \(Y_4P_9\) adds it, and even both exterior endpoints together give only these ten long labels. This proves sharpness, not uniqueness.

If instead the **only** selector added to the same outer sites is \(Y_3\), its cyclic separations from indices \(0,\ldots,6,8,9\) are exactly \(0,1,2,3,5\). It still has displacement \(q>1/13\) and the two required unit supports. The long lengths are now just the five \(A\)'s together with \(B_2,B_3,B_5\); \(C\) does not occur and \(B_4\) is absent. This gives eight in all. It shows the need for more than one selector in the stated long-distance bound, not a counterexample to rarity.

## 5. The original rarity consequences

The diameter is rare since the graph is a forest. At most eleven realized lengths force \(Q\) to be the unique one at most \(2Q\), because ten are strictly above \(2Q\). Thus \(Q\) is the minimum and its next rank is above \(2Q\), so \(Q\) cannot occur on more than \(n\) pairs by [1319].

Alternatively, with no palette premise suppose every nondiameter distance is rich. If an actual distance is smaller than \(Q\), there are already two labels at most \(2Q\). Otherwise \(Q\) is a rich minimum, and its next larger label is at most \(\sqrt{2+\sqrt3}\,Q<2Q\) by [1319]. In both cases there must be at least twelve original labels. The six home diameters and an exterior one give
\[
                        \binom n2\ge 7+11(n+1),
\]
impossible for \(11\le n\le24\). At least eleven original sites are required. All these counts use the original set, not a smaller witness population.

## Reproduction

Run `sha256sum -c 3027.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. Individual rows can be run as `python3 -IB verify.py 2 4` and similarly for other pairs, or `python3 -IB verify.py witness` for the example only. The full verifier uses only the Python standard library. All antecedents are public and fixed in `antecedents.tsv`.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[3018]: https://github.com/blakestone-x/math/blob/3184284940e0f89587b465041f552dfa1845c44d/Erdos-132-convex-lattice/selected-seven-path-nine-lengths-3018/theorem.md
[3018v]: https://github.com/blakestone-x/math/blob/3184284940e0f89587b465041f552dfa1845c44d/Erdos-132-convex-lattice/selected-seven-path-nine-lengths-3018/verify.py
