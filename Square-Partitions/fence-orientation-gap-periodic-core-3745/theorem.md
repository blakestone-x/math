# Orientation gaps at a smooth fence extremizer require a periodic core

**Theorem.** Let K be a \(C^\infty\) strictly convex planar local maximizer of the normalized convex relative isoperimetric profile at an unequal share. Use the proper positive-pressure minimizing caps, with unique partners in each orientation. Suppose the *actual* contact relation is globally strictly ordered in consistent forward arclength lifts (for example, the short-turn nonnesting criterion applies). If there is an open gap of missing outgoing minimizing contacts, then there is a genuine periodic cycle of actual minimizing contacts. Equivalently, an ordered contact relation without such a cycle must cover the full wall in the outgoing orientation, giving a global minimizing successor. In particular, if some smooth increasing circle extension of the actual partner has irrational rotation, there is no orientation gap. No claim is made that the resulting periodic core cannot occur, nor about unordered actual relations.

The main mechanism is a finite-chain analytic stress system. Its real Jacobian is nondegenerate without any small-amplitude or equal-turn assumption, and its quantitative bound is uniform whenever the gap-hitting times are bounded. The key comparison uses the positive geometric transport rates in a discrete Wronskian.

## Smooth extension and the periodic-core alternative

Let \(A\) be the closed actual outgoing set; its partner map \(f\) to the actual terminal set is continuous, by compactness and uniqueness at oriented endpoints. Every endpoint belongs to at least one of the sets. Assume \(U=S^1\setminus A\ne\varnothing\). A smooth increasing degree-one extension \(F\) of \(f\) exists. Indeed near each actual pair use the scalar terminal stationarity equation for fixed-area length (positive terminal diagonal and strictly negative mixed derivative, [3694](https://github.com/blakestone-x/math/blob/2b03c16f72d867b767b831e6fc017edb6bdddad5/Square-Partitions/fence-endpoint-hessian-rolling-radius-3694/theorem.md)). Its local smooth implicit solution agrees with visible actual contacts by compactness and uniqueness; its derivative is positive at the marked point. Choose finitely many such charts, use a smooth partition to average their displacement lifts near \(A\), and shrink to a neighborhood of \(A\) with positive derivative. At \(A\) all overlapping values agree, so slope averaging there has no partition-derivative error. This step also works with isolated contact points. All sufficiently small gaps lie entirely in the neighborhood of \(A\), by compactness. On the finitely many remaining large gaps, keep short collars at the two endpoints; strict global order means their images can be chosen disjoint and in order. Fill the residual intervals smoothly with positive derivative, matching the collar jets, by interpolating a positive derivative with the required integral. Periodic displacement lifts give the degree-one extension. Only the extension's orientation and smooth regularity matter off \(A\).

If \(F\) has irrational rotation number, [Denjoy's theorem](https://www.numdam.org/item/JMPA_1932_9_11__333_0/) makes it minimal (\(F\) is a smooth circle diffeomorphism). Every orbit therefore hits \(U\) in both time directions. If its rotation number is rational \(p/q\), then each forward/backward orbit of the zero-rotation map \(F^q-pP\) tends in the arclength lift to a fixed point (it is monotone and bounded between fixed points, or itself fixed). Unless \(F\) has a periodic orbit entirely in \(A\), every limiting periodic orbit meets \(U\); openness and continuity of the finitely many iterate phases then force actual visits to \(U\) in both directions. An orbit entirely in \(A\) is exactly a genuine periodic cycle of actual contacts, independent of this extension. Consequently, if no such cycle exists, every point has a forward and a backward hit in \(U\). The open covers by gap iterates on the compact circle give finite uniform bounds \(N\) for both hitting times. We prove this bounded-hit alternative impossible.

## Smooth stress from finite gap hits

Use the positive angular stress identity [3647](https://github.com/blakestone-x/math/blob/2b03c16f72d867b767b831e6fc017edb6bdddad5/Square-Partitions/global-fence-normal-stress-and-variance-3647/theorem.md). Strict convexity lets us pull it back to arclength. For its cap measure \(\mu\), let \(w\) be the outgoing endpoint density, initially defined a.e. and zero on \(U\), and \(p\) the total endpoint density, bounded above and bounded below by a positive \(\lambda\). The incoming endpoint measure is the pushforward by \(F\) of the outgoing one. If \(k\) is the cap pressure along actual contacts, extend it smoothly off \(A\) by the formula \(k(s)=[\pi-(\theta(F(s))-\theta(s))]/L\) using normal-angle lifts. Its off-contact values are immaterial. Exact stress and differentiation of the occupied interval indicators give
\[
 w(s)+\frac{w(F^{-1}s)}{F'(F^{-1}s)}=p(s),\qquad
 p'(s)=k(s)w(s)-k(F^{-1}s)\frac{w(F^{-1}s)}{F'(F^{-1}s)}.
\]
The second identity is distributional initially; the two endpoint measures sum to the bounded density, so \(p\) has a Lipschitz representative. Near any \(s\), a bounded backward iterate lies in open \(U\), where \(w=0\), and iteration of the first identity expresses \(w\) as a finite smooth-coefficient combination of pullbacks of \(p\). This gives a continuous representative (different local expressions agree a.e.), and the second identity now upgrades \(p\) to \(C^1\). Iteration gives \(p,w\in C^\infty\) globally. They satisfy \(w=0\) on \(U\), \(w\ge0\), and \(p\ge\lambda>0\) pointwise.

## Finite-chain analytic closure and uniform bounds

Remove the finitely many \(F^j\)-preimages of \(\partial A\) for \(|j|\le N+2\); their union is closed nowhere dense. Near any remaining point the nearest gap hits give a locally fixed finite chain of actual edges between the two missing edges. Rebase its source at \(s_0=s\), write \(s_i=F^i(s)\) for nodes \(i=0,\ldots,m\), and \(x_i=ds_i/ds>0,x_0=1\), with \(m\le2N+2\). The chain begins immediately after the incoming gap and ends immediately before the outgoing gap. There are no zero-edge chains because total endpoint coverage excludes consecutive missing edges. Put \(p_i=p(s_i)\), let \(k_i\) be the pressure of edge \(i\), and let \(\lambda_i=w(s_i)x_i\) be edge weight in this shared source parameter. Set \(\lambda_{-1}=\lambda_m=0\). Exactly
\[
 p_i x_i=\lambda_{i-1}+\lambda_i,\qquad
 (p_i)'=k_i\lambda_i-k_{i-1}\lambda_{i-1}.
\]
Terms from missing edges are interpreted as zero.

For edge \(i\), use the arclength differentiated chord identities \((x_i,x_{i+1})=(C_i b_i+D_i b_{i+1},D_i b_i+C_i b_{i+1})\), \(b_i=d\theta(s_i)/ds\), with the coefficients of [3686](https://github.com/blakestone-x/math/blob/509280cb419ef5afafcefd37900c4dd2e02887b0/Square-Partitions/continuous-fence-successor-rigidity-3686/theorem.md), also valid at zero wall curvature. Here \(C_i>D_i>0\) and \(C_i,D_i\) are analytic functions of \(k_i\) on the actual compact pressure range, with \(t_i=(\pi-Lk_i)/2\). Write \(c_i=C_i/(C_i^2-D_i^2)\), \(d_i=D_i/(C_i^2-D_i^2)>0\). Eliminating each interior \(b_i\) gives
\[
 d_{i-1}x_{i-1}+(c_i-c_{i-1})x_i-d_i x_{i+1}=0.
\]
Thus \(x_i\) are affine in \(x_1\) by recursion. The stress boundary equation after eliminating the \(\lambda_i\)'s is \(\sum_{i=0}^m(-1)^i p_i x_i=0\). Let \(y_i=\partial x_i/\partial x_1\) in the recurrence alone, \(y_0=0,y_1=1\). At the actual positive solution \(x\), put \(r_i=y_i/x_i\). Subtract the \(x\) recurrence multiplied by \(r_i\) from the one for \(y\):
\[
 d_i x_{i+1}(r_{i+1}-r_i)=-d_{i-1}x_{i-1}(r_i-r_{i-1}).
\]
The differences strictly alternate, starting with \(r_1-r_0=1/x_1>0\). Therefore the coefficient of \(x_1\) in the alternating stress boundary equation is
\[
 \sum_{i=0}^m(-1)^i p_i y_i
 =\sum_{i=0}^{m-1}(-1)^i\lambda_i(r_i-r_{i+1})
 \le -\lambda_0/x_1<0 .
\]
Here \(\lambda_i\ge0\) even if stress omits some actual caps, and \(\lambda_0=p_0\ge\lambda\). This proves nondegeneracy and makes the geometric rates \(x_i\), and then \(\lambda_i\), exact analytic rational combinations of the \(p_i,k_i\) near the actual data.

The exact arclength transport [3608](https://github.com/blakestone-x/math/blob/98e49b7c736ac422f9ef76d384dc35f623c617cf/Square-Partitions/positive-curved-fence-contact-transport-3608/theorem.md) gives \(x_{i+1}/x_i=1-b(k_i)\,dk_i/ds_i\) where \(b(k)=2[1-(kL/2)\cot(kL/2)]/k^2>0\). Consequently the closed system is
\[
 k_i'=(x_i-x_{i+1})/b(k_i),\qquad
 p_i'=k_i\lambda_i-k_{i-1}\lambda_{i-1},\qquad s_i'=x_i.
\]
This is analytic. The bounds \(1/2<x_{i+1}/x_i<2\) from 3608 give upper and lower absolute bounds for every rate since \(m\) is uniformly bounded. Pressures lie in a compact positive range strictly away from \(kL=\pi\) by compactness of proper caps and the strictly convex positive-pressure smaller-share case. The denominator estimate is therefore uniformly bounded away from zero, independent of the itinerary or of intervals with tiny length. There are finitely many chain lengths. Uniform holomorphic local existence follows on a common small disk from the analytic ODE (Picard iteration with uniformly bounded vector field and derivative on a common complex neighborhood of the compact real data). For each node, \(s_i'\) is bounded below on the real marked source, so the map from shared source to that node has a uniformly bounded inverse on a common complex disk: use the Cauchy second derivative bound, shrink until the derivative differs by at most half its initial magnitude, and apply Rouché against its linear part. Thus \(w(s_i)=\lambda_i/x_i\) has a holomorphic germ in its own arclength coordinate with uniform radius and sup norm. If the point belongs to the terminal node whose edge is missing, its local \(w\) is identically zero instead.

The dense open set therefore has common Cauchy bounds \(|w^{(j)}|\le M j!R^{-j}\). Since \(w\) is globally \(C^\infty\), these hold everywhere by density; Taylor's remainder bound makes \(w\) real analytic on the circle. It vanishes on nonempty open \(U\), so it vanishes identically, contradicting \(p\ge\lambda\) and the exact endpoint stress. This excludes bounded gap hits and proves the periodic-core alternative.

**Research boundary.** The remaining case is a periodic orbit made entirely of actual minimizing contacts, possibly with other nearby orbits spending arbitrarily long near that core before seeing any gap. Finite-chain holomorphic bounds are not uniform in unbounded chain length. The theorem removes all irrational extensions and reduces orientation-gap work to this explicit genuine periodic core; it does not prove absence of that core. Independently audited internally. No historical priority or external peer-review claim.
