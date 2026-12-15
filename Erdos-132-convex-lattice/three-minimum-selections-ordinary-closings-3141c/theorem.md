# Three selected minima and both ordinary junctions on a seven-path (3141 C)

**Abstract.** When the two closing legs are unit and both ordinary junctions are present, the common turn of three minimum selections leaves three angular parameters. One closing leg determines the scale, and the other checks it. An exact rank calculation uses no assumption about the number or placement of suppressed leaves, or about marked switches.

## 1. Statements

Let \(S\) be \(n\) distinct planar sites with largest two distinct distances \(D>1\) and one, and minimum distance \(m\). Its diameter graph, apart from isolates, is one tree. Suppress only the true leaves strictly intermediate in the original diameter fans, retaining both extreme mates. Suppose the retained path is \(P_0,\ldots,P_6\), in path order. Every count, distance and support is on the original set.

A selected pivot \(P_i\), \(1\le i\le5\), has a selecting diameter-isolate \(Y_i\) unit from two distinct diameter mates of \(P_i\). They must be its extreme mates \(P_{i-1},P_{i+1}\). Its displacement is \(P_iY_i\).

Throughout, assume:

* Both actual closing legs \(P_0P_6,P_1P_5\) are unit.
* Both ordinary junctions are actual diameter-isolates, one unit from \(P_0,P_5\) and the other unit from \(P_6,P_1\).

**Local theorem.** If at least three distinct pivots have selecting isolates at displacement \(m\), and each consecutive distance ratio in increasing order in \(S\) is at most two, then \(S\) realizes at least twelve distinct distances.

**Rarity corollary.** Suppose instead exactly three internal pivots are selected, without conditions on displacement or ratios. If the set has at most eleven distinct distances, two distinct distances each occur on at most \(n\) unordered pairs. At \(n\le24\) no palette assumption is needed.

There is no switch-mark requirement. In particular, no three-edge chord of the retained path is assumed to realize a switch involving a suppressed original spoke. No unit contacts are assigned to a pin (an isolate with no unit partner). We use the specified retained sites and five actual isolates without treating their subset as an independent configuration with the original palette.

## 2. Coverage by three turn coordinates

Suppose there are at most eleven distances under the local hypotheses. We use the original geometric facts in [2265, §§1–3][2265] before the minimum-gap deductions and the angular bound of [2956, §1][2956]. We spell out the chart to distinguish the measured original sites from any auxiliary intersections. The local coordinate formulas also occur in [3137, §§2–4][3137]; we do not use its two-selection ledger or its restriction on switch patterns.

The retained polygon is ordered with even and odd path indices in their respective rows. The five full angles \(x_i\) of the alternating diameter vectors have a common sense, taken counterclockwise, and satisfy
\[
    0<z_i=P_{i-1}P_{i+1}=2D\sin(x_i/2)<1 .
\]
In particular, \(0<x_i<\pi/3\). A unit disk centered at a diameter-isolate covers all active sites and holds the intermediate mates of a fan strictly if it covers the extremes. The retained unit circles give positive arcs and no triple junctions. Hence any two supports of a selector at a pivot are the two extremes, and our three chosen selecting isolates and two ordinary isolates are all distinct, having five different support pairs. In addition \(P_0P_4,P_2P_6<1\). These retained lag-four pairs are neither diameter edges nor possible active units: the latter are confined to the two closing legs and original switch pairs between vertices at tree distance three.

For a selected pivot the near unit intersection gives
\[
     m=\sqrt{D^2-z_i^2/4}-\sqrt{1-z_i^2/4}.
\]
The far intersection would be outside the pivot's unit disk. The displayed difference increases strictly with the span, so the three full selected angles coincide. It is less than \(2(D-1)/\sqrt3\) by the derivative bound for \(\sqrt{v^2-z_i^2/4}\) on \(1\le v\le D\). The unit has rank at most ten, hence \(m\ge1/512\) by the ratio bound. With [2956, §1][2956] we have
\[
       1.0015<D<1.194,\quad U=D^{-2},\quad .7<U<1-1/400,\qquad
       v_i=\tan(x_i/2)<1/\sqrt{4D^2-1}<.5769.
\]

The ten triples reduce by \(i\mapsto6-i\) to \(123,124,125,134,135,234\). Their reversals in this order are \(345,245,145,235,135,234\). Use one variable \(t\) for the shared selected tangent, and \(a,b\) for the two other tangents in increasing **index** order, without assuming any numerical order or inequalities between them. This includes every possible coincidence of additional angles and every position of suppressed spokes.

## 3. Determining the scale and measuring the selectors

Use coordinates divided by \(D\), hence squared diameter \(1\) and squared unit \(U\). Set \(P_0=0,V_0=1\) in complex coordinates, then
\[
   V_j=e^{\mathrm{i}x_j}V_{j-1}\quad(1\le j\le5),\qquad
   P_{j+1}=P_j+(-1)^j V_j\quad(0\le j\le5).
\]
At tangent \(v\) the cosine and sine of the full angle are \((1-v^2)/(1+v^2),2v/(1+v^2)\), and those of its half are \(1/\sqrt{1+v^2},v/\sqrt{1+v^2}\).

Compute two-step squares as \(4v^2/(1+v^2)\). For a four-step chord, its two successive two-step vectors have angular difference equal to half the first turn plus the middle turn plus half the last; use their dot product. The six-step square with two-step vectors \(A,B,C\) is
\[
      |A+B|^2+|B+C|^2-|B|^2+2A\cdot C
\]
where the last cosine uses half the two end turns plus the three intervening turns. In particular it is **necessary** that
\[
                      U=|P_1-P_5|^2=|P_0-P_6|^2.
\]
Thus intersect the scale range in §2 with the middle four-step square and the six-step square. There is no free fourth scale variable. Require the other two four-step squares strictly below \(U\).

Measure \(1,U\), the five two-step squares, the two other four-step squares, the two lag-five squares and all four actual lag-three squares. The latter are
\[
             1-\frac{8xy(1-xy)}{(1+x^2)(1+y^2)}
\]
for adjacent full half-angle tangents \(x,y\), by expanding the alternating sum of three diameter vectors.

Set \(K=1-U,\ p=1+t^2,\ L=1+\sqrt{1-Kp}\). The normalized displacement is \(K\sqrt p/L\), by rationalizing the near-intersection formula. The bisector sum has magnitude \(2/\sqrt p\). Thus
\[
        d=(m/D)^2=\frac{K^2p}{L^2},\qquad
        Y_i=P_i+(-1)^i\frac{Kp}{2L}(V_{i-1}+V_i).
\]
Measure \(d\), all squared distances from the three selectors to the seven path sites, and the three mutual squares. Every measured square other than the diameter must belong to \([d,U]\).

For each ordinary support pair \(A,B\), let \(G=|A-B|^2\). The ordinary isolate is one of
\[
               \frac{A+B}{2}\ \pm\ \mathrm{i}(A-B)\sqrt{U/G-1/4}.
\]
Both signs are tested, retaining possible tangency. When the interval lower bound of \(G\) is not positive this additional test is skipped for that pair. Otherwise a sign must give distances to the ten previous sites all at most unit and compatible with the rank bound. We do not impose the minimum constraint on these added intervals or use the distance between the two ordinary sites. The two sign tests are separate necessities, not a claim that arbitrary surviving signs would give simultaneous realizations.

## 4. Rank test and exact cover

For each squared-distance interval \([l,h]\), a nonpositive upper endpoint is impossible. On the distinct intervals sorted by upper endpoint, start rank lower bounds at one. For a predecessor of upper endpoint \(e<l\), a rank lower bound for the current interval is the predecessor's bound plus the least integer \(w\ge1\) with \(4^w e\ge l\). This follows from the whole-set ratio bound by induction. Maximize over the predecessors; a rank at least twelve contradicts the assumed palette. Identical intervals can be stored once, as every occurrence satisfies the same bounds.

The [checker](verify.py) covers the closed cube \([0,\lfloor .577s\rfloor/s]^3\), \(s=2^{32}\), with integer endpoints. Products use all endpoint pairs; squares include a possible zero. Positive reciprocals and the trigonometric endpoint formulas round outward; the real square root clips negative lower endpoints to zero and adds one grid unit above the integer floor. Negative upper radicands exclude only their branch. Optional impossibility tests may reject earlier using fewer actual pairs. Any live box is split on its longest side at the floor midpoint, first on ties and retaining both closed children. Work, precision or depth exhaustion raises an error.

| Selected pivots | Nodes | Maximum depth | Unresolved |
|---|---:|---:|---:|
| 123 | 43,263 | 29 | 0 |
| 124 | 24,827 | 28 | 0 |
| 125 | 28,905 | 29 | 0 |
| 134 | 32,475 | 30 | 0 |
| 135 | 39,103 | 30 | 0 |
| 234 | 70,919 | 28 | 0 |

All 239,492 nodes close. The only row requiring a terminal ordinary-junction rejection is \(135\), with 443 such leaves. The theorem as stated retains both ordinary hypotheses for all rows. This proves the local theorem. \(\square\)

## 5. Rarity transfer

Suppose the conclusion fails. The diameter has at least six pairs and is rare; each lower length has at least \(n+1\) pairs. Twelve lengths at \(n\le24\) would need \(6+11(n+1)>\binom n2\) pairs. Thus there are at most eleven distances in either formulation, and the consecutive ratios are bounded by two by [1319][1319]. The theorem in [3128][3128] for the same original tree now gives displacement \(m\) for every selection: the alternative below \(D-1\) would require at least nineteen lengths or all five pivots selected, both excluded. Apply the local theorem for the contradiction. \(\square\)

**Reproduction.** Run `python3 -IB verify.py | cmp - replay.txt` with the standard library. The [transcript](replay.txt) records terminal reasons. See the [pinned antecedents](antecedents.tsv).

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3128]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-seven-selected-common-minimum-3128/theorem.md
[3137]: https://github.com/blakestone-x/math/blob/727253ca8a19b6ce4d0bff5948b39ba898f409ef/Erdos-132-convex-lattice/connected-seven-complementary-two-selectors-3137/theorem.md
