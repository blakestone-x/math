# Sharp-exponent linear stability for the diamond-anisotropic rectangle profile (2614)

## Statement

Let \(a,b,\alpha,\beta>0\), \(Q=(0,a)\times(0,b)\), and
\[
 W=\operatorname{conv}\{(\pm\alpha,0),(0,\pm\beta)\},\qquad
 H(\nu)=h_W(\nu)=\max(\alpha|\nu_x|,\beta|\nu_y|),\qquad M=|W|=2\alpha\beta .
\]
For a set \(E\subset Q\) of finite perimeter in \(Q\) with \(0<A=|E|<ab\), put
\[
 \delta=\min(A,ab-A),\quad m=\min(\beta a,\alpha b),\quad
 \delta_*=\frac{m^2}{M}\le\frac{ab}{2},\quad
 P_0=\min(m,\sqrt{M\delta}),\quad \varepsilon=P_H(E;Q)-P_0 .
\]
Here \(P_H(E;Q)=\int_{\partial^*E\cap Q}H(\nu_E)\,d\mathcal H^1\); no wall length is counted. Regard all sets up to area-zero differences.

**Theorem.** For each fixed \(Q,W,A\) as above, there is a finite \(C(Q,W,A)\) such that every such \(E\) has an exact area-\(A\) perimeter minimizer \(F\) with
\[
 |E\triangle F|\le C(Q,W,A)\varepsilon .
 \tag{1}
\]
This holds below, above, and at the transition \(\delta_*\). The compared family includes **all** crystalline graph-strip minimizers, not only coordinate cuts. The exponent one on the deficit in (1) cannot generally be increased, in any of the three regimes. Neither a numerical sharp constant nor uniformity of \(C\) as \(A\) varies across the transition is asserted.

The exact minimizing family used here is that of [2608 v2](https://github.com/blakestone-x/math/blob/e1d08ebd24097c5aafc4b333b3de8330e609dfd8/Square-Partitions/anisotropic-rectangle-bv-profile-2608/README.md), specialized to this \(W\). Work with the smaller phase of area \(\delta\), complementing in \(Q\) back at the end if needed. For \(\delta\le\delta_*\), take the corner triangles obtained by restricting \(rW\), with \(r=2\sqrt{\delta/M}\), to a corner quadrant. For \(\delta\ge\delta_*\), in a cheapest vertical-fiber orientation \(\beta a=m\), the model family consists of bottom or top strips of heights \(f:[0,a]\to[0,b]\) with \(\operatorname{Lip}f\le\beta/\alpha\) and \(\int_0^a f=\delta\). The horizontal analogue is included whenever \(\alpha b=m\), so both are allowed at a weighted tie. At \(\delta=\delta_*\) take the union of the two kinds of models; at half area also include admissible complements. All models have perimeter \(P_0\).

## 1. A whole-plane symmetric diamond lemma

Let \(G\subset\mathbb R^2\) have finite perimeter and finite positive area, invariant modulo null sets under both independent coordinate reflections. Let \(r>0\) make \(|rW|=|G|\), and let
\[
 \gamma=\frac{P_H(G;\mathbb R^2)}{2\sqrt{M|G|}}-1 .
\]
Then
\[
 \frac{|G\triangle rW|}{|G|}\le
 \min\{2,\ 4\gamma+2\gamma^2,\ 2(1+\sqrt2)\gamma\}. \tag{2}
\]
The best global coefficient of \(\gamma\) is \(2(1+\sqrt2)\), and the best asymptotic coefficient as \(\gamma\downarrow0\) is \(4\). The comparison diamond in (2) is fixed at the origin, not optimized over translations.

**Normalization.** Under the invertible linear map
\[
 T(x,y)=(x/\alpha+y/\beta,\ x/\alpha-y/\beta)
\]
the image of \(W\) is \([-1,1]^2\). The image \(U=TG\) is invariant under coordinate swap and simultaneous sign inversion: the original \(y\)-reflection swaps the image coordinates and the product of the two original reflections inverts both signs. Write
\(P_1(U)=\int_{\partial^*U}(|\nu_1|+|\nu_2|)\,d\mathcal H^1\).
The area scale is \(|\det T|=2/(\alpha\beta)\). The BV change-of-variables formula scales \(P_H\) to \(P_1\) by that same factor, since on all normals
\[
 \|T^{-t}\nu\|_1=(|\alpha\nu_x+\beta\nu_y|+|\alpha\nu_x-\beta\nu_y|)/2=H(\nu).
\]
Equivalently the formula follows by testing the transformed distributional gradient and using its normal-vector polar decomposition. Thus with \(s=\sqrt{|U|}\), one has \(\gamma=P_1(U)/(4s)-1\), and \(T(rW)\) is the centered square \(J_s^2\) of side length \(s\).

**Projection and slicing.** Dilate \(U\) about zero so its area is one, preserving \(\gamma\) and the normalized discrepancy, and write \(L=1+\gamma=P_1(U)/4\). The comparison is now the centered unit square \(J_1^2\), where \(J_v\) denotes the centered interval of length \(v\).

Let \(S\subset\mathbb R\) be the essential projection of \(U\) onto the first axis, defined by positive-measure fibers. The other projection equals \(S\) modulo null sets by swap symmetry, and \(S=-S\) modulo null sets. Write \(p=|S|\). Fubini gives \(U\subset S^2\) modulo null sets, and for almost every fiber over \(S\) that fiber itself is contained in \(S\) modulo null sets. Directional BV slicing bounds \(2p\) by either directional variation, so \(p\) is finite. Indeed almost every nonzero fiber has finite measure and is a binary one-dimensional BV function with a finite number of jumps, zero almost everywhere on each tail, hence a positive even number of jumps. Both directional variations are equal, their sum being \(P_1(U)\); thus \(1\le p\le L\) and \(\gamma\ge0\).

Call a nonzero vertical fiber good if it has exactly two jumps, so its occupied set is an interval modulo null sets. Let \(h\) be the width of the bad nonzero fibers. Every bad fiber contributes at least two extra jumps, so \(h\le L-p\), and the good width is at least \(2p-L\). If \(L\ge\sqrt2\), the trivial discrepancy bound 2 already implies all parts of (2). Hence suppose \(1\le L<\sqrt2\). The integrated fiber deficiency \(p-|\text{fiber}|\) over \(S\) is \(p^2-1\). Averaging over the positive-width good family gives a good interval \(I\subset S\) modulo null sets, of length \(\ell\), with
\[
 p-\ell\le\frac{p^2-1}{2p-L},\qquad
 \ell>\frac p2
\]
because \(pL<2\). The averaging remains valid at zero deficit, and can ignore any measure-zero exceptional set of slices; if every remaining deficiency strictly exceeded the bound, their integral would exceed \(p^2-1\).

**Center control and both tails.** The intervals \(I\) and \(-I\) both belong to \(S\) modulo null sets. They overlap in positive measure, since their combined length before overlap is \(2\ell>p\). Their union is a centered interval inside \(S\) modulo null sets. Let \(t\) be the supremum of lengths of such centered intervals, which is at least \(\ell\) and at most \(p\). Choose a countable increasing sequence of admissible lengths tending to \(t\); since these intervals are nested, their union shows \(J_t\subset S\) modulo null sets. Put \(R=S\setminus J_t\), \(u=|R|=p-t\); its two tails have equal measure \(u/2\). Then
\[
 u\le p-\ell\le \frac{p^2-1}{2p-L}\le\frac{L^2-1}{L}.
\]
For the last inequality, the quotient increases on \(p\in[1,L]\), since its derivative has numerator \(2(p^2-pL+1)>0\), as follows also from \(p^2-pL+1=(p-L/2)^2+1-L^2/4\).

If \(t\ge1\), then \(J_1\subset S\) modulo null sets and \(|U\setminus J_1^2|\le p^2-1\le L^2-1\). If \(t<1\), any good interval over \(J_t\) meets at most one of the two tails of \(R\) in positive measure. Otherwise it would contain a centered subinterval of length strictly larger than \(t\) inside \(S\) modulo null sets, contradicting the supremum. Thus for almost every \(x\in J_t\) the fiber's contribution to \(R\) is at most \(u/2\) when good, and at most \(u\) otherwise. The bad width inside \(J_t\) is at most \(h\), so
\[
 X:=|U\cap(J_t\times R)|\le u(t+h)/2.
\]
The contribution to \(R\times J_t\) also equals \(X\) by swap symmetry. Since \(J_t^2\subset J_1^2\), we obtain
\[
 |U\setminus J_1^2|
 \le 2X+|U\cap R^2|
 \le u(t+h)+u^2=u(p+h)\le uL\le L^2-1 .
\]
Equal areas make the symmetric difference twice the outside area. This yields \(4\gamma+2\gamma^2\); for \(\gamma\le\sqrt2-1\) that is at most \(2(1+\sqrt2)\gamma\). Undoing the linear and scalar normalization proves (2).

**Sharpness for the centered plane comparison.** At \(\gamma=\sqrt2-1\), take the union of two axis-aligned squares of side \(1/\sqrt2\), centered at \((2,2)\) and \((-2,-2)\). This area-one set is swap- and inversion-invariant, has \(P_1=4\sqrt2\), and is disjoint from the centered unit square. Its discrepancy is 2, establishing the best global linear coefficient; pullback by \(T\) gives corresponding axis-reflection examples for every diamond.

For the small-deficit coefficient, take an axis-aligned square centered at zero of side \(L=1+\gamma\), and remove four equal corner triangles of leg \(v=\sqrt{(L^2-1)/2}\). For \(1<L<\sqrt2\) one has \(v<L/2\), so the clipped corners are disjoint. The clipped figure has area one and \(P_1=4L\) because each removed pair of perpendicular segments is replaced by a diagonal with the same \(\ell_1\) length. The larger square's area outside \(J_1^2\) is \(L^2-1\). At each corner the removed outside area is at most \(\gamma v\), because outside \(J_1^2\) that corner triangle lies in the union of two strips of width \(\gamma/2\) and respective extent at most \(v\). Thus its remaining outside area is at least \(L^2-1-4\gamma v\). Doubling and dividing by \(\gamma\) tends to 4 as \(\gamma\) decreases to zero; the upper bound in (2) has the same limit. These plane sharp coefficients do not assert best constants for the rectangle.

## 2. The rectangle: linear corner estimate

The estimate is first derived for the smaller phase \(E\) of area \(\delta\). Suppose either \(\delta<\delta_*\) and \(\varepsilon<m-\sqrt{M\delta}\), or \(\delta=\delta_*\) and both constant-fiber families (vertical and horizontal fibers whose characteristic function is constant almost everywhere) have positive measure. Also impose, when \(\delta<ab/2\),
\[
 \varepsilon<\sqrt{M(ab-\delta)}-\sqrt{M\delta}.
 \tag{4}
\]
Then some matching corner model \(F\), or its complement at half area, satisfies
\[
 \frac{|E\triangle F|}{\delta}\le
 12\rho^2+\min\{2(1+\sqrt2)\rho,\ 4\rho+2\rho^2\},
 \qquad \rho=\frac{\varepsilon}{\sqrt{M\delta}} . \tag{5}
\]

Here is the precise reduction, using the slicing and zero-trace reflection steps of publicly pinned [2611, §§1–2](https://github.com/blakestone-x/math/blob/c38e8640c47719e51f6db5dd87420f9787e2a7f7/Square-Partitions/anisotropic-rectangle-stability-2611/README.md). If \(P<P_0+(m-\sqrt{M\delta})=m\) in the strict lower regime, each direction has a positive-measure constant-fiber family by slicing. The two families have the same binary phase by Fubini. Choose interior good constant-fiber cuts in both directions; the phase opposite to the cuts splits among four open corner boxes, of areas \(\mu_i\). The fourfold reflection of each box phase about its pair of outer walls has area \(4\mu_i\) and full \(H\)-perimeter four times that box's open relative perimeter. The cuts have zero inside trace for this phase, and the two reflected traces agree on each reflection seam, which is why no extra perimeter occurs. These facts and whole-plane Wulff give \(P\ge\sqrt M\sum_i\sqrt{\mu_i}\). By (4) the chosen phase is the smaller one, unless both are equal, when either is allowed.

Write \(\mu=\max\mu_i\ge\delta/4\), \(q=\delta-\mu\). The fragmentation inequality gives
\[
 \rho\sqrt{\delta}\ge\sqrt{\delta-q}+\sqrt q-\sqrt\delta
 \ge(1-1/\sqrt3)\sqrt q,\qquad q\le6\delta\rho^2.
\]
Indeed \(\sqrt\delta-\sqrt{\delta-q}=q/(\sqrt\delta+\sqrt\mu)
\le\sqrt q/\sqrt3\) because \(q\le3\delta/4,\ \mu\ge\delta/4\), and \((1-1/\sqrt3)^2>1/6\).

Move the largest box's outer corner to the origin (reflecting the coordinate signs as needed). Reflect this piece to \(G\) in (2), with area \(4\mu\). Its full absolute deficit is at most \(4\varepsilon\), as each other box deficit is nonnegative and so is the fragmentation penalty. Therefore \(\gamma\le\varepsilon/\sqrt{M\mu}\). Dividing (2) by four gives at most \(\mu\min(2(1+\sqrt2)\gamma,4\gamma+2\gamma^2)\) for the discrepancy between the largest box piece and the area-\(\mu\) corner model in their common quadrant, extended by zero as sets in the quadrant. The inequalities \(\mu\gamma\le\varepsilon\sqrt{\delta/M}=\delta\rho\) and \(\mu\gamma^2\le\varepsilon^2/M=\delta\rho^2\) give the two bounds in (5). Both smaller and area-\(\delta\) corner models fit in \(Q\) by the 2608 profile; the smaller one need not fit in the smaller cut box for this comparison. Add \(q\) for discarding the other pieces and another \(q\) for growing the model through nested corner triangles. This yields (5), using complementation if the half-area cut phase required it.

## 3. The other branches and all deficits

For \(\delta\ge\delta_*\), use the graph estimates of publicly pinned [2611, §3 and §4](https://github.com/blakestone-x/math/blob/c38e8640c47719e51f6db5dd87420f9787e2a7f7/Square-Partitions/anisotropic-rectangle-stability-2611/README.md). Their hypotheses and constants specialize as follows. Assume \(\varepsilon<m\) and, if the weighted orientation costs differ, \(\varepsilon<|\beta a-\alpha b|\). If \(\delta>\delta_*\), also assume \(\varepsilon<\sqrt{M\delta}-m\); these conditions force an absent constant-fiber family, in a cheapest orientation. If \(\delta=\delta_*\), we are now in the branch with at least one absent constant-fiber family, since the other branch was handled in §2.

For an absent vertical family, \(\beta a=m\), the flat slope cap in 2611 is \(\lambda=\beta/\alpha\), and \(\Delta=\delta-\lambda a^2/2=\delta-\delta_*\). There is an exact identity \(D=\varepsilon/\alpha\) for their fiber-error budget: if \(B=\int_0^a(N_v-1)\) for vertical interior jump counts \(N_v\), and \(Z=\int (|\nu_x|-\lambda|\nu_y|)_+\,d\mathcal H^1\) on the relative reduced boundary, then
\[
 \varepsilon=\beta B+\alpha Z=\alpha(\lambda B+Z)=\alpha D .
\]
If \(\Delta>0\) and \(D<\Delta/(2a)\), the area-matched graph error bound is \(2(aD+b\varepsilon/\beta)\). If \(\Delta=0\), impose \(0<D<\lambda a/32\) and, when \(\delta<ab/2\), \(3aD<ab-2\delta\). Then either the same graph error bound holds or an admissible area-\(\delta\) corner model has error at most \((18a+17b/\lambda)D\). At \(D=0\) it is already an exact model. The horizontal case interchanges the axes and their weights.

These are linear bounds on the full near-optimal range at any fixed \(Q,W,\delta\), because the admissible gap thresholds just listed are positive in their respective cases. At the transition there is no requirement of a positive \(\Delta\); its separate zero-gap branch above covers this case, as does (5) when both constant families occur. To get (1) for all deficits, choose a positive cutoff no larger than \(P_0\) and all positive active cutoffs of each relevant branch, taking the minimum over the two orientations if both are cheapest. Under that cutoff, (5) is bounded by \(18\rho\) using \(\rho<1\), and the other bounds are visibly linear. For \(\varepsilon\) at or above the cutoff, \(2\delta\) bounds the area-matched discrepancy from any permitted model after working in the smaller phase. This proves the stated finite constant without claiming control as a strict-branch gap shrinks to zero.

## 4. Optimality of the exponent in each regime

**Below transition.** Take \(\alpha=\beta=1\), \(Q=(0,2)^2\), and \(\delta=1/2\), so \(\delta_*=2\). Clip four equal corner triangles of leg \(t\) from \([-1,1]^2\) in the \(T\)-coordinates; take \(0<t\le1/4\). Its \(P_1\) is still eight, since the removed boundary segments have combined \(P_1\)-length \(2t\) per corner and each replacing diagonal has the same length. Restore area 4 by the dilation \(s_t=(1-t^2/2)^{-1/2}\); call the result \(K_t\). Its normalized deficit is \(s_t-1\), bounded between \(t^2/4\) and \(t^2\) for the stated range. The inequalities follow from convexity of \(u\mapsto(1-u)^{-1/2}\) and \((1+t^2)^2(1-t^2/2)\ge1\). Since \(K_t\subset\{|u|+|v|\le s_t(2-t)\}\) and
\[
 s_t(2-t)\le 2-t+2t^2\le2-t/2 ,
\]
at least a triangle of leg \(t/2\) at each original corner remains missing. Equal area then gives \(|K_t\triangle[-1,1]^2|\ge t^2\). The discrepancy is at most \(4t^2\): clipping removes \(2t^2\), and the area-restoring dilation increases the nested clipped set by \(2t^2\).

Pull \(K_t\) back by \(T\). The result is convex, unconditional under both original coordinate reflections, and lies in \([-s_t,s_t]^2\). Restrict to \(x,y>0\) to obtain the phase \(E_t\) at the southwest corner of \(Q\), with no contact with the opposite walls. Its area is fixed at \(\delta=1/2\), because the pullback scales area by \(1/2\) and the quadrant takes a quarter. The relative perimeter is a quarter of the full anisotropic perimeter: the full polygon's boundary meets the axes only at isolated points, and the opposite walls are not reached. Thus \(P_H(E_t;Q)=s_t\) and \(\varepsilon=s_t-1\). With the same-area southwest triangle \(F_0\) the discrepancy is \( |K_t\triangle[-1,1]^2|/8\), bounded below by \(t^2/8\). The other three admissible exact corner models have strictly positive distance from \(F_0\), so by the triangle inequality they stay a positive distance away for small \(t\). In particular the infimum over every exact minimizer is of order \(t^2\), not a smaller order.

**Above transition.** Take \(\alpha=\beta=1\), \(Q=(0,1)\times(0,2)\), \(\delta=3/4>\delta_*=1/2\). Use bottom heights \(h_t(x)=3/4+(1+t)(x-1/2)\) with \(0<t\le1/4\). They have unchanged area; their graph integrand is \(\max(1,|h_t'|)\), and the deficit is \(t\). For every minimizing bottom height \(h\) of Lipschitz constant at most one, \(e=h_t-h\) satisfies \(e(x')-e(x)\ge t(x'-x)\) for \(x<x'\). Pairing the two points \(x,x+1/2\) for \(0\le x\le1/2\) gives \(\int|h_t-h|\ge t/4\). A top interval of any length differs from the bottom fiber of height \(h_t\) by at least \(\min(h_t,2-h_t)\ge1/8\) in one-dimensional measure: for disjoint intervals the difference is at least \(h_t\), and for intersecting ones it is at least \(2-h_t\). Thus top strips stay a fixed positive distance away; horizontal orientation is not cheapest. Comparison with the original height \(h_0\) shows the infimum distance is also \(O(t)\).

**At transition.** Keep the same rectangle, but set \(\delta=1/2\) and
\[
 h_t(x)=1/2+(1+t)\max(-1/4,\min(1/4,x-1/2)).
\]
This is flat off \([1/4,3/4]\), with unchanged mean \(1/2\). Its deficit is \(t/2\). Pair \(x,x+1/4\) for \(x\in[1/4,1/2]\) within the slope-\((1+t)\) interval to get distance at least \(t/16\) from any minimizing bottom graph. The preceding fiber argument keeps the top models a fixed positive distance away. The four fixed area-\(1/2\) corner triangles are each at positive symmetric-difference distance from the bottom base model \(h_0\): the southern triangles have height \(x\) or \(1-x\), while northern triangles are top models; hence the distance to this finite collection stays positive as \(t\to0\). Comparison with \(h_0\) gives the matching \(O(t)\) upper bound on the infimum.

In each example, a positive lower bound on distance divided by \(\varepsilon\) as \(\varepsilon\to0\) rules out a general rate \(\varepsilon^{1+\eta}\) for any fixed \(\eta>0\).

## Literature and limits

This note adds the symmetric linear estimate (2), its quantitative corner application, and the sharp-exponent examples. The essential-centered-interval enhancement and the sharp global and asymptotic centered-plane examples were independently derived by the Residue research lane and consolidated into this proof. The graph bounds are explicitly imported from public 2611, and the equality family from public 2608 v2. There are no private proof dependencies and no computational inputs. This is not a ten-cell partition result.

[B. Kloeckner, \(\ell_1\) Minkowski plane, Theorem 1.1 and Proposition 1.2](https://arxiv.org/abs/0907.4945v1) proves quantitative square stability for Jordan domains with a square-root asymmetry rate sharp in the unsymmetrized class; equal projection widths avoid the rectangle aspect-ratio mode. [M. Barchiesi, cube Wulff stability](https://cvgmt.sns.it/paper/8281/) gives unrestricted finite-perimeter square-root asymmetry with optimal dimensional order in the constant. The common-projection argument above restricts the symmetries instead; it makes no unrestricted linear claim. [Bonacini–Fiorini, arXiv:2609.06584v2](https://arxiv.org/abs/2609.06584v2) describes planar periodic Wulff phases and their exact minimizers; it is relevant qualitative context, not a quantitative assumption here. Literature checked 2026-12-14; no priority or external review claim.
