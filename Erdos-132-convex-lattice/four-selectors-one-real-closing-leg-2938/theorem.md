# Four nontriple equal-minimum selectors and one actual closing mark on a retained P8 (2938)

Normalize the two largest distinct distances of a finite distinct planar set to \(D>1\) and one. Assume its original diameter graph, apart from isolates, is one tree. In describing the retained path, suppress only strictly intermediate original true leaves in a diameter fan; no original site or distance is deleted. Let \(P_0,\ldots,P_7\) be eight consecutive retained vertices. A **selected pivot** has an original diameter-isolate unit from both of its actual extreme diameter mates; its displacement is its distance from that isolate.

**Theorem.** Assume \(D<1143/1000\). Choose four of the six internal pivots so that no three consecutive indices are chosen. Suppose that all four are actually selected with common displacement \(q=m>1/13\), the original global minimum distance. If at least one of the actual pairs \(P_0P_6,P_1P_7\) has length one, then the original set has at least eleven distinct distances. Neither the other closing mark nor the absence of any extra selected pivot is assumed. No restriction on original omitted points, cuts, pins, or total population enters this local statement.

**Original order-21 corollary.** Assume that the retained path has exactly eight vertices and there is no original unit pair of diameter-isolates. Write \(u\) for the number of omitted original true leaves, \(i\) for the number of original diameter-isolates with no unit partner, \(w=\sqrt{D^2-1/4}-\sqrt3/2\), and let \(\ell\) denote the common selected mate span in a putative failure with \(m>w/\sqrt2\). If \(u+i\ge4\), there is no such failure in the strict wide-span branch \(\ell^2>D(D-1)\): two distinct distances occur on at most 21 original pairs. More precisely, for any failure in that same strict branch with \(u+i\ge3\), there cannot be four actual selected pivots. When \(u+i=3\) this alone does not decide the case of three actual selectors. The span equality, smaller spans, and other original diameter populations are not conclusions of the corollary.

## 1. Exact original order, marks and scale

The original unconditional geometric parts of [2265 §§1–3][word] give the convex order of the retained path, the two original supports of any double, and a forward half-period. In particular an original diameter-isolate has at most two actual retained unit supports, so the four actual isolates in the theorem are distinct. Work in complex coordinates with \(P_0=0\) and
\[
 E_k=(-1)^k(P_{k+1}-P_k)/D,\qquad E_0=1,\qquad
 E_k=\exp\!\left(2\mathrm i\sum_{j=1}^k a_j\right).
\]
Each actual half-turn \(a_j\) lies in \((0,\pi/6)\), the total \(T=\sum_{j=1}^6 a_j<\pi/2\), and every true mate span \(2D\sin a_j<1\). An actual displacement is given by the near unit circle intersection 
\[
 q=D\cos a-\sqrt{1-D^2\sin^2 a}.
\]
The far intersection exceeds 1 from the pivot because the strict physical span gives \(D\sin a<1/2\), so both summands \(D\cos a\) and \(\sqrt{1-D^2\sin^2 a}\) exceed \(\sqrt3/2\). Equivalently \(q=\sqrt{D^2-\ell^2/4}-\sqrt{1-\ell^2/4}\) strictly increases with the physical span \(\ell>0\), so all named selected \(a_j=a\). The identity \(D^2=1+q^2+2q\sqrt{1-\ell^2/4}\) shows \(D>1.0673\) from \(q>1/13\) and \(\ell<1\). The same formula at \(\ell=1\) shows \(q<w<.162\) for \(D<1.143\). Exact rational comparisons are in the companion diagnostic.

Since \(m=q\) is original, all true half-turns satisfy \(2D\sin a_j\ge q\), so \(a_j>.032\). The slightly larger rational upper interval \([.032,.524]\) contains the domain and is intersected with \(a_j\le\arcsin(1/(2D))\) for actual candidates. The unscaled signed vector difference \(D(E_0-E_6)\) is the difference of the two same-row closing vectors \(P_0P_6,P_1P_7\) with compatible orientation. Their original lengths are at most one (they are genuine nonconsecutive chords of an induced diameter path). Thus \(2D\sin T\le2\); no second unit mark is used.

The genuine reversal \(P_j\mapsto P_{7-j}\), with reflection of orientation as needed, interchanges the two actual closing-leg roles. We can therefore designate the real unit leg as \(P_0P_6\), even if both legs are unit. Once this orientation is fixed, there are exactly six four-subsets with no consecutive triple:
\[
1245,\ 1246,\ 1256,\ 1346,\ 1356,\ 2356.
\]
The first and last are already excluded by the exact original seven-vertex subwindow in [2929][onegap]. The intermediate four require separate chart rows. In particular 1246 and 1356 are not identified after the actual measured closing leg is fixed.

## 2. Actual retained adjacency contractions

For two adjacent true retained half-turns \(x,y\), the exact three-edge alternating chord has squared length
\[
 D^2-8D^2\sin x\sin y\cos(x+y).
\]
It is not a diameter edge in the original tree, hence at most one. This lower bound on the product is independent of any unit switch, omitted leaf, or span equality. For fixed \(D,x\), put \(s=\sin x\), \(k=(1-D^{-2})/(8s)\), and \(B=1-s^2-2ks\). For \(z=\sin^2 y\), taking the positive sides of the trigonometric inequality and squaring gives
\[
 z^2-Bz+k^2\le0,\qquad
 z\ \ge\ \frac{2k^2}{B+\sqrt{B^2-4k^2}} .
\]
The latter expression is the smaller root where a true neighbor exists. The expression \(\sin x\sin y\cos(x+y)\) increases strictly in either half-turn throughout the actual band, because the derivative has the sign of \(\cos(2x+y)\) or \(\cos(x+2y)\). Increasing \(D\) strengthens the lower requirement. Thus the smaller endpoint \(D\) and the larger endpoint \(x\) safely give a lower bound at any physical box. If the verified interval root or denominator is unavailable, keep the weaker original lower bound. The positive guard at real points is all that is needed. Every measured mask contains at least one adjacent \(a,a\) pair, so it also gives
\[
  a\ge \arcsin\!\sqrt{(1-D^{-1})/4}.
\]
Only actual adjacent half-turns enter either contraction. Neither this last inequality nor the upper bound on \(T\) asserts that any unknown turn equals the common selected one.

## 3. Recover the missing angle from one actual unit equation

There are two unspecified internal half-turn positions. Denote by \(j\in\{1,\ldots,5\}\) the earlier one and by \(c\) its angle; the other has angle \(b\). Split the actual vector for \(P_0P_6\) at the turn \(j\). The respective normalized complex sums are \(K,ZL\), with \(Z=e^{2\mathrm ic}\) removed from each term in the second sum. The prefix and suffix are nonempty chords of the actual retained window. Even though their interval boxes can contain 0, each has true norm at least \(q/D\). On the three nonsymmetric charts use these exact bounds separately on \(|K|^2,|L|^2\). Set \(W=\overline K L\) and \(R=|W|>0\). The only original equation imposed here, \(D|K+ZL|=1\), has the exhaustive solutions
\[
 t=\frac{D^{-2}-|K|^2-|L|^2}{2R},\qquad
 Z=\frac{\overline W}{R}\left(t\pm\mathrm i\sqrt{1-t^2}\right).
\]
Both signs, including their coincident endpoint, are covered. The actual \(0<c<\pi/6\) recovers \(c=\arcsin\sqrt{(1-\Re Z)/2}\), on the positive forward branch; only an imaginary interval strictly negative can remove that sign prior to the forward-branch tests.

The 1256 source uses a better equivalent contractor. For this self-reverse mask name the two unspecified half-turns \(b,c\) in that order, so the profile is \(a,a,b,c,a,a\). Put \(X=e^{2\mathrm ia},Y=e^{2\mathrm ib}\). For the same real closing unit leg the split immediately before \(c\) gives
\[
 K=(1-X)+X^2(1-Y),\qquad L=X^2Y(1-X).
\]
Indeed the first six alternating spokes group in exactly these three terms. The two nonzero directions inside \(-K/(2\mathrm i)\) have relative angle \(3a+b<T<\pi/2\), so \(|K|\ge|L|=2\sin a>0\). This gives a stronger checked lower bound for its inversion, not a second closing equation. Its implementation contracts the true adjacent \(a,b\), \(a,c\) and \(b,c\) pairs by §2. In this chart too the unmarked closing length is only bounded above by one, never set to one.

## 4. Directed rank coverage and exact positive controls

Each source covers a closed three-dimensional box in \(D,a,b\) and uses the explicit \(c\) branches rather than subdivision in a fourth coordinate. For both sources the physical bound \(q\in[1/13,.162]\) is enclosed from the actual near formula. The four actual inward selected coordinates are
\[
 P_j+\frac{q}{2D\cos a}(P_{j-1}+P_{j+1}-2P_j)
             =P_j+(-1)^j q E_{j-1}e^{\mathrm ia}.
\]
Intersect both groupings in forward coordinates, and independently form each pair difference in a relative frame starting at its first necessary true spoke. Neither choice changes any actual coordinate. Except for the actual retained path edges, all pairs among the twelve measured sites are original nondiameters; their upper comparison is one. Since \(q=m\), their lower comparison is \(q^2\) in squared units. The three original labels stored explicitly are \(q\) at a selected pivot, one at each named support, and \(D\) on the retained path; the implementation stores those three length values once and omits duplicate known incidences. It includes the designated closing leg exactly as one, and does not identify any other uncertain pair with it. Eleven pairwise strictly disjoint closed brackets of measured length squares require eleven distinct original distances, independently of the chosen pivot's position in the unmeasured set.

The fixed grid is \(2^{-23}\). Signed multiplication, division, squaring and roots are directed. Square roots use an integer correction; products that exceed the safe-integer threshold use BigInt. The sine polynomial ends at degree 11; the degree-13 absolute remainder for every positive argument through 1.571 is less than one grid unit. The inverse sine uses a machine guess only to start and then verifies lower and upper ends with the directed sine bounds; cap clipping is only to an outer domain of true physical half-turns. A missing companion root in §2 gives a weaker guard, not a certificate. At the actual points the explicit branch denominator in §3 is positive by the genuine chord comparisons. Each split uses two closed children with a common grid midpoint. Width/depth limits count open boxes, and a nonzero open count or pending stack returns failure. JSON transcript lines report distinct geometry and palette leaves.

The exact 1256 replay has 694,969 boxes, depth 39, no open and no pending box. The other original orientations have 1,589,477 / 47,005 / 50,987 boxes for 1246 / 1356 / 1346, depths 37 / 30 / 30, also zero open and pending. These certificates do not require any unseen inference about a switch or the population of an ordinary junction.

The deterministic control file constructs four actual twelve-site metrics, one per newly verified oriented mask. The tangent half-angle parameters are small rationals. In diameter-scaled units the signed active coordinates are rational; the only square root in each actual selected coordinate is the positive near-unit solution. The designated \(P_0P_6\) sets the unit scale. The other \(P_1P_7\) is verified strictly below it, all other nonprescribed pair lengths lie strictly between the common actual minimum and one, and the original diameter graph is exactly the actual path. There are at least 39, 41, 39, and 39 pairwise disjoint measured brackets on these examples for 1246, 1256, 1346, 1356 respectively. These are nonvacuity controls, not putative 21-point failures or proofs of the universal chart coverage.

## 5. Strict wide original order-21 application

In a failure the original diameter tree has at most 20 diameter edges, so each actual nondiameter distance occurs at least 22 times. The normal condition \(m>w/\sqrt2\) gives exactly ten original labels and equality of all actual selected displacements to \(q=m>1/13\) by [2793][normal]. The local six-turn angular scale of [2849 §1][scale], before its separate matching statement, gives \(D<1.143\). In the strict wide no-cut branch of [2917][wide], when \(u+i\ge3\) there is no actual selected triple. The exact original unit count is
\[
 \mu(1)=e+(13-u-i)+J,\quad e\le7,\quad J\le b+2,
\]
where \(e\) counts the five possible original switches and the two closing legs, \(b\) is the number of actual selected internal seams, and \(J\) counts original double-supported isolates. This is the original support ledger, not a count on a retained subset. Thus \(e+J\ge9+u+i\). Without a triple \(b\le4\). If \(b=4\) then \(J\le6\) and \(e\ge6\), so at least one of the two real closing legs is unit and the theorem applies. Therefore \(b\le3\), and \(e+J\le12\), impossible if \(u+i\ge4\). This does not decide the equality branch or add any other original population to the scope.

## Reproduction

    sha256sum -c 2938.sha256
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=256 verify-1256.js | diff -u verify-1256.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=256 verify-remaining.js | diff -u verify-remaining.replay.txt -
    node controls.js | diff -u controls.replay.txt -

Run with a shell that fails a pipeline if any constituent command fails (for example, use `set -o pipefail` in Bash). Progress lines from the two exhaustive sources go to standard error. No Node module beyond the standard library is required. No external peer review, formal proof status, or resolution of Erdős #132 is asserted.

[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[wide]: https://github.com/blakestone-x/math/blob/7698ab69c2aa3db29bdb7e067fa8a8b9bfdb634f/Erdos-132-convex-lattice/hidden-mate-selected-triple-plateau-2917/theorem.md
[onegap]: https://github.com/blakestone-x/math/blob/5881229e9c1e37147502bc3dbecc339f6e2875c8/Erdos-132-convex-lattice/one-gap-selected-pairs-2929/theorem.md
