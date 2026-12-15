# Two selected pivots on a seven-path: one missing switch or one split fan (3137)

**Abstract.** A missing switch and a split diameter fan both interrupt the same alternating sequence of turns. Three parameters suffice for the two shapes. An exact interval calculation uses the two ordinary junctions, each tested separately, and excludes eleven global ranks even without assuming the common selected displacement is the minimum.

## 1. Statements

Let \(S\) be a finite set of distinct planar sites, with greatest two distinct distances \(D>1\) and one. The diameter graph is a single tree apart from isolates. Call the vertices of the tree active. Suppress only the true leaves strictly intermediate in their original diameter fans, keeping both extreme mates of each pivot. Suppose the retained path is \(P_0,\ldots,P_6\) in path order. Suppression is only for notation: all pairs, contacts and distances are those of \(S\).

An internal pivot \(P_i\) is selected if an original diameter-isolate \(Y_i\) is unit from two distinct diameter mates of \(P_i\). They must be the extreme mates \(P_{i-1},P_{i+1}\). The four **switches** are the original active unit candidates across the internal diameter edges \(P_iP_{i+1}\), \(1\le i\le4\); a switch is marked when its pair is unit. The exact candidates in the presence of a suppressed leaf are specified below.

**Local rank theorem.** Assume consecutive distinct lengths of the **entire set**, in increasing order, have ratio at most two. Suppose:

* Both closing legs \(P_0P_6,P_1P_5\) are unit.
* Both ordinary junctions are actual diameter-isolates: one unit from \(P_0,P_5\), the other unit from \(P_6,P_1\).
* Two distinct internal pivots are selected with equal displacement \(P_iY_i=P_jY_j\).
* Either the path is bare and exactly three of the four switches are marked, or there is a single split fan and all four original switches are marked. For a split at \(P_2,P_3,P_4\), require exactly one suppressed leaf. For a split at \(P_1\) or \(P_5\), allow **any positive number** of suppressed leaves, all at that one pivot.

Then \(S\) realizes **at least twelve distinct distances**. This is a lower bound for the global palette, not necessarily for the subset of measured pairs. There is no pin count, lower bound on the order, prohibition of cuts, minimum-displacement hypothesis or exclusion of further selections in this local theorem.

**Two-selection corollary.** Instead assume exactly two selected pivots, with no conditions on equality of displacement, switches, suppressed leaves, cuts, ordinary junctions or distance ratios. If \(S\) has at most eleven distinct distances, it has two distinct distances each realized by at most \(n=|S|\) unordered pairs. In particular this holds at \(n=23,24\), indeed \(n\le24\), without a palette assumption. The corollary is not a result for three selected pivots or all diameter graphs.

## 2. Geometric coverage

Assume the local hypotheses and at most eleven distances. We use the geometric facts of [2265, §§1–3][2265] preceding its special minimum-gap deductions. The two rows of the retained polygon are the even and the odd indices in increasing order up to reflection. The vectors
\[
      V_j=(-1)^j(P_{j+1}-P_j)/D,\qquad 0\le j\le5,
\]
after reflection if necessary turn strictly counterclockwise. Write \(x_j\) for the angle from \(V_{j-1}\) to \(V_j\). The spans \(z_j=P_{j-1}P_{j+1}=2D\sin(x_j/2)\) are strictly less than one. In particular \(0<x_j<\pi/3\). The disks at the extreme mates force every intermediate mate strictly inside any unit disk covering them and centered at an isolate. The retained circles give positive arcs in the unit-disk intersection and there are no triple junctions. Thus our four specified isolates are distinct, with precisely the indicated active support pairs.

At a selected pivot the unit-circle intersection is on the pivot side of the mate chord, the far intersection being outside its unit disk. Hence
\[
        q=P_iY_i=\sqrt{D^2-z_i^2/4}-\sqrt{1-z_i^2/4}.
\]
This increases strictly with \(z_i\), so the two selected full turns are equal. Also \(q<2(D-1)/\sqrt3\), by integrating the derivative \(v/\sqrt{v^2-z_i^2/4}<2/\sqrt3\) from \(1\) to \(D\). The unit has rank at most ten. The ratio bound therefore gives \(q\ge1/512\), so \(D>1+\sqrt3/1024>1.0015\). The original angular scale in [2956, §1][2956], which does not require a minimum-gap hypothesis, gives \(D<1.194\). In squared diameter units put
\[
        U=D^{-2},\qquad K=1-U,\qquad
        1/400<K<3/10,\qquad
        \tan(x_j/2)<1/\sqrt{4D^2-1}<.5769.
\]
These loose rational bounds follow by squaring.

### A single interruption

For adjacent turns \(\alpha,\beta\) of a three-edge path, write \(a=\tan(\alpha/2)\), \(b=\tan(\beta/2)\). Its squared end distance divided by \(D^2\) is \(1-H(a,b)\), where
\[
       H(a,b)=\frac{8ab(1-ab)}{(1+a^2)(1+b^2)}
             =8\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2).
\]
Indeed expand the alternating sum of the three vectors. On positive angles below \(\pi/3\), \(H\) increases strictly in either variable; the derivative in \(\alpha\) has the sign of \(\cos(\alpha+\beta/2)\). A marked switch requires \(H=K\).

At an end fan with several suppressed leaves, keep for the calculation only the one \(X\) whose spoke is immediately next to the interior path spoke: \(P_1P_2\) at \(P_1\), or \(P_5P_4\) at \(P_5\). There is just one switch involving this fan; it uses \(X\). The other subturns can all be added into the angle from the terminal spoke to \(X\)'s spoke. Both resulting subangles are positive and smaller than the full angle. Their spans are real original pairs between \(X\) and the two retained mates. In particular, after reversal to \(M=1\) the compound angle has unrestricted half-angle tangent \(T\), with no left complement and no switch equation at the pair \(T,W\). Its span \(P_0X\) is only tested as an original nondiameter rank, **not** as a minimum step or an adjacent-leaf interval. The closing legs and all specified isolate supports use retained sites. No incidence is reassigned to a different site and no ratio condition is asserted on the reduced list of pairs.

Write the **raw turns** in order, using that compression if necessary. In the bare case these are the five full turns. For the one measured suppressed leaf \(X\) at \(P_M\), replace turn \(x_M\) by the two successive subturns at the ray \(P_M X\). In the ordered diameter cells used for the calculation this inserts the spoke \(P_M X\) between \(P_{M-1}P_M\) and \(P_M P_{M+1}\). On each side of an internal diameter edge take the immediately adjacent spoke on that side. The free ends supply its actual switch candidate, by [2265, §1][2265] and the local split description in [2226, §1][2226]. Thus the switch to the left of a split, when present, uses the first subturn; that to the right uses the second. There is **no** switch between the two subturns at the same pivot. This is the local cell argument only; no nonagon or hull hypotheses of 2226 are imported.

Consequently in either case every adjacent raw pair has \(H=K\) except the pair at positions \(M,M+1\), numbered from one:

* Bare: \(M\) indexes the unique unmarked switch \(P_{M-1}P_{M+2}\); there \(H>K\).
* Split: \(M\) is the split pivot; the exceptional pair has no switch constraint.

In both cases \(P_0P_4,P_2P_6<1\): neither is a possible active unit, being neither a closing leg nor a switch, and the path is induced. Reversal replaces \(M\) by \(5-M\) (bare) or \(6-M\) (split). Hence the two bare and three split rows in §4 suffice. The verifier tries all ten possible selected pairs in each row, using the **full** turns for selection.

Write \(T,W\) for the half-angle tangents at the exceptional raw pair. Since \(H\) is symmetric and strictly increasing, the raw half-angle tangents alternate going left from \(T\), between \(T\) and its unique complement solving \(H(T,a)=K\), and going right from \(W\), between \(W\) and its complement. No left complement is required for \(M=1\). In the split case the two raw entries combine to \((T+W)/(1-TW)\) in the full list. Thus \(K,T,W\) cover every configuration under consideration.

## 3. Measured entries

Use diameter units for coordinates and their squares for ranks. Translate and rotate to \(P_0=0,\ V_0=1\) in the complex plane. Then
\[
 V_j=e^{ix_j}V_{j-1},\quad P_{j+1}=P_j+(-1)^j V_j,\qquad
 X=P_M+(-1)^M e^{2i\arctan T}V_{M-1}\quad\text{when split}.
\]
The last formula uses the first subturn, including at a terminal fan. All original distances from \(X\) to the path except its diameter to \(P_M\) are checked against \(U\) in squared units and included in the rank test.

For stable interval bounds the checker evaluates the even lags directly. Each two-step chord spanning a turn \(x\) has length \(2\sin(x/2)\). For a four-step chord the two consecutive two-step vectors have angular difference \(x/2+y+z/2\), using its three intervening turns in order. The squared length follows by the dot product. For the six-step chord with three two-step vectors \(A,B,C\) use
\[
 |A+B+C|^2=|A+B|^2+|B+C|^2-|B|^2+2A\cdot C,
\]
where the angle in the cosine is \(x_1/2+x_2+x_3+x_4+x_5/2\). The middle four-step and the six-step squares must equal \(U\), and the two other four-step squares must be strictly below \(U\). The measured active entries also include the two lag-five squares, the unmarked bare or split-affected retained lag-three squares by \(1-H\), the two subturn spans when split, and \(1,U\) for diameters and units.

For an allowed selected pair, intersect their full half-angle tangent intervals. For the common value \(t\) set
\[
           p=1+t^2,\qquad
           h=\frac{Kp}{2(1+\sqrt{1-Kp})}.
\]
Indeed \(q/D=\cos(x_i/2)-\sqrt{U-\sin^2(x_i/2)}=K\sqrt p/(1+\sqrt{1-Kp})\), and \(|V_{i-1}+V_i|=2/\sqrt p\). Thus each selector is
\[
          Y_i=P_i+(-1)^i h(V_{i-1}+V_i).
\]
Include both selectors' distances to all measured active sites and to each other. In the code the selected turn index is \(i-1\), so even code indices subtract.

Finally for either ordinary pair \(A,B\), let \(L=|A-B|^2\). Its actual isolate is one of
\[
             (A+B)/2\ \pm\ i(A-B)\sqrt{U/L-1/4}.
\]
Both signs are tested, with all distances to the measured active sites and both selectors. A nonpositive interval lower bound for \(L\) merely skips this additional test. The two ordinary tests are separate: we do not count their mutual length or require simultaneous choices of signs. This only weakens the rejection. All included isolate distances and nondiameter active distances must have square at most \(U\).

## 4. Interval certificate

The [checker](verify.py) uses integer intervals with scale \(s=2^{32}\), and \(c=\lfloor .577s\rfloor\). Start with integer endpoints
\[
       [\lfloor s/400\rfloor,\lfloor .3s\rfloor+1]\times[0,c]^2
\]
for \(K,T,W\). All true full or partial half-angle tangents are below \(c/s<1/\sqrt3\). Clamp the combined split tangent to this range. The trigonometric enclosures use endpoint monotonicity: at tangent \(v\), the full-angle cosine and sine are \((1-v^2)/(1+v^2),2v/(1+v^2)\), the half-angle values \(1/\sqrt{1+v^2},v/\sqrt{1+v^2}\). Products use all endpoint combinations, squares include a possible zero, positive denominators use outward reciprocals, and integer square roots round down below and add one grid unit above. A negative lower radicand is clipped to zero for a required real square root. Impossible intervals or strictly negative upper radicands reject only the associated branch.

**Complement.** For \(K=k/s,T=p/s\), the needed complementary tangent \(v/s\) solves
\[
   A v^2-Bv+C=0,\quad
   C_0=k(s^2+p^2),\quad
   A=8sp^2+C_0,\quad B=8s^3p,\quad C=C_0s^2 .
\]
On \([0,c]\) the sign is that of \(K-H(p/s,v/s)\). If the sign at \(c\) is positive, the target is unreachable. Otherwise the smaller root is the one in range, bracketed with the floor square root of the discriminant and one more, then rounded outward. For an interval input use the lowest \(k\) and highest \(p\) for a lower bound (unreachable excludes the box), and the opposite endpoints for an upper bound (unreachable gives just \(c\)). This follows by monotonicity; at \(p=0\) the positive target is unreachable. The same rule handles \(W\).

**Global rank bound.** For each measured squared interval \([l,h]\), a nonpositive upper endpoint is impossible. For any earlier interval of upper endpoint \(e<l\), the current original distance rank is at least the earlier rank plus
\[
             \min\{v\ge1:4^v e\ge l\}.
\]
Indeed otherwise the squared ratio constraint would fail. The checker sorts the distinct intervals by upper endpoint, starts each rank at one and takes the maximum over the predecessor bounds. Each bound is valid by induction; merging identical intervals can only weaken the test. A lower bound of twelve contradicts the assumed eleven original distances. No assertion of realizability is made when the bound stays lower.

A box is rejected only if common tests fail or every available choice of selected pivots fails, including any required ordinary test. Otherwise bisect its longest side, first on ties, keeping both closed children at the floor midpoint. Work, precision or depth exhaustion raises an error. The [replay](replay.txt) records one terminal reason per rejected leaf. The counts include internal nodes.

| Type | \(M\) | Nodes | Maximum depth | Unresolved |
|---|---:|---:|---:|---:|
| Bare | 1 | 10,591 | 29 | 0 |
| Bare | 2 | 6,927 | 29 | 0 |
| End split | 1 | 80,677 | 45 | 0 |
| Interior split | 2 | 51,669 | 44 | 0 |
| Central split | 3 | 6,777 | 30 | 0 |

All five trees close, comprising 156,641 nodes. This proves the local rank theorem. \(\square\)

## 5. Transfer to exactly two selections

Suppose the corollary fails. There are at least six diameter pairs and the diameter is rare, so every lower length has at least \(n+1\) pairs. At \(n\le24\), twelve distinct distances would require \(6+11(n+1)>\binom n2\) pairs. Thus the asserted eleven-length bound holds in either formulation. The original ratios are at most two by [1319][1319].

Apply [3133, theorem and §1][3133] with the same original tree, true-leaf suppression and exactly two actual selections. Any cut, that is, a unit pair between diameter-isolates, is already excluded. So is a bare path with all four switches marked. The original ledger there gives equal displacements (both the minimum), and leaves precisely the following possible types. Here \(u\) counts all suppressed leaves and \(i\) counts original isolates without any unit partner. With \(e\) active units and \(J\) isolates with two active unit supports, the no-cut count reads \(e+J\ge8+u+i\), \(e\le6,\ J\le4\).

* \(u=0,i=1\): at most three switches remain marked, so \(e\le5\). Thus \(e=5,\ J=4\), requiring exactly three switches and both closing legs.
* \(u=1,i=1\): \(e=6,\ J=4\), requiring all four **original** switches and both closing legs.

In each row \(J=4\) supplies the two ordinary isolates in addition to the two actual selectors. The pin supplies none of these four roles. These are precisely instances of the local theorem. They cannot have at most eleven lengths, a contradiction. \(\square\)

**Reproduction.** Run `python3 -IB verify.py | cmp - replay.txt` with the standard library. See [pinned antecedents](antecedents.tsv). Only the two-selection transfer uses 3133; the local implication does not use any multiplicity argument.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2226]: https://github.com/blakestone-x/math/blob/334d5d2e1cfd19cb34b56112a709ab4b1e3c0b85/Erdos-132-convex-lattice/n19-h9-connected-high-occupancy-strict-2226/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3133]: https://github.com/blakestone-x/math/blob/04572e16fa87ed6539b3a3a9957cd8ea9fbd4857/Erdos-132-convex-lattice/connected-seven-two-selectors-cut-switches-3133/theorem.md
