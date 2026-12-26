# Exact one-dimensional Rio constants

Independent verification, extensions and prior-art check, 26 December 2026

## Findings

The proposed constant \(K(1,k)^k=4^{k-1}(k-1)!\) for integer \(k\ge1\) passes my independent derivation. The inequality is strict for distinct admissible laws when \(k>1\). The case \(k=2\), including strictness, is known in every dimension. Rio's 2009 upper bound already takes this value for \(k=3\). Sharpness of that bound and the general formula need separate credit and priority checking.

I obtain more generally an exact variational formula on a single interval for every real \(p>1\), with strict inequality for distinct laws. It gives sharp costs \(2p\) for \(1<p\le2\) and \((p-1)2^{p+1}\) for \(2<p\le3\), matching the upper constants in Rio (2009). I give the integer proof first, then the noninteger argument for adversarial checking. These are mathematical derivations, not an assertion of priority.

## Notation and transport intervals

Throughout, \(W_p\) uses the root, and \(\zeta_p\) is the homogeneous one-dimensional Zolotarev metric defined by \([f^{(m)}]_\alpha\le1\), \(m=\lceil p\rceil-1,\ \alpha=p-m\). Assume finite \(p\)-moments and matching moments through \(m\). Write \(K(1,p)^p=\sup W_p^p/\zeta_p\) on distinct laws.

Take the increasing quantile coupling \(X(u),Y(u)\) on \((0,1)\). Restrict to the full-measure set where both monotone functions are continuous. Consider the union of the open intervals joining each pair of distinct values. Intervals in opposite directions have disjoint interiors by monotonicity. Thus each connected component of the union has one direction. Up to null sets, the cumulative signed mass \(H(x)=(\mu-\nu)((-\infty,x])\) is the signed amount crossing \(x\), of constant sign in each component. The union cannot be the whole line since that would give nontrivial transport all in one direction in spite of matching means. A test with derivative of the appropriate sign on each component gives a lower bound on \(\zeta_p\) by integrating its increments along these paths.

## Integer orders

For \(k=1\) this is ordinary Kantorovich–Rubinstein duality. Suppose \(k\ge2\). Consider the knots \(0=t_0<t_1<\cdots<t_k=1\) with \(t_j=(1-\cos(j\pi/k))/2\). Let \(F\) be the distribution function of \(\sum_i V_i t_i\) for \(V\) uniform on the standard simplex of dimension \(k\). By the elementary divided difference formula,
\[
                  F(t)=\sum_{i=0}^k
                    \frac{(t-t_i)_+^k}{\prod_{j\ne i}(t_j-t_i)} .
 \tag{1}
\]
Indeed apply the integral formula for a divided difference to \(z\mapsto(t-z)_+^k\), whose \(k\)-th derivative is \((-1)^k k!\mathbf1_{z<t}\) almost everywhere. Smooth approximation justifies use of this piecewise polynomial. The coefficients are alternating with absolute values \(4^{k-1}/k\) at the two endpoints and twice that at the interior knots, as follows by differentiating the nodal polynomial proportional to \(t(t-1)U_{k-1}(2t-1)\). Thus
\[
 A_k=4^{k-1}(k-1)!,\qquad F^{(k)}=A_k(-1)^i\quad(t_i<t<t_{i+1}).
\]
The function is \(C^{k-1,1}\), with derivatives through order \(k-1\) of positive order zero at the endpoints.

For any \([x,y]\subset[0,1]\) of length \(l>0\), \(F(y)-F(x)\ge l^k\). For \(l<1\) choose a point \(v\) of the simplex projecting to \(x/(1-l)\). The region projecting into \([x,y]\) contains the simplex shrunk by \(l\) about \(v\), of relative volume \(l^k\). This is strict for \(k\ge2,\ 0<l<1\). To see strictness choose \(v\) on the edge through the vertices 0 and \(k\). For a coordinate \(i\) with \(v_i>0\), if the opposite face admits an interior projected value in \((x,y)\), the projecting region also contains points with coordinate less than \((1-l)v_i\), outside the shrunken simplex. If \(x>0\) and \(y<1\), both 0 and \(k\) coordinates of \(v\) are positive, and the opposite faces have projected ranges \([t_1,1]\) and \([0,t_{k-1}]\) whose union is the whole interval. For \(x=0\), points of the form \((1-a)e_0+a e_1\) with \(l<a<\min(1,l/t_1)\) project into \((0,l)\) and are outside the copy. A relative neighborhood has positive full volume. Reflect for \(y=1\).

On each bounded transport interval \((a,b)\), let \(f'\) be the derivative of \((b-a)^k F((t-a)/(b-a))/A_k\), multiplied by the sign giving positive increments. On a half-line use the derivative with magnitude \(\operatorname{dist}(t,\partial I)^{k-1}/(k-1)!\). Use zero off those intervals. These derivatives glue to a \(C^{k-2,1}\) function because all jets through \(k-2\) vanish at finite endpoints and the last derivative is 1-Lipschitz separately and across intervals. The same conclusion holds at accumulation points by the bounds from the nearest endpoint. Integrate once. Every transport chord contributes at least its length to power \(k\) divided by \(A_k\), strictly more on a proper subinterval or a half-line. Thus \(W_k^k\le A_k\zeta_k\).

For sharpness put \(n=k-1\) and
\[
               P(t)=\frac{U_n(2t-1)}{4^n n!}.
\]
This has \(P^{(k-1)}=1\) and \(\int_0^1|P|=1/A_k\) by \(U_n(\cos t)\sin t=\sin((n+1)t)\). Take a smooth cutoff equal to one on \([0,1]\) and vanishing outside \([-\epsilon,1+\epsilon]\), and denote its product with \(P\) by \(P_\epsilon\). The signed measure \(P_\epsilon^{(k)}(t)\,dt\) kills all moments below \(k\). In the gap \((0,1)\) its cumulative mass is one and neither Jordan part has mass. Thus every coupling of the two equal-mass parts transports at least one unit across the full gap. Its smooth discrepancy is at most \(\int|P_\epsilon|\) by integration by parts. Normalization divides the transportation cost and the discrepancy by the same mass. Let \(\epsilon\downarrow0\).

For strictness put
\[
            R_j(x)=\int (x-u)_+^j/j!\ d(\mu-\nu)(u),\qquad R_0=H ,
\]
where degree zero denotes the indicator with the above endpoint convention. Then \(\zeta_k=\int|R_{k-1}|\). Indeed subtract Taylor jets at zero and integrate the remainder by Fubini. On the positive half-line one may replace the left integral by \((-1)^{j+1}\int (u-x)_+^j/j!\,d(\mu-\nu)(u)\) by moment matching, giving absolute integrability. Any measurable sign for the \(k\)-th derivative has a \(C^{k-1,1}\) primitive. Equality in the transport estimate first forces every nonzero chord almost surely to span a whole bounded transport interval. Thus \(H\) is a nonzero constant of absolute value \(a_I\) on each such interval \(I\), the mass of the paths spanning it. All components have positive mass by continuity in the quantile parameter at the retained chords. Equality in the smooth estimate forces \(f^{(k)}\) to have the sign of \(R_{k-1}\) up to a global sign wherever the latter is nonzero. In particular \(R_{k-1}\), a polynomial on each interval with \((k-1)\)-st derivative \(H\), must change sign at all \(k-1\) interior knots. It is therefore a nonzero multiple of the rescaled \(U_{k-1}\), with equal nonzero absolute values at both endpoints. The continuous \(R_{k-1}\) cannot have a nonzero value at the boundary of such an interval without a neighboring interval sharing that endpoint. Otherwise a neighborhood on the other side would have a positive-measure complement of the transport union, where \(f^{(k)}=0\) almost everywhere, or would contain an entire transport interval with a sign change of \(R_{k-1}\) arbitrarily close to the endpoint. Both contradict continuity and saturation. This forces an infinite chain carrying the same nonzero endpoint magnitude. Yet \(R_{k-1}\to0\) at infinity and every bounded accumulation point of endpoints is also a limit of interior zeroes. This proves strictness.

## Fractional orders, proposed exact reduction

Suppose now \(p=m+\alpha\) with integer \(m\ge1,\ 0<\alpha<1\). Put \(n=m-1,\ c=2^{\alpha-1}\), \(d(t)=\min(t,1-t)\) on \([0,1]\). Let
\[
 \mathcal H=\{w:[w]_\alpha\le1,\ |w(t)|\le c\,d(t)^\alpha\},
\qquad
 B_p=\max_{\substack{w\in\mathcal H\\ \int_0^1 t^j w=0\ (0\le j<n)}}
              \int_0^1\frac{(1-t)^n}{n!}w(t)\,dt.
 \tag{2}
\]
I obtain \(K(1,p)^p=1/B_p\). The following details matter for avoiding an assumption about the shape of an extremizing profile.

### Extremal profile and all subintervals

The feasible set is compact in \(C[0,1]\) and \(B_p>0\), for example by taking a sufficiently small \(n\)-th derivative of a smooth positive interior bump. There is a polynomial \(Q\) with leading coefficient \((-1)^n/n!\) for which an extremizer \(w\) maximizes \(\int Qw\) over \(\mathcal H\) without the moment conditions and the maximum is \(B_p\). This follows from a supporting hyperplane to the convex moment image. Zero lies in the interior of the first \(n\) coordinates by independent small interior bump perturbations, so the supporting coefficient of the last coordinate at its constrained maximum is nonzero. We can arrange
\[
             Q(1-t)=(-1)^n Q(t),\qquad w(1-t)=(-1)^n w(t).
\]
For the polynomial, average a dual minimizer with its signed reflection using convexity. For the function average a feasible maximizer with its signed reflection using the moment constraints. Every primal and dual optimizer pair has the same integral \(B_p\).

On each sign interval \(I\) of \(Q\) with positive sign, \(w\) is the pointwise largest extension from the complement allowed by the constraints. Explicitly,
\[
 w(t)=\min\{c\,d(t)^\alpha,\ \inf_{y\notin I}(w(y)+|t-y|^\alpha)\},\quad t\in I.
 \tag{3}
\]
Use open intervals with endpoints 0 and 1 included in the exterior. Isolated zeros of \(Q\) without sign change do not split an interval. The right side preserves Hölder continuity because the metric is \(|t-y|^\alpha\), agrees outside the interval, and is everywhere at least the old \(w\). Any strict increase inside contradicts optimality. For negative sign use (3) on \(-w\). Thus \(w\) is concave on each positive interval and convex on each negative one. It is absolutely continuous on the whole by continuity and finitely many such intervals.

Each positive component of \(w\) meets a positive sign interval of \(Q\). Otherwise it lies in a convex piece with zero endpoints and cannot be positive. Two different positive components cannot meet the same positive interval by concavity. Likewise for negative components. The vanishing moments require at least \(n\) sign changes, since fewer would allow a polynomial of degree less than \(n\) with the same sign wherever \(w\ne0\). Consequently there are exactly \(n+1\) components and \(n+1\) sign intervals of \(Q\), alternating and matched in order. In particular the first interval is positive by the leading sign of \(Q\). Each positive interval has a positive value, each negative interval a negative value.

Define \(F\) by \(F^{(m)}=w\) with zero initial jet through \(m-1\). Then \(F(1)=B_p\) and \(F^{(j)}\) vanishes at both endpoints for \(1\le j\le m\). Also \(F'\) is symmetric by reflection. For \(m\ge2\), \(F''\) has at most one sign change, since every integration producing a function zero at both endpoints removes at least one sign change. This last assertion follows by taking alternating nonzero values in increasing order and including both zero endpoints, then using the signed integrals of the derivative on the consecutive subintervals. Hence \(F'\) is nonnegative and unimodal by its zero endpoints and positive integral. For \(m=1\), \(F'=w=c d^\alpha\) has the same properties.

It remains to show \(F(t)\ge t^p B_p\), strictly for \(0<t<1\). Put \(G(t)=tF'(t)-pF(t)\). Its \(m\)-th derivative almost everywhere is
\[
                         t w'(t)-\alpha w(t).
 \tag{4}
\]
I claim (4) has at most \(n\) sign changes. On a positive \(Q\)-interval, where \(w\) is concave, (4) is nonnegative on the increasing branch and nonpositive on the decreasing branch. The decreasing case when \(w\ge0\) and the increasing case when \(w\le0\) are immediate. On a decreasing negative tail there is a positive value earlier in the same interval, so concavity gives \(t w'(t)\le w(t)\). A horizontal tangent is at a positive maximum. For a differentiable point with \(w>0,\ w'>0\), inspect (3). The increasing branch of the cap gives zero in (4). Otherwise an active point \(y<t\) gives
\[
          t w'(t)-\alpha w(t)=\alpha\big(y(t-y)^{\alpha-1}-w(y)\big).
\]
If \(w(y)\le0\) this suffices. If \(w(y)>0\), equality at \(y\) forces \(w\ge w(y)>0\) throughout \([y,t]\), by the Hölder constraint from \(t\). Thus \(y\) belongs to the closure of the immediately preceding negative \(Q\)-interval, which must have a negative value earlier than \(y\). Convexity on this preceding interval gives \(w(y)\le y w'_-(y)\). The active contact and the Hölder constraint from \(t\) give \(w'_-(y)\le\alpha(t-y)^{\alpha-1}\), as desired. The case of a negative \(Q\)-interval follows by replacing \(w\) by \(-w\).

The resulting sign pattern on successive intervals is a subsequence of \(+,-\,;\ -,+\,;\ +,-\,;\ \ldots\). On the first interval the initial positive sign is absent, since an increasing contact can only be the cap or \(y=0\), and then (4) vanishes. Thus at most \(n\) sign changes occur. Since \(G^{(j)}\) vanishes at both endpoints for \(1\le j\le m-1\), repeated integration shows \(G'\) has a single weak sign. Its integral is \(-pB_p\), so \(G\) decreases from zero to \(-pB_p\). Therefore \(F(t)/t^p\) is nonincreasing and strictly decreasing near one. This proves the strict inequality for every proper prefix. Symmetry and unimodality of \(F'\) imply the least increment over an interval of given length occurs at an endpoint. Consequently
\[
                     F(v)-F(u)\ge B_p(v-u)^p
\]
with strictness for every positive length less than one.

### Transfer to arbitrary laws and strictness

On each bounded transport interval of length \(L\), prescribe \(f'\) to be \(L^{p-1} F'((x-a)/L)\) times the sign of \(H\). Use zero elsewhere except half-lines, on which take the corresponding sign times \(c\,\Gamma(1+\alpha)\operatorname{dist}(x,\partial I)^{p-1}/\Gamma(p)\). The desired absolute integral can use either common sign convention. On each piece the \(m\)-th derivative has seminorm at most one and vanishes at finite endpoints. For points on different pieces the endpoint cap and \(c(u^\alpha+v^\alpha)\le(u+v)^\alpha\) prove the global bound. Lower derivatives glue by their endpoint estimates. The half-line increment constant \(c\Gamma(1+\alpha)/\Gamma(1+p)\) strictly exceeds \(B_p\), by comparing the integral in (2) with \(w(t)=ct^\alpha\). This proves the upper bound \(W_p^p\le\zeta_p/B_p\).

If equality holds, all chords again span full bounded intervals. In particular \(H\) is constant of nonzero magnitude \(a_I\) in each, and \(\sum_I a_I\le1\). Let \(R_n\) be as in the integer proof. It is integrable with weight \(1+|x|^\alpha\) by cancellation on each tail, and has integral zero by the moment of order \(m\). Fubini applied to the Taylor remainder shows \(\zeta_p\) is the supremum of \(|\int h R_n|\) over all functions 1-Lipschitz for the metric \(|x-y|^\alpha\). This uses \(h=f^{(m)}\), for which arbitrary such \(h\) have an \(m\)-fold primitive. By Kantorovich–Rubinstein duality an optimal coupling of the Jordan parts of \(R_n\,dx\) must saturate \(|h(x)-h(y)|=|x-y|^\alpha\) almost everywhere for the chosen glued test, since equality holds.

Near each endpoint, (3) forces \(w(t)=ct^\alpha\) near zero and its signed reflection near one. Indeed all active points other than zero in the exterior of the first interval are bounded away from zero, and \(w(y)+y^\alpha\ge(1-c)y^\alpha>0\) there. For points sufficiently close to the endpoint no tight partner can be found inside the same interval. On the small endpoint piece this is because the Hölder constant is at most \(c<1\), and for the remaining points the endpoint cap gives strict slack uniformly as the first point tends to the endpoint. Outside this interval, saturation is possible only at the point reflected across a shared endpoint in a neighboring interval, by equality in the strict concavity estimate \(c(u^\alpha+v^\alpha)\le(u+v)^\alpha\). A point where the glued derivative vanishes outside all intervals cannot be tight. Each endpoint strip has nonzero mass in total variation since \(R_n\) there is a nonzero polynomial of degree \(n\), with \(n\)-th derivative \(H\). Hence the adjacent interval must exist. Applying the same uniqueness from both sides on sufficiently small strips forces the densities of the two Jordan parts there to correspond by reflection. The two polynomials are negatives under reflection, so their leading derivatives have equal absolute values. This requires \(a_I\) equal through an infinite chain, impossible since the masses sum to at most one. This proves strictness.

### Sharpness of the formula

Use the dual polynomial \(Q\) in (2). Put \(\eta=(-1)^m\) so that \(Q(1-t)=-\eta Q(t)\). On \(N\) consecutive unit intervals, \(N\) even, use \(\eta^j Q(t)\) on cell \(j\), \(0\le t\le1\). Smoothly cut off each polynomial just beyond its cell by a symmetric cutoff supported on \([-\epsilon,1+\epsilon]\), moving the \(j\)-th left endpoint to \(j(1+3\epsilon)\). Denote this sum of disjoint smooth pieces by \(R\). It has integral zero by antisymmetry on individual cells for even \(m\), or by cancellation of consecutive cells for odd \(m\). The signed measure \(R^{(m)}\,dx\) kills the moments through \(m\). On each cell interior it vanishes and its cumulative mass is \(\eta^j Q^{(n)}\), of absolute value one. The transportation cost between its two Jordan parts is at least \(N\). In fact any coupling must transfer at least one unit across each gap. A chord spanning several gaps has cost at least their number. Dividing by the common total mass normalizes the laws without changing the ratio.

For fixed \(N\) and \(\epsilon\downarrow0\), the smooth discrepancy divided by \(N\) tends to the supremum over \([h]_\alpha\le1\) of
\[
     \int_0^1 Q(t)\,W_N(t)\,dt,\qquad
     W_N(t)=N^{-1}\sum_{j=0}^{N-1}\eta^j h(j+t).
\]
This follows by integration by parts and by normalizing \(h(0)=0\), which bounds \(h\) uniformly on the fixed compact region and controls small shifts uniformly. Replace \(W_N\) by \((W_N(t)-\eta W_N(1-t))/2\), preserving the integral. Its Hölder seminorm is at most one. Reindexing the reflected sum to compare \(h(j+t)\) with \(h(j-t)\) shows its absolute value is at most \(ct^\alpha+O(N^{\alpha-1})\), with only two end terms left over. The signed symmetry gives the analogous bound at one. By compactness all uniform limits lie in \(\mathcal H\). Thus the limsup of the normalized discrepancy is at most \(\max_{\mathcal H}\int Qw=B_p\). Letting \(N\to\infty\) proves sharpness.

### Two explicit fractional ranges

If \(1<p<2\), \(m=1\), (2) is maximized by \(w=c d^\alpha\), with integral \(1/(2p)\). For \(2<p<3\), \(m=2\), the antisymmetric maximizer is \(c\,\operatorname{sign}(1/2-t)\operatorname{dist}(t,\{0,1/2,1\})^\alpha\). Indeed antisymmetry and Hölder continuity give the cap at \(1/2\) by reflecting, and this pointwise maximal function on the first half is admissible by the same two-sided cap estimate. The weighted integral is \(1/((p-1)2^{p+1})\). Together with the integer proof this supplies matching sharpness and strictness for both low-order upper constants stated in Rio (2009).

## Literature and priority limits

* E. Rio, [Distances minimales et distances idéales](https://doi.org/10.1016/S0764-4442(98)80074-8), *C. R. Acad. Sci. Paris Sér. I Math.* 326 (1998), 1127–1130. Full text was unavailable here. It is important to cite the corrected primary source. On p. 803 of [Upper bounds for minimal distances in the central limit theorem](https://doi.org/10.1214/08-AIHP187), *Ann. Inst. Henri Poincaré Probab. Stat.* 45 (2009), 802–817, Rio says the 1998 proof was incorrect. In the [full text](https://www.numdam.org/item/AIHPB_2009__45_3_802_0.pdf), Definition 3.1 uses precisely the homogeneous seminorm above. Theorem 3.1, p. 806, gives the upper constants \(2p\) on \((1,2]\) and \((p-1)2^{p+1}\) on \((2,3]\). This includes the values 4 and 32. Proposition 3.1 and Remark 3.1 give a rooted upper bound \(\pi e^{-1/2}p\) for integers \(p\ge4\). See also (3.6a–c), (3.7a–b) and (3.11) for the earlier power, sine and gluing constructions. I found no proof there of best constants or strictness on the low-order ranges. The new integer formula would give rooted asymptotic \((4/e)p\).
* N. Belili and H. Heinich, [Distances de Wasserstein et de Zolotarev](https://doi.org/10.1016/S0764-4442(00)00274-3), 2000, is cited in this literature in connection with qualitative topology. I could check the record and citations, not the full text. E. Mariucci and M. Reiß, [Wasserstein and total variation distance between marginals of Lévy processes](https://arxiv.org/abs/1710.02715), Theorem 3, quote the one-dimensional Rio inequality with unspecified constant.
* S. G. Bobkov, [Zolotarev-type distances](https://www-users.cse.umn.edu/~bobko001/preprints/Zolotarev-type.distances.2.pdf), Theorem 1.3, gives \(W_p^p\le2(8p)^p\zeta_p^{(s)}\) on an interval of length \(s\), using a modified test norm. Definition 6.1, Lemma 6.2 and Proposition 7.3 isolate the endpoint-flat increasing profile problem, with \(c\ge(8p)^{-p}\) attainable and \(c\le\Gamma(1+\alpha)/\Gamma(1+p)\) necessary. The spline \(F/A_k\) solves that profile problem for integer orders, interpreting (6.2) with the ordinary two-sided Hölder seminorm as in the discussion after it. Indeed \(h(1)=(-1)^{k-1}\int P h^{(k)}\) for every such profile by the zero jets, hence \(c\le h(1)\le1/A_k\). The fractional cap in (2) is stronger than the two-sided seminorm bound on a single interval. Optimality in the larger single-interval class would require a separate argument. On compact supports the glued tests above have the derivative bounds \(\|f^{(j)}\|_\infty\le s^{p-j}\) directly by integrating from endpoints and thus give the sharp transport constants also for the corresponding modified metric. The compact gap examples prove sharpness there by rescaling and monotonicity of the test classes.
* K. Bołbotowski and G. Bouchitté, [Sharp inequalities between Zolotarev and Wasserstein distances in \(\mathcal P_2(\mathbb R^d)\)](https://doi.org/10.1007/s00440-026-01527-4), [preprint](https://arxiv.org/abs/2511.00232), Theorem 3.1, proves the sharp constant 4 **and strictness** in every dimension at \(p=2\). S. G. Bobkov and M. Ledoux, [Fourier analytic bounds for Zolotarev distances, and applications to empirical measures](https://doi.org/10.1007/978-3-032-06057-0_9), [author text](https://www-users.cse.umn.edu/~bobko001/preprints/Fourier.for.Zolotarev-type.distance.5.pdf), (1.2) and pp. 2–3, discuss the linear rooted growth upper bound on the line.
* The ingredients from approximation theory are classical. C. de Boor, [Divided Differences](https://arxiv.org/abs/math/0502036), pp. 62–64, especially (52), gives the Peano B-spline and Genocchi–Hermite representations used in (1). The second-kind Chebyshev polynomial gives the classical \(L^1\) monic extremal. A short proof is that \(\operatorname{sgn}U_n(2t-1)\) integrates to zero against every polynomial of degree below \(n\), by \(2t-1=\cos\theta\) and orthogonality of \(\operatorname{sgn}\sin((n+1)\theta)\) to sines of frequencies \(1,\ldots,n\). Test a monic polynomial against this sign to obtain the lower bound. Relevant classical perfect spline literature includes S. D. Fisher and J. W. Jerome, [Perfect spline solutions to \(L^\infty\) extremal problems](https://doi.org/10.1016/0021-9045(74)90060-4), and D. E. McClure, [Perfect spline solutions of \(L^\infty\) extremal problems by control methods](https://doi.org/10.1016/0021-9045(75)90105-7), checked at record level. Neither the spline shape nor the displacement extremum with endpoint jets alone should be presented as new.

I searched arXiv metadata and Crossref in English and French for minimal versus ideal distance, optimal comparison constants, smooth transport metrics, exact Wasserstein–Zolotarev inequalities, spline and integrator control extremals, monic Chebyshev \(L^1\) approximation and simplex projections, and checked the primary texts above where accessible. I found no statement of the general sharp transport constant, no proof of the general fractional reduction and no other proof of low-order sharpness outside \(p=1,2\). This does not rule out earlier work in citation chains, inaccessible French texts, non-English journals, theses or recent papers outside the indices searched.
