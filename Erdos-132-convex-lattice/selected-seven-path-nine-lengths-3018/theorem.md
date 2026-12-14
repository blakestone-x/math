# Two selectors on a retained seven-path force nine long distances (3018)

Normalize the two greatest distinct distances of a finite set \(S\) of distinct planar sites to \(D>1\) and one. A distance is **rare** if it occurs on at most \(n=|S|\) unordered pairs. A diameter-isolate has no partner at distance \(D\). Retain the two original extreme diameter mates of each pivot, suppressing only strictly intermediate original true leaf mates to describe the retained paths.

**Local theorem.** Suppose the diameter graph is a forest with at least two components containing edges. Let \(P_0,\ldots,P_6\) be seven consecutive sites of a retained path. At two distinct internal pivots \(i,j\in\{1,\ldots,5\}\), suppose distinct actual diameter-isolates \(Y_i,Y_j\) satisfy
\[
 |Y_rP_{r-1}|=|Y_rP_{r+1}|=1,\quad q_r=|Y_rP_r|\quad(r=i,j),
 \qquad Q=\max(q_i,q_j)\ge1/13 .
\]
Then **the nine named sites realize at least nine distinct lengths strictly above \(2Q\)**. This count is sharp for the named sites. The displacements need not be equal, need not be minima, and only their maximum has a lower threshold. All spans, including equality or either strict side of the threshold \(x^2=D(D-1)\), and all pivot separations are allowed.

**Rarity corollaries.** Under the local hypotheses, an original set with at most ten distinct lengths, in any order, has \(D\) and \(Q\) both rare. Without any bound on the number of lengths there are two distinct rare distances whenever \(n\le22\).

**Order-22 application.** Suppose the original diameter graph is a forest with exactly two components containing edges, one a star (an edge is allowed) and the other a nonstar retaining a seven-vertex path. If there is no unit pair between diameter-isolates and at least two diameter-isolates have no unit partner, then two distinct original distances are rare. No selected seam or scale is assumed in this application. The result is not an unrestricted order-22 theorem.

## 1. Original geometry and all angular bounds

Use the original diameter half-period of [1964, §§1 and 3][1964] and [2870, §1][2870]. Both endpoints of an oriented diameter strictly extremize projection in its direction by the opposite diameter disks. In a half-turn the cyclic supporting vertices traverse the diameters once up to orientation, swapping the endpoints at wrap. A simultaneous step starts a new component, and within a block the spokes of a pivot sweep out its fan. Retaining just the two extremes concatenates angles in a fan; full turns of different retained pivots have disjoint interiors. The jumps are disjoint from these turns. At every jump the sum of the two facing diameter vectors equals a sum of exchanged-head vectors of lengths at most one since these join different components. The gap thus costs at least \(2\psi\), with
\[
             \psi=\arccos(1/D),\qquad \tau=\arccos((D+1)/(2D)).
\]
There are at least two jumps, so at least \(4\psi\) is spent outside the five measured fan turns, even with more than two components.

Write \(\theta_k\) for the full mate angle at \(P_k\) and \(x_k=|P_{k-1}P_{k+1}|=2D\sin(\theta_k/2)\), \(1\le k\le5\). Each span is less than \(2-D\): a diameter from a different component crosses both original spokes, so its endpoints and the two mates form a strict quadrilateral with those two lengths as opposite sides. The two diagonals join different components and sum to at most two. In particular \(x_k<1\) and \(0<\theta_k<\pi/3\). For an actual selector the inward spoke bisector gives
\[
 q_r=\sqrt{D^2-x_r^2/4}-\sqrt{1-x_r^2/4},\qquad
 D^2=1+q_r^2+2q_r\sqrt{1-x_r^2/4}.                              \tag{1}
\]
The other unit-circle intersection lies beyond one from its pivot and cannot be a diameter-isolate. The first expression increases in \(D\) and \(x_r\). The second applied at the larger shift gives \(D>1.067\), using \(Q\ge1/13,\ \sqrt3>1.732\).

For adjacent full turns \(A,B\), the opposite chord of the three-edge path is at most one (a further diameter would close a cycle). Ptolemy gives
\[
 4D^2\sin(A/2)\sin(B/2)\ge D(D-1)=4D^2\sin^2(\tau/2).
\]
It follows that \(AB\ge\tau^2\): the increasing function \(\log\sin(e^z/2)\) is concave on this range, since its derivative \(v\cot v\), \(v=e^z/2\), decreases. Any consecutive block of \(s\) turns then costs at least \(c_s\), where
\[
       (c_0,c_1,c_2,c_3,c_4,c_5)
                =(0,0,2\tau,2\sqrt2\,\tau,4\tau,2\sqrt6\,\tau).
\]
For even size use disjoint pairs; for three multiply the two product bounds and apply AM–GM to the two outer turns and then to their sum and the middle turn. For five raise the four successive product bounds to exponents \(2/3,1/3,1/3,2/3\). The product of the odd and even geometric means is at least \(\tau^2\), so their arithmetic means have at least this product, giving the stated bound on the sum of three odd and two even terms.

Now
\[
          c_5\le \sum_{k=1}^5\theta_k\le \pi-4\psi=:W .
\]
At \(D=1.097\), \(4\psi+c_5>22/7\). Since \(2(1.067)\sin(.91/2)>2-1.067\), the span bound gives \(\theta_k<.91\), whence \(\theta_k>.05\) using the neighboring product. Thus
\[
            1.067<D<1.097,\qquad .05<\theta_k<.91,\qquad W<2.
\]
The companion checks these strict rational guards. Its coordinates use **full** retained angles regardless of any unmeasured intermediate leaves; no condition on an actual bordering switch or vacancy is used.

## 2. Length formulas

Up to reversal the selector index pairs are \(15,14,13,24,12,23\). Write \(\phi_0=0,\ \phi_a=\sum_{k=1}^a\theta_k\) and \(\gamma_r=(\phi_{r-1}+\phi_r)/2\). After rigid motion and reflection, alternating traversal of the lifted diameters and (1) give
\[
 P_{a+1}-P_a=(-1)^a D e^{\mathrm i\phi_a},\qquad
 Y_r-P_r=(-1)^r q_r e^{\mathrm i\gamma_r}.                      \tag{2}
\]
In particular the two-edge chord vector \(P_{k+1}-P_{k-1}\) is \(\mathrm i(-1)^k x_k e^{\mathrm i\gamma_k}\).

The following local formulas keep enclosures tight. The three-edge chord beginning at \(P_{k-1}\) has square
\[
 D^2-H(\theta_k,\theta_{k+1}),\quad
 H(A,B)=8D^2\sin(A/2)\sin(B/2)\cos((A+B)/2),
\]
by expanding the alternating sum. Here \(H\) increases in each of \(D,A,B\); its derivative in \(B\) has the sign of \(\cos(B+A/2)>0\). Bound \(H\) at the joint lower and upper endpoints, retaining the **unclipped** sine spans in these evaluations. For the four-edge chord with first pivot \(k\), combine two two-edge vectors:
\[
 |P_{k+3}-P_{k-1}|^2=x_k^2+x_{k+2}^2+
          2x_kx_{k+2}\cos((\theta_k+\theta_{k+2})/2+\theta_{k+1}).
\]
For \(r=i,j\) and \(\epsilon=\pm1\) with \(k=r+\epsilon\) in \(1,\ldots,5\), (2) gives
\[
 |P_{r+2\epsilon}-Y_r|^2
      =x_k^2+q_r^2-2q_rx_k\sin((\theta_r+\theta_k)/2).
\]
Indeed the two-edge vector in the chosen direction has dot product \(q_rx_k\sin((\theta_r+\theta_k)/2)\) with the selecting displacement, for either sign.

All remaining measured chords use (2) directly. For \(a<b\) rotate by \(-\phi_c\) with \(c=\lfloor(a+b-1)/2\rfloor\). In the sum from \(P_a\) to \(P_b\), edges left of \(c\) have negative relative bearing and those to its right positive, before the alternating signs. Replacing the left endpoint by \(Y_a\) subtracts its shift vector, whose relative bearing is \(-(\theta_a/2+\theta_{a+1}+\cdots+\theta_c)\) before its sign. Replacing the right endpoint by \(Y_b\) adds the analogous shift with bearing \(\theta_{c+1}+\cdots+\theta_{b-1}+\theta_b/2\). Every absolute bearing used in this rotation is bounded by \(W\). This applies also to adjacent selected pivots.

## 3. Exact closed cover

The companion `verify.py` starts with the six variables \(D,\theta_1,\ldots,\theta_5\) on the closed intervals from §1. For each selector pair it carries out the following cover.

* At a node use the lower endpoint of \(D\) to bound \(\tau\) below and \(W\) above, with \(\pi<22/7\). For any contiguous subblock, take the larger of its sum of current lower ends and the lower \(c_s\) for its size. Subtracting the lower costs on either side from the upper \(W\) bounds a turn or a neighboring pair from above. For two positive turns with sum at most \(M\) and product at least \(t^2\), where \(t\) is the lower \(\tau\), reject \(M<2t\); otherwise each is at most \((M+\sqrt{M^2-4t^2})/2\), at most \(M\) less its neighbor's lower bound and at least \(t^2\) divided by its neighbor's upper bound. Apply three rounds; convergence is not required. Reject inconsistent intervals or sums.
* Enclose the spans and the two displacements by (1) **separately**. A span lower bound exceeding \(2-D_{\min}\) or a displacement-maximum upper bound \(Q^+<1/13\) rejects. Even if just one selector realizes \(Q\), the other is not forced to equal it.
* Begin with \(D\) and one. Enclose all path separations two, three and four and the displayed two-step mixed lengths from §2. Check for a rank witness already. Otherwise add path separations five and six, the remaining selector-to-path separations at least three and the selector pair. Nondiameter path chords are at most one by the forest assumption; pairs involving a selector are at most one because it is a diameter-isolate. Intersect their squared intervals with \([0,1]\); an empty intersection rejects. The shifts themselves are not needed for the long-distance count.
* Sort squared-distance intervals by upper endpoint. Starting with right end \(4(Q^+)^2\), take an interval when its lower endpoint is **strictly greater** than the current right end, and advance to its upper endpoint. Nine successes exhibit nine distinct actual lengths above \(2Q\). This is only a sufficient test; failure to find nine is not a rejection.
* If needed, bisect the interval with greatest weighted width (140 for \(D\), 29 for \(\theta_i\), 20 for the rest). Both closed children include the grid midpoint rounded down. Either width or depth exhaustion raises an error, never a geometric rejection.

The scale is \(10^8\), or its square for squared lengths. Arithmetic uses Python integers and outward floor and ceiling divisions, including for signed quantities; square roots use integer square roots directed outwards. Angles are in radians. For arguments in \([0,2]\), the alternating Taylor polynomials of degrees 14 and 16 enclose cosine, and those of degrees 15 and 17 enclose sine, since the omitted tails decrease. They are evaluated as exact integer fractions before outward rounding. The arccosine endpoints used in §1 are bracketed on \([0,1]\) radians by directed cosine bisection. For an angle interval in \([0,2]\) cosine is decreasing, the sine minimum is at an endpoint, and its upper bound is one unless the endpoint cosine signs certify monotonicity. Negative relative bearings are handled by reversing the sine interval. The code independently checks the six reversal classes and accounts for each root plus two children per split.

| Selected pivots | Boxes | Max depth | Unresolved |
|---|---:|---:|---:|
| 1,5 | 118,265 | 33 | 0 |
| 1,4 | 119,535 | 32 | 0 |
| 1,3 | 89,251 | 32 | 0 |
| 2,4 | 148,795 | 63 | 0 |
| 1,2 | 115,839 | 32 | 0 |
| 2,3 | 108,499 | 36 | 0 |

Thus all 700,184 nodes are accounted for, proving the local bound independently of any original multiplicity or unit-mark budget.

## 4. A sharp regular-eleven witness

Put
\[
 t=\pi/11,\quad z=2\cos t,\quad D=(z-1)^{-1},\quad
 r=-e^{\mathrm i t},\quad Z=D/(1-r),\quad P_a=Z(1-r^a).
\]
Since \(r=e^{12\pi\mathrm i/11}\) is primitive of order eleven, this is a regular hendecagon in diameter-step order, indexed modulo eleven. Keep \(P_0,\ldots,P_6\) and \(P_8,P_9\) only. Put \(x=D\sqrt{2-z}\) and take \(q\) from (1) with this span. Add \(Y_a=Z(1-\rho r^a)\) for \(a=2,4\), with \(\rho=1-q/|Z|\) and \(|Z|=D/\sqrt{2+z}\). These are the inward bisector shifts. Their actual unit supports include the neighbors with index difference one.

Let \(k\) denote the smaller cyclic index separation. The five path-circle lengths are
\[
             A_1=D,\quad A_2=x,\quad A_3=1,\quad
             A_4=zx,\quad A_5=z-D.
\]
Indeed \(A_k=|Z||1-r^k|\); on each parity the sine or cosine sum has recurrence \(A_{k+4}=zA_{k+2}-A_k\) for the indices used, starting at \(A_0=0,A_2=x\) or \(A_1=D,A_3=D(z-1)=1\). The signs are positive here. Mixed lengths have \(B_k^2=q^2+\rho A_k^2\), with \(B_0=q\) and \(B_1=1\); the selector pair has length \(C=\rho x\).

The companion encloses \(1.91898<z<1.91899\). For clarity, the integer sign calculation uses the monic degree-five polynomial \(F_5\) defined by \(F_0=1,F_1=z-1,F_k=zF_{k-1}-F_{k-2}\). At \(z=2\cos u\), \(F_k(z)=\cos((2k+1)u/2)/\cos(u/2)\). The five roots correspond to \(u=(2h+1)\pi/11\), \(h=0,\ldots,4\); only the first is above \(\sqrt2\), since \(3\pi/11>\pi/4\). Opposite signs on the bracket therefore isolate precisely the required root. Directed substitution gives
\[
 .08913883\le q\le .08915097,\qquad
 .76566959\le B_5\le .76570173 .
\]
The five \(A_k\), four \(B_2,\ldots,B_5\), and \(C\) occupy disjoint bands strictly above \(2q\), with one and \(D\) the largest two in that order. No cross pair between indices \(0,\ldots,6\) and \(8,9\) has cyclic separation one. Hence the original graph really is the required path plus a separate edge, with both selectors diameter-isolates.

The nine named sites have all five \(A_k\), only \(B_2,B_3,B_4\) as additional long mixed labels, and \(C\): precisely nine above \(2q\). In the **whole** example \(Y_2P_8\) and \(Y_4P_9\) add \(B_5\), making ten. The local sharpness claim therefore does not assert a nine-length upper bound on the larger configuration.

## 5. Rarity and the original order-22 branch

The forest's diameter is rare. If the whole set has at most ten lengths, \(Q\) is the only realized length at most \(2Q\), by the local theorem. Its successor is strictly greater than \(2Q\). Thus \(Q\) cannot be rich (occur on more than \(n\) pairs), by the rich-distance gap [1319]. This gives the order-independent assertion.

Without an assumed palette bound, suppose there is no second rare distance. If any actual length is smaller than \(Q\), that length and \(Q\) already give two labels at most \(2Q\). Otherwise \(Q\) is a rich minimum and its next larger label is at most \(\sqrt{2+\sqrt3}\,Q<2Q\) by [1319]. There are therefore at least eleven lengths in a failure. The six path diameters and at least one exterior diameter give
\[
                         \binom n2\ge 7+10(n+1),
\]
impossible throughout \(11\le n\le22\). The hypotheses require at least eleven original sites.

Finally, in the order-22 application assume failure and write \(s=0\) for an exterior edge and \(s=1\) for a multiedge exterior star. Use the original no-cut identity in [2965, §1][2965]: let \(j_0\) count all actual selected seams, \(i_0\ge2\) the unsupported diameter-isolates, \(u\) the suppressed original true leaves, \(L\) missing original switches and \(J-M\) ordinary doubles less missing crossed legs. Then
\[
         1\le\mu(1)-22=j_0+J-M-(1+s)-u-i_0-L,\qquad J-M\le2.
\]
Thus \(j_0\ge s+u+i_0+L\). At most \(s\) are exterior selections, and the remaining ones use distinct home pivots and their original extreme mate pairs, by the original one-site-per-corner and actual noncut double facts in [2965]. Hence at least two distinct true home pivots are selected. The same public normal form gives each shift equal to the actual minimum \(m>1/13\). The seven retained sites and two selecting isolates meet the local hypotheses and the order-22 rarity corollary contradicts failure. No deleted-set pair quotas are used.

## Reproduction

Run `sha256sum -c 3018.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The witness and any row can also be run separately, for example `python3 -IB verify.py witness` or `python3 -IB verify.py 2 4`. Only the Python standard library is required. The public antecedents below are fixed in `antecedents.tsv`. No other geometric search or unpublished result is assumed.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2965]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
