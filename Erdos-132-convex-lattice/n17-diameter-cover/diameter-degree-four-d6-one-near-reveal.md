# Six-chord double contacts: a single near-extreme novel reveal cannot extend to seventeen points

**Proposition.** In the degree-four six-chord case, a seventeen-point counterexample cannot have a true crossing with both extreme contacts and exactly one novel arc incidence, if that incidence is at its endpoint's near extreme. With [the single-interior-reveal exclusion](diameter-degree-four-d6-one-interior-reveal.md), this rules out every double-contact true crossing with exactly one revealing endpoint. The both-revealing and non-double-contact cases are not claimed closed.

Use the [true crossing and profile setup](diameter-degree-four-d6-novel-profiles.md). Orient the three arc gaps \(x,y,z>0\) with \(x<z\), span \(\delta=x+y+z<\pi/3\). The two endpoints \(P,Q\) contact \(A_3,A_0\) at diameter one. Since each has a strictly monotone arc list, each endpoint can use the sole novel label at most once. The current restriction leaves one endpoint with a novel near slot; all other incidences, including both internal incidences for both endpoints, are old. The strict angular contraction/Fourier–Motzkin profile ledger from the preceding packets leaves 40 such ordered profiles before the refinements below, distributed as \(6,7,0,0,27\) across the five reflected angular chambers.

## 1. Shared-label spans impose a consistent radius ordering

Write an angleified distance as \(\lambda\), with squared value \(2-2\cos\lambda\). For an endpoint at radius \(r<1\), set \(A=(1-r^2)/2\) so, on its monotone part of the arc, \(\cos\lambda=A+r\cos\theta\) in the positive deviation angle \(\theta\). Differentiation gives
\[
 \left(\frac{d\lambda}{d\theta}\right)^2
 =1-\frac{2A}{1+\cos\lambda}-\frac{A^2}{\sin^2\lambda}.
\]
At a fixed positive label \(\lambda\) in the two endpoints' shared range this derivative is strictly increasing with \(r\): \(A\) strictly decreases and both subtracted terms strictly decrease. Thus the inverse derivative \(d\theta/d\lambda\) strictly decreases with \(r\), and the angular span needed to traverse any fixed pair of shared labels strictly decreases with \(r\) as well.

The absolute arc-span between two given slots is the same as the unsigned deviation difference at each endpoint. Hence for all pairs of distinct shared labels, the differences (span at \(P\)) minus (span at \(Q\)) must have the **same strict sign** if the radii differ. Equal radii are impossible here: the opposite unit contacts would force equal far deviations \(\arccos(r/2)\), hence \(P,Q\) would reflect about the full arc bisector. Their near values would then agree, contrary to one novel and one old. This also shows that if any of the shared-span comparisons vanishes, the asymmetric profile is impossible.

The comparisons are strict homogeneous linear forms in \(x,y,z\). Intersect the projected novel profile's gap simplex separately with their all-positive and all-negative half-planes. When there are no shared pairs the condition is vacuous. This removes 13 profiles completely (3 in chamber 0, 2 in chamber 1, and 8 in chamber 4). It includes the collapsed-dominant-gap cases in which a direct closed-interval test would otherwise have to handle a boundary singularity.

## 2. Recover the support from three doubly-known anchors

Put \(P=0,Q=1\), the arc anchors above the real axis, and \(O\) below it. The [orientation argument](diameter-degree-four-d6-all-old.md#2-a-common-coordinate-test-for-all-contact-patterns) makes the arc clockwise. Each of the three anchors other than the missing near slot has **both** squared labels known. A point with squared distances \(a,b\) to \(P,Q\) has
\[
 X=(a-b+1)/2,\qquad Y=+\sqrt{a-X^2}.
\]
Thus three actual reference coordinates are recoverable without estimating the novel angle.

Choose from these three the two farthest apart in arc order: \(A_1,A_3\) if the missing slot is \(A_0\), and \(A_0,A_2\) if it is \(A_3\). Call the chosen endpoint pair \(B,B'\), its angular span \(\gamma\), put \(V=e^{-i\gamma}-1\), \(D=|V|^2>0\), and \(\Delta=B'-B\). The unit-circle condition and clockwise arc give
\[
 |\Delta|^2=D,\qquad
 VO=BV-\Delta,\qquad
 VA(s)=BV+\Delta(e^{-is}-1),
\]
with \(s\) measured positively clockwise from \(B\); it is negative for the missing \(A_0\) in the first case. Check the two coordinate identities for the middle known anchor with its independently reconstructed coordinates. For the missing extreme verify the prescribed far unit incidence, and intersect its computed near squared value with the independent novel-angle interval. The radial squares of \(P,Q\) must be one of six old nonunit values or this novel value; the center has exactly four neighbors, so its radial values are not unit.

We use a second, redundant interval check that starts instead from the two extremes. The old near label uniquely gives one extreme in diameter coordinates, as in the earlier [double-contact reconstruction](diameter-degree-four-d6-double-contact-old.md#2-reconstruction-in-diameter-coordinates). The other extreme can be assigned the interval from the novel angle itself, or intersected with the following circle-intersection formula. If missing \(A_0\), take \(H=A_3-Q\), \(k=(1+|H|^2-S_\delta)/2\), with \(S_\delta=2-2\cos\delta\). The unit vector \(v=A_0-Q\) satisfies \(H\cdot v=k\), so
\[
 v=\frac{(k+i\sqrt{|H|^2-k^2})H}{|H|^2}.
\]
The positive sign is forced, since the argument of \(v\) minus that of \(H\) is \(\pi/2-\alpha-\beta/2>0\), with \(\alpha,\beta<\pi/3\) the two nonunit near angles. If missing \(A_3\), use \(H=A_0-P\), \(v=A_3-P\) and the negative sign (difference \(\beta+\alpha/2-\pi/2<0\)). If a denominator interval includes zero, skip this additional reconstruction rather than dividing. The inferred extreme, the given extreme, and the full angular span then give an independent test of the interior and radial equations.

The projected angular inequalities retain their original four-variable versions in each cell to bound the novel angle. From a strict row \(L(x,y,z)+kn>0\), use an upper interval bound on \(L\) to get a necessary lower bound on \(n\) if \(k>0\), or a necessary upper bound if \(k<0\); round outwards. Nothing depends on the relaxed inequalities being sufficient.

## 3. Exact complete enlargement exclusions

Both near angles are nonunit and strictly below an old interior value and hence below \(\delta\). The earlier [chord bound](diameter-degree-four-d6-double-contact-old.md#2-reconstruction-in-diameter-coordinates) gives \(\delta>\pi/5\) regardless of which near label is novel. Each closed ratio polygon is triangulated, and the interval scale is the relaxed \([3/5,22/21]\). The replay uses outward integer rounding, alternating Taylor bounds, and integer square root, as in the preceding exact interval proofs. Each discarded cell violates a necessary condition or has fewer than ten possible additional points when tested by the [eight-label extension bound](diameter-degree-four-d6-one-interior-reveal.md#2-rigorous-enlargement-tests-on-regular-cells). Specifically, the latter counts up to 512 assignments to \(P,Q\) and any reference whose vertical interval excludes zero; its coordinate formulas and all compatibility tests are performed outwards. A cell not discharged by its declared interval limits is a hard failure in the checker.

All 27 profiles surviving shared-span pruning are discharged in 88,251 exact cells, of maximum depth 24. By angular chamber the counts are:

| Chamber | Initial | Removed by shared spans | Closed by interval/support-extension tests |
|---:|---:|---:|---:|
| 0 | 6 | 3 | 3 |
| 1 | 7 | 2 | 5 |
| 2 | 0 | 0 | 0 |
| 3 | 0 | 0 | 0 |
| 4 | 27 | 8 | 19 |

There are no unexamined profiles in the single-near-reveal slice. Together with its 166-profile interior-reveal companion the result excludes the complete double-contact, exactly-one-revealing-endpoint case, conditional only on the established degree-four residual.

**Replay.** Standard Python 3, no external packages:
`python diameter-degree-four-d6-one-near-reveal.py | diff -u diameter-degree-four-d6-one-near-reveal-replay.txt -`.
