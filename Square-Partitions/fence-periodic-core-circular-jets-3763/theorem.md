# Equal-turn support cycles force circular infinite jets

Let the wall be \(C^\infty\), strictly convex, and admit the smooth increasing arclength extension \(F\) of the ordered actual minimizing partner relation used in [3745](https://github.com/blakestone-x/math/blob/2d0a804b968519aee369f53ae31fcec61241e13f/Square-Partitions/fence-orientation-gap-periodic-core-3745/theorem.md). Take a genuine marked orbit of period \(m\), such that every vertex is a nonisolated actual source, as for the periodic cores in the support refinement of [3752](https://github.com/blakestone-x/math/blob/be062fe778fce0f91e3fc56e745f952d79870124/Square-Partitions/fence-periodic-stress-support-pressure-words-3752/theorem.md). All arcs have length \(L\), positive pressure, and normal turn in \((0,\pi)\). If the \(m\) edge pressures all equal \(k_*\), then the wall curvature at every vertex agrees to all orders with the circle of radius
\[
 A_*=\frac{L}{2}\,\frac{\tan(k_* L/2)}{k_*L/2}.
\]
The circle is the same at every vertex: the chord equation gives \(X_i-A_*n_i=X_{i+1}-A_*n_{i+1}\), and the Frenet equations with matching point, normal, and curvature jets give matching wall jets. Also the arclength return map \(F^m\), centered at any vertex, has the infinite jet of the identity. No interval of genuine successor, no analyticity, and no strictly positive wall curvature assumed at the outset.

If \(m=3\) or \(4\) these pressures are necessarily equal. Consequently a smooth strictly convex noncircular optimizer satisfying the ordered-relation assumptions, at every point of which some positive-order arclength derivative of curvature is nonzero, has no periodic support core of least period less than five. A period-one or period-two orbit is already impossible from the strict turns in \((0,\pi)\). More generally, on all winding-one cycles a nonconstant pressure word must have at least four strict sign changes of its consecutive differences, ignoring zeros.

## Formal equations from individual contact accumulation

Use the arclength lift and set \(s_i(u)=F^i(s_0+u)\) for all integer \(i\). Write \(x_i=s_i'\), \(b_i=(\theta\circ s_i)'\), and \(k_i=(\pi-\theta(s_{i+1})+\theta(s_i))/L\). The exact chord identity at actual sources extends smoothly, with zero residual jets at each \(s_i(0)\): a smooth real function with accumulating zeros at a point has every derivative zero there, since a first nonvanishing Taylor coefficient otherwise separates the zero. The same applies componentwise to vector identities. Pull each residual jet back by \(s_i(u)\). Thus the differentiated chord equations of 3752 hold as formal series at \(u=0\), even if no nearby \(u\ne0\) gives a simultaneous actual orbit:
\[
 x_i=C_i b_i+D_i b_{i+1},\qquad
 x_{i+1}=D_i b_i+C_i b_{i+1}.
\]
The analytic coefficients \(C_i=C(k_i),D_i=D(k_i)\) have \(C>D>0\) and strictly positive first derivatives in pressure on this range by the positive series in 3752. In particular,
\[
 D_i(b_{i+1}-b_{i-1})
 =-(C_i-C_{i-1})b_i-(D_i-D_{i-1})b_{i-1}. \tag{*}
\]
Let \(R(u)=s_m(u)-s_m(0)\), so that \(s_{i+m}(u)=s_i(R(u))\) up to the arclength-period shift and
\(b_{i+m}(u)=b_i(R(u))R'(u)\).
At order zero, constant pressure gives \(b_{i+2}(0)=b_i(0)\), and then the outer identities give \(x_{i+2}(0)=x_i(0)\). If \(m\) is even, \(x_m(0)=x_0(0)=1\). If \(m\) is odd, positivity and 2-periodicity give \(R'(0)^2=1\) as \(x_{2m}(0)=x_0(0)\). Thus in either case \(R'(0)=1\), including the potential zero-curvature case.

## All-order induction

Suppose for integer \(d\ge1\) that all \(k_i=k_*+O(u^d)\) and \(R(u)=u+O(u^{d+1})\). These assertions hold at \(d=1\). Write \(K_i=[u^d]k_i\), \(B_i=[u^{d-1}]b_i\), and \(r=[u^{d+1}](R-u)\). The order through \(d-1\) part of (*) gives \(B_{i+2}=B_i\). The return relation gives \(B_{i+m}=B_i\). Since \(k_i'=(b_i-b_{i+1})/L\),
\[
 K_i=(B_i-B_{i+1})/(dL).
\]
For odd \(m\), all \(B_i\) coincide and \(K_i=0\). For even \(m\), the \(K_i\) alternate between a value \(K\) and \(-K\). If \(K\ne0\), the coefficients of \(u^d\) in (*) have opposite strict signs across the two parities on the right: the sign is that of \(-(K_i-K_{i-1})\), as \(C_*' b_i(0)+D_*' b_{i-1}(0)>0\) by \(x_i(0)>0\), \(b_i(0)\ge0\) and the order-zero recurrence. On the left, at degree \(d\) only \(D_*\) remains since the difference has no lower terms. Sum over each parity individually. The sums telescope to \(D_*(d+1)r b_{-1}(0)\) and \(D_*(d+1)r b_0(0)\), respectively: \([u^d](b_{j+m}-b_j)=(d+1)r b_j(0)\) by the return relation. These two sums cannot have opposite strict signs since the angular rates are nonnegative. Therefore \(K=0\) as well.

Now \([u^d](b_{i+1}-b_{i-1})=0\) in either parity. The \([u^d]\) gaps across \(2m\) steps are consequently zero; applying the return relation twice gives \(2(d+1)r b_i(0)=0\) for every \(i\). At least one \(b_i(0)>0\) because \(x_0(0)>0\). Hence \(r=0\), closing induction. The return and every pressure have the claimed jets.

In the formal identities all the \(b_i\) then coincide because \(k_i'\) vanishes formally. All \(x_i=(C_*+D_*)b_i\) coincide as well; \(x_0\equiv1\). Thus \(b_i\equiv1/(C_*+D_*)=1/A_*\) as jets, using the explicit coefficients in 3752. Since \(x_i(0)>0\), formal division and pullback along the invertible germ \(s_i(u)\) prove the curvature has constant jet \(1/A_*\) at each node.

## Winding-one pressure oscillations and short periods

Writing \(n_i=n(\theta(s_i))\), the exact chord identity is \(X_{i+1}-X_i=A(k_i)(n_{i+1}-n_i)\), where \(A(k)>0\) strictly increases in \(k\). Summation gives an affine relation with coefficients \(a_i=A(k_{i-1})-A(k_i)\):
\[
 \sum_i a_i n_i=0,\qquad \sum_i a_i=0.
\]
For winding one the normals are distinct and spatially ordered by the listed index. Unless all \(a_i\) vanish, at most two cyclic sign changes would put all positive normals and all negative normals in two disjoint circular arcs. Draw a secant with its crossings in the two separating gaps to obtain an affine linear function strictly positive (respectively negative) at each positive (respectively negative) coefficient. Pairing this function with the affine dependence gives a strictly positive sum, contradiction. There are therefore at least four changes. At period three all coefficients vanish. At period four a nonconstant sequence would have all four nonzero and alternate strictly, so the pressure word would strictly alternate between adjacent local highs and lows, forbidden by [3752]. Every positive-proper period \(m\le4\) necessarily has winding one, since the total turn is an integer multiple of \(2\pi\) and each turn is in \((0,\pi)\). The four-point affine-kernel observation already appears in [3686](https://github.com/blakestone-x/math/blob/509280cb419ef5afafcefd37900c4dd2e02887b0/Square-Partitions/continuous-fence-successor-rigidity-3686/theorem.md) for a global successor; the present result applies with only nonisolated actual sources at the orbit nodes, and extends the sign-change test to all winding-one periods.

## Boundaries

A smooth curve need not agree locally with its infinite jet, so this is not a disk theorem for smooth walls. For a noncircular real-analytic wall, local circular jet is impossible; this is just the identity theorem and not a distinct general analytic-wall claim. No pressure oscillation assertion here for word order at winding greater than one. No global fence comparison or priority claim. Earlier global equal-turn rigidity 3686 uses a genuine local successor along the entire cycle and proves actual agreement there; the new ingredient is extracting rigidity of jets from separate nonisolated source sets, not assuming any shared nearby orbit.
