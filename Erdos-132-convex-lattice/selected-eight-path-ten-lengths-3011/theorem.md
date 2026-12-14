# A sharp local ten-length obstruction on a selected eight-path, with a rarity consequence through order 24 (3011)

Let \(S\) be a finite set of distinct planar sites with greatest distinct distances \(D>1\) and one. Its diameter graph joins pairs at distance \(D\). Call a component containing an edge nontrivial. To describe a retained path, suppress only those original true leaves strictly intermediate among the diameter mates of a pivot. The original extremes remain. A diameter-isolate has no diameter partner.

**Local theorem.** Suppose the original diameter graph is a forest with at least two nontrivial components. Let \(P_0,\ldots,P_7\) be eight consecutive vertices of a retained path. Suppose an actual diameter-isolate \(Y\) is unit from \(P_{i-1}\) and \(P_{i+1}\) for some \(1\le i\le6\), and its displacement is
\[
                          q=|YP_i|\ge1/13 .
\]
Then **the nine named sites alone realize at least ten distinct distances greater than \(1/5\)**. Ten is sharp for this local count, even when there is a genuine separate diameter edge. No condition on the number of pins, the number of unit pairs between isolates, the unit switches of the path, or the position of the span relative to \(D(D-1)\) in squared units is imposed. The displacement need not be the minimum.

**Rarity corollaries.** For any order \(n=|S|\), if the original set has at most eleven distinct distances under the local hypotheses, then \(q\) and \(D\) are both rare, meaning that each occurs on at most \(n\) original unordered pairs. Independently of any bound on the number of lengths, for \(n\le24\) there are two different rare distances. A failure would require at least twelve distinct distances. This does not claim every configuration has such a path or a selection with the stated displacement.

**Application at order 22.** In the original forest with two nontrivial components, exactly one a nonstar, the case in which that nonstar retains an eight-vertex path has two rare distances, without any further hypotheses. In a failure [2965] gives a selection in this nonstar with actual displacement \(q>1/13\), so the corollary applies. This application uses [2965]; the local theorem and the two rarity corollaries do not.

## 1. Original directions and scale

Use the original rolling diameter word [1964, §§1 and 3][1964] and the angular argument of [2870, §1][2870]. Here are the ingredients needed also when more than two components are present. The normal directions over a half-turn traverse the unoriented diameters once, with endpoint swap at the wrap. Indeed the two ends strictly extremize projection in their oriented direction by the opposite diameter disks, and the support vertices move in cyclic order. The simultaneous steps of the two hull endpoints start separate component blocks, and within a block successive spokes at a shared pivot fill its fan. Suppressions concatenate turns inside a fan, not across different retained pivots. Different fan interiors and the jumps between components are disjoint in the half-turn. At each intercomponent jump the two facing oriented diameter vectors sum to the two exchanged-head vectors, each of length at most one. Hence the jump costs at least \(2\psi\), where
\[
             \psi=\arccos(1/D),\qquad \tau=\arccos((D+1)/(2D)).
\]
There are at least two such jumps, of total cost at least \(4\psi\).

Every span between two actual mates at a pivot is below \(2-D\). A diameter in a different component crosses both spokes properly (disjoint diameters must cross by strict diagonal sum). The two mates are on one side of the exterior line, so their span and the exterior diameter are opposite sides of a strict quadrilateral. Its diagonals connect different components and have sum at most two. In particular the actual selected span \(x=|P_{i-1}P_{i+1}|\) is less than one. The two unit circles force
\[
 q=Q(D,x):=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},\qquad
 D^2=1+q^2+2q\sqrt{1-x^2/4}.
\]
The other intersection is more than one from \(P_i\), impossible for the isolate. Thus the selecting displacement is along the inward spoke bisector. The second identity with \(q\ge1/13\) and \(\sqrt3>1.732\) gives \(D>1.067\). The first function increases in \(D\) and \(x\ge0\) in the range used.

Write \(\theta_j\) for the full turn at \(P_j\), \(1\le j\le6\). These are in \((0,\pi/3)\) by the span bound. On every three-edge diameter path the remaining end chord is at most one, since a diameter there would create a cycle. Ptolemy gives, for the internal spoke angles \(A,B\),
\[
        4D^2\sin(A/2)\sin(B/2)\ge D(D-1)=4D^2\sin^2(\tau/2).
\]
This implies \(AB\ge\tau^2\), since \(z\mapsto\log\sin(e^z/2)\) is concave here: its derivative \(v\cot v\) decreases for \(v=e^z/2\) by \(\sin v\cos v<v\). Thus each pair of consecutive turns sums to at least \(2\tau\). Pairing \(1|2,3|4,5|6\) shows
\[
               0\le W:=\pi-4\psi-6\tau,\qquad
               \sum_{j=1}^6\theta_j\le6\tau+W.                 \tag{1}
\]
At \(D=1.078\), \(4\psi+6\tau>22/7\), so \(D<1.078\). In particular \(q<Q(1.078,1)<.09\).

There is a useful uniform improvement \(D>1.075\). In any of the three disjoint pairs, the two angles have sum at most \(2\tau+W\) and product at least \(\tau^2\). Solving the quadratic gives
\[
          \theta_i\le \tau+\tfrac12\bigl(W+\sqrt{W(4\tau+W)}\bigr).
\]
For the 80 consecutive closed diameter bins of width \(10^{-4}\) covering \([1.067,1.075]\), the companion uses the upper \(\tau\) at the right endpoint, and \(22/7\) less the lower \(4\psi+6\tau\) at the left endpoint for the upper \(W\). Bound \(x\le D\theta_i\) with the resulting upper values, then use monotonicity of \(Q\). The largest outward upper bound for \(q\) is \(7676898/10^8<1/13\), a contradiction. Consequently
\[
                  1.075<D<1.078,\quad 0\le W<.051 .             \tag{2}
\]

**An optional original-shape consequence.** If the actual minimum \(m\ge1/13\), the original components with edges must be precisely the bare eight-path and one exterior edge. At boundaries \(1|2,3|4,5|6\), take just the last actual atomic turn of the first fan and the first of the next. Each such pair belongs to an original three-edge path through that shared edge (using the immediately bordering actual spokes) and still costs \(2\tau\) or more. A further atom in any home fan, elsewhere in the component, or in any exterior component would cost at least \(m/D>.051\) by its actual mate chord. A third intercomponent jump also costs more than this. This exhausts the half-turn slack. The rank proof below uses only the **full** turns and (1), not this optional shape argument, which would be unjustified from \(q\ge1/13\) alone.

## 2. Monotone offsets instead of a switch roster

Reflect and reverse as necessary so \(i=1,2,3\) and the lifted bearings increase from zero. Define
\[
 \phi_0=0,\qquad \phi_j=\sum_{h=1}^j\theta_h=j\tau+e_j
                   \quad(1\le j\le6).
\]
Consecutive diameter increments in complex notation are
\[
 P_{j+1}-P_j=(-1)^jD\exp(\mathrm i\phi_j),\quad
 Y-P_i=(-1)^i q\exp\bigl(\mathrm i(\phi_{i-1}+\phi_i)/2\bigr).
\]
The signs follow by alternating traversal of the common endpoints of lifted diameters. The selector uses the inward bisector of the two actual extreme spoke directions, also when there are omitted spokes in the full fan.

The essential constraint is that **each parity subsequence of \(e_j\) is nondecreasing**, because two consecutive turns sum to at least \(2\tau\). In particular
\[
                      0=e_0\le e_2\le e_4\le e_6\le W .
\]
Suppose \(a\le e_{j-1}\) and \(e_{j+1}\le b\) for \(1\le j\le5\). Necessarily \(p=b-a\ge0\). Enlarging the two positive factors in the turn product gives
\[
   (\tau+e_j-a)(\tau+b-e_j)\ge\tau^2,\qquad
   |2e_j-a-b|\le\sqrt{p(4\tau+p)}.                             \tag{3}
\]
This uses only one lower bound and one upper bound on the neighboring offsets. Starting each odd index with \(a=0,b=W\) and (2) puts it in \([-.10,.15]\), as certified with the actual bin bounds. Apply the parity comparisons and (3) to both parities repeatedly. No unit marks, true support counts, hidden-mate choices or vacancy roles remain in this necessary test.

## 3. An exact local rank cover

The companion `verify.py` uses the following closed-box cover, with no sampled or floating-point rejection.

1. Divide \([1.075,1.078]\) into 30 closed bins of width \(10^{-4}\). If the bin's upper \(W\) is negative, reject it. Otherwise use the offset intervals in §2. At each node use three rounds of monotonicity and (3); in the radical use the bin upper \(\tau\). Reject only empty contractions. Three rounds need not reach a fixed point.
2. The selected full angle is \(\tau+e_i-e_{i-1}\), so \(x=2D\sin(\theta_i/2)\). Intersect with \(0\le x\le1\), use monotonic \(Q(D,x)\), and require \(q\ge1/13\). An impossible angle, span or displacement rejects. Form the seven alternating vectors and the selector displacement from §2 with the remaining closed intervals.
3. Include the actual \(D,1,x\). Sum successive edge vectors to enclose every path displacement with index separation at least two. When one of its endpoints is \(P_i\), add or subtract the selector displacement as appropriate to cover the corresponding selector-to-path pair. These nondiameter paths cannot acquire a diameter by the forest assumption, and \(Y\) is a diameter-isolate. Intersect each of their squared lengths with \([0,1]\), rejecting an empty intersection. Repetition of a pair by different formulas cannot inflate the count: both enclosures contain its same true value.
4. Among the squared-length intervals, take in increasing order of upper end any interval whose lower end is **strictly greater** than the current right end, initially \(1/25\). Ten selected intervals are a witness to ten distinct actual lengths above \(1/5\). No label or inequality is borrowed from an unmeasured site.
5. If still unresolved, split the widest offset interval into two closed children meeting at the grid midpoint rounded down. Empty children are checked by the same rules. Width or depth exhaustion raises an error, not a rejection.

All unscaled angles are in radians. Integer coordinates use grid \(1/S_0\) with \(S_0=10^8\); squared-length comparisons use \(1/S_0^2\). The only angle calls are enclosures of \(\arccos\) on \([0,1]\) radians by directed bisection of cosine, and sine/cosine of grid endpoints between zero and two radians. On that domain the alternating Taylor polynomials of degrees 14 and 16 bound cosine from below and above, and those of degrees 15 and 17 likewise bound sine. The omitted tails decrease in magnitude. The code evaluates the polynomials as exact integer fractions before rounding down or up. Cosine decreases on this domain; the sine minimum is at one endpoint, and its upper bound is one unless endpoint cosine signs certify monotonicity. Square roots are enclosed by integer square roots rounded outwards. All divisions are directed, including negative numerators.

The run counts are:

| Selector index up to reversal | Boxes including root bins | Maximum depth | Rank witnesses | Unresolved |
|---|---:|---:|---:|---:|
| 1 | 13,488 | 18 | 5,929 | 0 |
| 2 | 20,198 | 19 | 8,476 | 0 |
| 3 | 23,962 | 25 | 9,332 | 0 |

Across 57,648 nodes, the printed exclusions, rank witnesses and binary splits account for every node, with \(30+2\,\#\mathrm{splits}\) boxes in each row. The ten-length lower bound follows.

## 4. Sharpness of the count on the named sites

Set \(D=5381/5000\), \(r=-\exp(\mathrm i\tau)\), \(Z=D/(1-r)\), and
\[
 P_j=Z(1-r^j)\quad(0\le j\le7),\qquad
 q=Q(D,\sqrt{D(D-1)}),\qquad
 Y=P_3-q\exp(5\mathrm i\tau/2).
\]
Include the two actual exterior sites
\[
       E_\pm=Z+(.0292\pm D/2)\,\mathrm i\exp(3\mathrm i\tau).
\]
The seven successive path edges and the exterior edge have length \(D\). Here the spoke turn is always \(\tau\), so path separation two gives \(\sqrt{D(D-1)}\) and separation three gives \(D(2\cos\tau-1)=1\). The inward bisector and the definition of \(q\) give \(YP_2=YP_4=1\). The exact witness routine gives
\[
             .07693635\le q\le.07693637,\qquad
             .34<|E_\pm-X|<.9991\quad(X=P_0,\ldots,P_7,Y).
\]
It checks all other nonnamed path and selector pairs apart from \(YP_3=q\) strictly between \(1/5\) and one. For the center it uses \(Z=(D/2)(1-\mathrm i\sqrt{(D-1)/(3D+1)})\). Thus this is an actual eleven-site forest with the required second rank, not just a formal assignment of turns.

All path distances depend only on index separation, giving at most seven labels. Writing \(R=|Z|\), the selector is \(Y=Z(1-(1-q/R)r^3)\). Its distances to path sites depend only on absolute index separation from 3, since their squares are \(q^2+(1-q/R)|P_j-P_3|^2\). Separation zero is below \(1/5\); separation one repeats the unit label. Only separations two through four can add further labels. The nine named sites therefore have at most ten labels above \(1/5\), attaining the bound. This is not a claim of sharpness for the enlarged set's total distance count, the cutoff \(1/5\) or the rarity corollary.

## 5. From local lengths to original rarity

The forest's diameter is rare. With at most eleven original distances in any order, the ten local lengths above \(1/5\) leave \(q<.09\) as the only length at most \(1/5\). Then \(q\) is the minimum and its next larger rank is above \(1/5>2q\), so it cannot be rich by [1319]. This proves the first corollary.

Now drop the palette bound and suppose the set has no two distinct rare distances. Every nondiameter distance is rich (more than \(n\) pairs). In addition to the ten lengths above \(1/5\), we have \(q<.09\). If the true minimum is smaller than \(q\), these already give two distinct lengths below \(1/5\). Otherwise \(q\) is a rich minimum and its next larger rank is at most \(\sqrt{2+\sqrt3}\,q<2q<1/5\) by [1319]. Thus there are at least twelve distinct original lengths in either case. The path and exterior component give at least eight diameter pairs, so
\[
                    \binom n2\ge8+11(n+1).
\]
This fails throughout \(11\le n\le24\); at least eleven sites are required by the hypotheses. This proves the second corollary without applying the original pair quotas to a smaller set.

## Reproduction

Run `sha256sum -c 3011.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The exact scale guards, all three covers, and the separate sharpness witness use only the Python standard library. The public antecedents below are pinned in `antecedents.tsv`.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2965]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
