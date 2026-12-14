# Two adjacent selected pairs separated by one pivot force eleven original labels (2929)

Let \(S\) be a finite set of distinct planar points whose two largest distinct distances are normalized to \(D>1\) and \(1\), with \(D<1143/1000\). Assume the original diameter graph is one tree apart from isolates. Its extreme-mate reduction omits only strictly intermediate original true leaf mates; all geometric incidences and all distances still refer to \(S\). A selected pivot has an original diameter-isolate at unit distance from its two actual extreme original mates.

**Theorem.** Let \(P_0,\ldots,P_6\) be seven consecutive retained vertices. Suppose pivots \(P_1,P_2,P_4,P_5\) are selected with common displacement \(q\) equal to the original minimum, \(q>1/13\). Then \(S\) realizes at least eleven distinct distances.

The eleven original points used in the test are the seven named actives and their four prescribed inward isolates. No assumption is imposed at \(P_3\) (it may itself be selected), on omitted leaves, on unsupported isolates or on cuts. This excludes the stated one-gap pattern from a ten-label geometry, not the two-gap pattern nor unrestricted order 21.

## 1. Original angle and scale conditions

Work in the positively turning original signed diameter directions of [2265, §§1–3][2265] (only the geometric part of §3 is used). Each retained mate span is strictly below one, including in a decorated original tree: that span and a remote retained disjoint diameter are opposite sides in the strictly convex active order, and a unit span would force two exchanged diameter diagonals and a cycle. The near selected displacement is
\[
 q=D\cos a-\sqrt{1-D^2\sin^2a}
\]
when the true full half-turn is \(a\). The far unit intersection is outside the pivot's unit disk, so it cannot be a diameter-isolate. The near-displacement formula is strictly increasing with the mate span, hence the actual five half-turns are \(a,a,b,a,a\), with no assumption on \(b\) relative to \(a\).

Because each original selected mate span is less than one, \(q<w=\sqrt{D^2-1/4}-\sqrt3/2\). From \(w^2+\sqrt3w=D^2-1\), \(q>1/13\) gives \(D>1.0673\), and \(D<1.143\) gives \(q<w<.162\). Each true mate span is at least the actual minimum, so \(a,b>\arcsin(1/(26D))>.032\). Each half-turn is below \(\arcsin(1/(2D))<.49\). With \(\tau=\arccos((D+1)/(2D))\), the original three-edge Ptolemy comparison [2849 §1][2849] gives the adjacent half-turn product bound \((\tau/2)^2\). Thus \(a\ge\tau/2\).

Put \(E_k=(-1)^k(P_{k+1}-P_k)/D\), \(0\le k\le5\), and \(E_0=1\) by a rigid motion. The directions rotate forward by less than a half-turn in the actual original row order. The exact exchange
\[
 D(E_0-E_5)=(P_6-P_0)+(P_1-P_5)
\]
uses two original nondiameter lengths at most one, so \(\sin(4a+b)\le1/D\), with \(4a+b<\pi/2\).

For a true consecutive three-edge subpath with half-turns \(a,b\), the chord square is
\[
 D^2-8D^2\sin a\sin b\cos(a+b)\le1 .
\]
The expression subtracted increases in both half-turns on the physical domain; for example its derivative in \(b\) has the sign of \(\cos(a+2b)>0\). At equality, put \(s=\sin a\), \(k=(1-D^{-2})/(8s)\), \(A=1-s^2-2ks\). The smaller square-sine root for the complementary \(b\) is \(2k^2/(A+\sqrt{A^2-4k^2})\), from squaring \(k=\sqrt{(1-s^2)(\sin^2 b-\sin^4 b)}-s\sin^2b\). This root is increasing in \(D\) and decreasing as the other angle \(a\) increases, by the preceding strict monotonicity. Use only its safe lower rectangular corner to lower-bound a physical bordering angle. An unavailable lower corner leaves its bound broad. These are the same directed complementary primitives as [2891 §2][2891], not that theorem's different omission scope.

## 2. Measured original points and outward rank test

The original retained positions satisfy \(P_0=0\) and \(P_{k+1}=P_k+(-1)^kDE_k\); the \(E_k\) are obtained by multiplying the successive rotations \(e^{2\mathrm ia},e^{2\mathrm ia},e^{2\mathrm ib},e^{2\mathrm ia},e^{2\mathrm ia}\). At each prescribed pivot \(j\) the true selected site is
\[
 Y_j=P_j+\frac{q}{2D\cos a}(P_{j-1}+P_{j+1}-2P_j)
     =P_j+(-1)^j q E_{j-1}e^{\mathrm ia}.
\]
Both directed enclosures are intersected. The coordinates are original: no point deletion or change of scale takes place. The checker intersects direct coordinate differences with relative-frame differences, rotating out the common initial known direction and summing only the remaining signed spokes and selected offsets. This is just the rotated copy of the same squared length, using actual positions in both computations.

Use the closed parameter ranges \(D\in[1.0673,1.143]\) and \(a,b\in[.032,.524]\) with physical angle, minimum, wrap and complementary contractions above. For every box, retain the actual squared labels \(q^2,1,D^2\). Compute all remaining unordered measured pairs on the seven actives and four isolates, omitting only those already known to have one of these three exact values. Any nondiameter measured pair belongs to \([q,1]\): a chord between nonconsecutive retained actives cannot be another diameter by the original forest, and each inner site is an original isolate. The weak closed \([q^2,1]\) relaxation includes possible unmarked actual unit ties. Empty intervals reject. Sort all resulting squared-distance intervals by their upper endpoint and greedily count pairwise disjoint ones, using strict separation at endpoints. Eleven disjoint intervals are eleven different original positive distances, irrespective of any other unmeasured site or label.

The directed [checker](verify.js) uses the published \(2^{-23}\) fixed-point primitives of [2891-grid], with exact signed multiplication (BigInt when needed), integer-corrected division and square root, and the outward alternating sine series through degree eleven plus a grid unit for the remainder for arguments at most \(1.572\). Inverse sine floating guesses are checked against the sine enclosures. A box splits into its two **closed** halves in the largest weighted variable; neither interval overlap nor narrow width alone is a rejection. Unresolved depth/width aborts with an error. The exact cold visits 58,559 boxes, through depth 23, with 9,734 geometry leaves and 19,546 palette leaves, and zero unresolved. This proves the stated local count.

The independent [metric control](control.py) constructs the actual one-gap motif at \(D=11/10\), \(\sin^2a=(D-1)/(4D)\), and \(b=a\). All named diameter, unit, and minimum incidences follow from the equal-turn circle equations, the exact identity \(D(1-4\sin^2a)=1\), and the inward radial formula. The other pairs are verified by directed rational root bounds to be strictly between the actual minimum and one. The genuine 11-site control exhibits at least fifteen distinct actual squared labels; this is a control of the hypotheses and rejection test, not an example with ten labels.

    sha256sum -c 2929.sha256
    node verify.js | diff -u replay.txt -
    python3 -IB control.py | diff -u control.replay.txt -

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2891]: https://github.com/blakestone-x/math/blob/6b48a1d0bafad6cb2b70f9f85acac71386c218b8/Erdos-132-convex-lattice/n21-retained-p8-three-omissions-no-cut-2891/theorem.md
[2891-grid]: https://github.com/blakestone-x/math/blob/6b48a1d0bafad6cb2b70f9f85acac71386c218b8/Erdos-132-convex-lattice/n21-retained-p8-three-omissions-no-cut-2891/verify-normal.js
