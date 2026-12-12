# The at-most-six fixed-leaf palette cannot extend to 17 points

Let a planar set of diameter one have at least 17 points and at most eight distances. Assume its diameter graph is subcubic with vertex-cover number at least four and has a symmetric nonregular five-cycle trunk in the maximum fixed-deficit half. Suppose the nonaxial fixed leaf and its five trunk vertices use at most six distances. Then no such set exists.

Use the [at-most-six shape classification](../c5-symmetric-maximum-at-most-six-fixed-phase-classification/README.md). The possibilities are the paired plus and minus charts (exactly six initial labels except for one five-label point on each), and two unpaired isolated six-label phases. Throughout we use the same trunk coordinates and \(T_*<T<1/2,\ \theta=\arcsin T,\ \beta=\arccos(1/2+T),\ \gamma\) for the middle deficit. The paired fixed-leaf angles are \(\phi=\theta-\beta>0\) on the plus side and \(\phi=\beta-\theta>0\) on the minus side. Write \(T_0=(\sqrt7-1)/4\) for their excluded axial join.

## 1. Two further leaves forced by the diameter cover

The only exterior diameter edges of an odd-cycle trunk are single leaves at trunk vertices. At least one middle site \(X_1\) or \(X_4\) must support a leaf, else \(X_0,X_2,X_3\) cover every diameter edge. If \(X_1\) has a leaf then at least one of \(X_2,X_4\) must also have one, else \(X_0,X_1,X_3\) is a cover. The reflected statement holds for \(X_4\). We therefore consider a required host pair \((X_1,X_4),(X_1,X_2)\), or \((X_4,X_3)\). The five trunk points, fixed leaf, and this pair of leaves give eight distinct references.

For a proposed leaf \(G\) at host \(Y\), consider its four squares to the other four ordinary trunk references. In every classified shape at most three labels are unknown. Thus one of these four squares is known, or two are equal. The vector \(Z=G-Y\) is unit. Either condition fixes a line \(Z\cdot N=r\): for a known square \(d\) to \(Q\), take \(N=Q-Y,\ r=(1+|Q-Y|^2-d)/2\); for equal squares to \(I,J\), take \(N=J-I,\ r=(|J-Y|^2-|I-Y|^2)/2\). Try both exact intersections
\[
  Z=\frac{rN}{|N|^2}\pm
     \sqrt{\frac{1-r^2/|N|^2}{|N|^2}}\,JN
\]
where \(JN\) is a counterclockwise quarter-turn. A denominator not certified positive over a box causes overinclusion, not rejection. Require the open arc between the unit spokes at the host, all squares at most one, and no more than the allowed new labels. An intersection branch proven to be an exact spoke endpoint by its generating equality and strict tangent sign is discarded, since it repeats an existing ordinary vertex. This uses the exact label identities of the relevant classified shape, not interval overlap as evidence of equality.

For each surviving leaf pair examine the pair's cross square and all their reference squares. Reject when mutually separated novel label intervals exceed the available number. When certified novel labels fill that budget, the complete palette labels to \(X_0,L\) give circle intersections for every additional point, as in the [complete-palette proof](../c5-symmetric-maximum-fixed-leaf-full-palette-middle/README.md). Both signs of the intersections are tested against every reference. Boxes of squared diameter below the minimum possible palette value contain at most one extra point, hence eight such boxes imply at most 16 points total. If one short label is separated from all other labels, a box of squared diameter below every long level contains at most three points; when the references are included, at most five such boxes imply at most 15. If the known complete palette or a point bound cannot be certified, the cell is not discarded by this test.

The **four isolated shapes** are each excluded using their original certified bounds in the shape classification (the exact radical for the isolated minus point). Both continuous charts with exactly six labels are excluded by directed subdivision on the compact intervals \([.41145,.49998]\) on the plus side and \([.30903,.41142]\) on the minus side. The exceptional five-label points within the paired charts have already been separately checked with their correct, larger, new-label allowance.

## 2. The axial join

There is a regularized extra check in the narrow interval \([.41142,.41145]\) containing \(T_0\). It applies only to a middle-site leaf on an actual paired six-label chart. If \(P\) is either spoke endpoint of its host \(Y\), write \(E=P-Y\), \(O\) for the quarter-turn into the host arc, \(u\) for the angle from \(E\) to \(G-Y\), and \(v=\tan(u/2)\). For any reference \(W\),
\[
 |G-W|^2-|P-W|^2=2\sin u\,D_W,\qquad
 D_W=(O-vE)\cdot(P-W)+v .
\]
Let \(U\) be the other ordinary neighbor of \(P\) on the diameter cycle. The relevant cell must certify \(G-P\) below all known distances and \(G-U\) above all known levels except 1, with \(D_U<0\). These are two novel labels. If \(P=X_0\), we also have \(|P-L|=1\); certify the same upper band for \(G-L\), with \(D_L<0\) and \(D_L\ne D_U\). This gives a third novel level.

Otherwise \(P=X_2\) or \(X_3\). Certify \(D_{X_0}<0<D_L\), and require both \(G-X_0,G-L\) disjoint from every existing level outside the middle pair \((D_c,H_-)\) on the plus chart or \((D_c,H_+)\) on the minus chart, and from the two already novel squares. On the minus chart \(G-X_0\) has square below \(D_c<H_+\), so is new. On the plus chart, if \(P=X_2\), then its square to \(L\) is \(D_c\), so \(G-L>D_c>H_-\) in squared levels. If \(P=X_3\), in contrast its square to \(L\) is \(H_-<D_c\). The only way both perturbed squares can be old is for \(G-X_0\) to have square \(H_-\) and \(G-L\) to have square \(D_c\); their sum would force \(D_{X_0}+D_L=0\). The guard certifies the opposite. In every case there are three novel labels. Conditions are only used when the necessary strict outward comparisons hold. The join requires one cell on each paired side, no survivors.

## 3. Minus-chart regular limit

The lower shell \(T_*\le T\le .30903\) on the minus chart uses fourth-order Taylor comparisons for the circle-cut branches. Set \(c_*=\cos(\pi/10)\), \(16c_*^4-20c_*^2+5=0\), \(T_*=2c_*^2-3/2\), \(w_*=2c_*T_*\), and work in the same rational coefficient basis as the [exact-seven proof](../c5-symmetric-maximum-exact-seven-final-charts/README.md). The minus fixed leaf is explicitly \(L\) of angle \(\beta-\theta\); at \(T_*\) it tends to \(X_1\). The jet includes coefficients \(f^{(j)}(T)/j!\) for \(0\le j\le4\). Exact field evaluation at \(T_*\) is paired with outward interval evaluation of the jet on the full shell. If two exact lower jets agree and the first certified differing derivative is strictly signed throughout the shell, Taylor's theorem makes the two actual values unequal for \(T>T_*\). Unproved comparisons are not used.

One cut can have a vanishing radical at \(T_*\): a known square \(S_+\) to a unit spoke endpoint. Replace this cut by the positive angular pair for the phase \(\theta-\phi\), computed as a product of unit pairs without taking a square root that vanishes. Use only the into-arc sign (the opposite rotation is outside because the spoke angle is positive and less than \(\pi\)). For other cuts, the checker optionally models the smooth branch when its exact value at \(T_*\) can be identified as a spoke endpoint or the axial point of that host. It verifies the exact line equation at that point and the strict tangent sign. The radical's exact positive initial value is recovered from the chosen point's coefficient along \(JN\) and checked by exact squaring; the interval radical must be bounded away from zero. If the model cannot be certified, fall back to the ordinary directed candidate tests, not a rejection.

Apply jet comparisons to arc signs, diameter and novelty. For two modeled leaves they also apply to the cross square. Three certifiably different squares outside the six known levels suffice for rejection. Construction and testing of the exact paired chart, including the signed small-angle variant, is in the verifier. The complete interval for this regular shell is one directed cell, with all required leaf pairs rejected.

## 4. Plus-chart singular upper limit

On the plus chart use \(w\in[0,1/150]\) as small variable, so \(k=\sqrt{1-w^2}\), \(T=k-1/2\), \(e=1/2-T=w^2/(1+k)\), and \(R=w/(1+k)\). This overlaps the compact interval ending at \(T=.49998\), since at that \(T\), \(w^2<.00004<1/150^2\). Write \(U=(1-D_c)/w=2C-R(1+2k)\) and \(J=(1-D_0)/w=4kR\) with their continuous right-hand expressions. The exact six known squares are
\[
 B,\ D_c,\ D_0,\ 1,\ H_-=e(6-4e),\ S_-=2-2\cos(2\theta-\beta),
 \qquad S_+=B,\quad H_+=D_c .
\]
The formula for \(H_-\) follows from \(H_+=D_c\) and \(H_+-H_-=2\sin(\theta-\beta)\). The fixed-leaf identity \(S_-<H_+=D_c\) is strict.

**Minimum-site leaves.** Any such leaf has two positive spoke gaps below the least known label \(B\). If distinct, they are both novel. In the coordinates of the [minimum-site mate theorem](../c5-symmetric-maximum-beta-mirror-mates/README.md), its square to the opposite lateral vertex is
\[
 \Lambda(x)=1+B-2w\sin x-B\cos x,\quad 0<x<\beta .
\]
It is strictly between \(D_0\) and 1, giving a third novel level. If axial, the gaps coincide and supply one short level, and the same \(\Lambda\) supplies one long level. Its square to \(X_0\) is \(D_c+1-p+hw/p\), \(p=\cos(\beta/2)>0\). The verifier certifies
\[
      \frac{R}{2(1+p)}+\frac{h}{p}<U-J .
\]
The left hand side is \((1-p+hw/p)/w\) by rationalizing \(1-p\). Thus this square is strictly between \(D_c\) and \(D_0\), also outside the palette and different from \(\Lambda\). This excludes either minimum-site leaf throughout the upper shell. The cover condition now demands both middle sites.

**Favored middle site.** At \(X_1\), let \(\eta\) be the gap of its leaf \(G\) from the \(X_0\) spoke. The two gap angles are \(\eta,\gamma-\eta\). The known possibilities for each are \(\beta,\nu,2\theta-\beta\), where \(\nu\) is the chord angle of \(H_-\). The first two have both squares so small that their two angles cannot sum to \(\gamma\) (the verifier checks \(4\max(B,H_-)<D_c\), then uses the chord triangle inequality). The big angle exceeds \(\gamma/2\); this is checked too. Its complementary angle is \(\gamma-2\theta+\beta<\beta<\nu\), so no pair of known gap angles sums to \(\gamma\).

The square to the fixed leaf is
\[
 g=|G-L|^2=1+2w[R(1-\cos\eta)-\sin\eta],\qquad D_c<g<1 .
\]
It decreases strictly in the open spoke arc: the derivative is \(2w(R\sin\eta-\cos\eta)<0\) on the checked shell (in particular \(R<1/5,\ \gamma<\pi/3\)). At the spoke endpoints it equals 1 and \(H_+=D_c\). Thus if \(g\) is old it must be \(D_0\), and the formula at \(\eta=\beta\) gives exactly \(D_0\), so by strict monotonicity \(\eta=\beta\). If \(g\) is new, then at most one new gap length is available below \(D_c\). At least one gap must be known, or the two are equal. We have reduced to the seven explicit angles: axial \(\gamma/2\) and each order of a choice from \(\{\beta,\nu,2\theta-\beta\}\) with its complement.

Their analytic upper-shell jets are computed in \(\mathbb{Q}(\sqrt3/2)\) through fourth order, using \(w\) as variable. In particular
\[
 \sin\nu=w\sqrt{\frac{6-4e}{1+k}(1-H_-/4)}
\]
has a nonvanishing normalized radical; its value at \(w=0\) inside the square root is 3. The other angles use direct unit products and positive half angles. With exact coefficients at zero and outward interval derivatives on the full shell, the same Taylor tests certify that every physical candidate has three distinct novel squares, or otherwise fails its angle/diameter constraint. Zero candidates survive; no pair search or division by \(w\) is assumed at the singular endpoint.

## Replay and scope

Run `node verify.js | diff -u replay.txt -` with `../d4-symmetric-short-middle/verify.js` present as digest-pinned directed arithmetic. The checker prints the compact covers, the one-cell paired join and regular shell receipts, the four isolated geometry decisions, and the upper plus finite-angle receipt. All real intervals are outward with denominator \(2^{55}\); algebraic jet operations are exact. There are no unresolved boxes in these scopes.

Combined with the [complete-palette](../c5-symmetric-maximum-fixed-leaf-full-palette-middle/README.md), [exact-seven](../c5-symmetric-maximum-exact-seven-final-charts/README.md), [axial fixed-leaf](../c5-symmetric-maximum-fixed-leaf-axial/README.md), and [two-minimum-site](../c5-symmetric-maximum-beta-axial-mirror-pair/README.md) results, this excludes the **entire symmetric nonregular maximum-fixed-deficit half**, under the 17-point, eight-distance, subcubic and cover-at-least-four assumptions. In that half a leafless fixed site forces both minimum sites to be leafed and is already excluded by the two-minimum-site result; otherwise the stated fixed-leaf palette results exhaust all cases. The opposite symmetric half and five-distinct-deficit trunks are not claimed here.
