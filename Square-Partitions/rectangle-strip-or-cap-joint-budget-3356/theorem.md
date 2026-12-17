# A cap-sensitive absolute area cutoff for rectangle partitions

Let a free-wall rectangle have short side one. Prescribe \(k\ge3\) positive label areas, one exceptional area \(a>0\) and \(k-1\) ordinary areas. Put
\[
K=\sqrt{4\pi/3-\sqrt3},\quad \tau=\min(1,K\sqrt a),\quad
T(a)=14+15\tau.
\]
If each ordinary area is at least \(T(a)\), then the minimum internal interface length, counted once, is \(C=k-2+\tau\), over all labeled finite-perimeter partitions, including disconnected ones. Up to null sets the equality cases are the full transverse strips if \(a>K^{-2}\), and the one-wall cap of [3352][B] at the interface of two neighboring ordinary strips if \(a<K^{-2}\), with both types allowed at \(a=K^{-2}\). In particular, 29 suffices uniformly for all \(k,a\), replacing 50 from [3355][J]; for small exceptional areas the sufficient bound falls toward 14. One can take the smaller of \(T(a)\) and the threshold in [3354][P]. None of these sufficient thresholds is asserted sharp.

## 1. A single budget

Write \(\Omega=(0,1)\times(0,W)\), with \(x\) short. By [3352, §1][B], full strips always fit; for \(a\le K^{-2}\) the cap's tip displacement is \(\sqrt a/K\le K^{-2}<1/2\) on either side of the cut and its depth is \(\sqrt{3a}/K\le\sqrt3K^{-2}<1\). The adjacent ordinary starting widths are \(a_i+a/2\ge14\), so the cap fits with the prescribed areas. Take exact-area polygonal approximants to any BV minimizer as in [3355][J], each of length \(L\le C+\epsilon\), with \(0<\epsilon\le1/200\) and \(2\epsilon<f(a)\), where \(f(v)=\min(v/4,2\sqrt v)\). Approximation can converge with \(\epsilon\) tending to zero.

Use the span and full-group conventions and the nonnegative local slack of [3355, §1][J], inherited from [1677][F]. Write \(s\) for the number of spans, \(S(x)\) for the total span-interval count on a typical long slice, \(H=\int_0^1(S-s)\,dx\), \(u\) for total nonspan area, and \(Q\) for total integrated nonnegative budget slack. The span charge including the signed full-group correction is at least \(2s+7H/4\); nonspan charges of total area \(u\) earn at least \(f(u)\) by subadditivity. These are charges from the same budget, so
\[
Q+2s+\tfrac74H+f(u)\le 2L+2\le 2(k-1)+2\tau+2\epsilon.
\]
In particular the same summation (before aggregating nonspan area) earns at least \(2\) for every ordinary label, by its span or by \(f(T)\). If one ordinary label has no span it gives at least \(2(k-2)+f(T)\); this exceeds the available budget since \(f(T)=T/4=7/2+(15/4)\tau>2+2\tau+2\epsilon\). Hence \(s\ge k-1\), and \(s\le k\) because \(\tau+\epsilon<2\). If \(s=k\) with no exceptional span, its nonspan charge \(f(a)>2\epsilon\) contradicts the budget. Thus every ordinary label has exactly one span. The budget gives \(f(u)\le2+2\epsilon\le201/100\). Since \(f(201/25)=201/100\) and \(f\) is strictly increasing, \(u\le201/25\) and \(f(u)=u/4\). Consequently
\[
Q+\tfrac74H+u/4\le2\tau+2\epsilon. \tag{1}
\]

## 2. Joint control of span variation and nonspan area

For any ordinary span \(E\), the internal integral of \(|\nu_y|\) is at most \(2+2H\): including both rectangle ends, it is twice the integral of the interval count of \(E\), and each other span contributes at least one interval almost everywhere. End portions need not contribute to \(|D_x1_E|(\Omega)\).

On each internal edge of \(E\), the total charge is at most \((69/40)|\nu_x|+2|\nu_y|\) by [3355, eq. (3)][J]. The budget is 2, at least \((390/197)|\nu_x|+(56/197)|\nu_y|\), using \(195^2+28^2=197^2\). Thus, with \(P=2007/7880\) and \(R=338/197\),
\[
P|\nu_x|\le\text{edge slack}+R|\nu_y|.
\]
Integrating on the internal boundary of \(E\) gives \(P|D_x1_E|(\Omega)\le Q+R(2+2H)\). Since \(8R/7>1\), (1) now gives
\[
u+|D_x1_E|(\Omega)\le
\frac{13520}{2007}\Big(2+\frac87(2\tau+2\epsilon)\Big)
+\Big(1-\frac{13520}{2007}\frac27\Big)u
\le
\frac{13520}{2007}\Big(2+\frac87(2\tau+2\epsilon)\Big).
\]
At \(\epsilon=1/200\), subtracting the final expression from \(T(a)\) is affine in \(\tau\) and has values \(632440/1404900\) and \(73940/1404900\) at endpoints 0 and 1, respectively. It is therefore uniformly at least \(\delta=73940/1404900>0\).

## 3. From pure fibers to all minimizers

The area of \(E\) is at least \(T(a)-u\). In the transverse slicing direction at fixed \(y\), each partially occupied fiber has an internal jump counted by \(|D_x1_E|(\Omega)\). Each fiber has length one. Full fibers of \(E\) thus have a set of \(y\)'s of measure at least \(\delta\); they are also full for its ordinary label. The slice-length functions of each ordinary label converge in \(L^1(0,W)\) along the polygonal approximation. For any \(\eta>0\) the approximants' pure-fiber sets lie in the limiting superlevel \(\{\ell>1-\eta\}\) except for measure tending to zero, by the \(L^1\) convergence. Continuity from above yields at least \(\delta\) measure of full fibers for the limiting label. For each ordinary label choose a full fiber at a generic cut admissible in [3352, §§1–3][B]. The pure-cut/collar proof there yields \(L\ge C\) and its equality classification. That argument needs pure cuts, not the original sufficient area threshold of [3352]. Attainment follows from the strip or cap construction.

The cap geometry, the BV gluing and the flux profiles are inherited from the pinned proofs. The added step is the joint use of the nonnegative slack, excess span occupancy, and nonspan area rather than separate bounds. No external review or priority claim is made.

[F]: https://github.com/blakestone-x/math/blob/8d587825ee438b30d30ea22fa9c4b64a975742e4/Square-Partitions/sharp-universal-cylinder-strip-threshold-1677/flux.md
[J]: https://github.com/blakestone-x/math/blob/ed4073a1bd3b7263440c5c6d1ef8bb8e4cfe039e/Square-Partitions/rectangle-strip-or-cap-absolute-cutoff-3355/theorem.md
[B]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[P]: https://github.com/blakestone-x/math/blob/8d587825ee438b30d30ea22fa9c4b64a975742e4/Square-Partitions/rectangle-strip-or-cap-missing-projection-3354/theorem.md
