# Joint rank-two cusp tails in every relation dimension
Let \(d\ge5\), with \(d+2\) ordered marks including normalized endpoints 0 and 1. Use the limiting Haar/uniform-weight model and normalized charts of [3880](../higher-mark-finite-haar-generator-mean-3880/theorem.md). Let \(k\ge2\) be the size of the smaller of the two sign supports, so \(k\le\lfloor(d+2)/2\rfloor\). Put \(a=d-k-1\). For each chart let \(u\) be a shortest primitive dual vector, \(R\asymp\|u\|^{-1}\), \(H=u^\perp\), \(L_0=L\cap H\), and \(M=\lambda_1(L_0^*)^{-1}\). Fix \(c>0\). Let \(G^{(2)}_k\) count generators from splits of this size in charts with \(M\ge cR\), or sum the eligible chart counts (allowing overcount). Then
\[
 \Pr(G^{(2)}_k>N)\ll_{d,c}N^{-\tau},\qquad
 \tau=\min\left(2+\frac{a}{d-2},2+\frac{2}{d-3}\right).
\]
Thus seven marks have exponent \(8/3\) for split \(2+5\), and recover [4010](../seven-mark-comparable-rank-two-joint-tail-4010/theorem.md) with exponent \(7/3\) for split \(3+4\). This is an upper bound, not a matching exponent or a statement about all dual-scale sectors. In particular, it is not an arithmetic finite-degree claim.

## Deterministic strip bound
Write \(S\) for the larger support and \(F_K:E\to\mathbb R^k\) for the outside-coordinate map on the \(d\)-dimensional normalized relation space \(E\). As in 4010, write \(A_j\) for the two-coordinate normalized columns, and \(\Delta_S=\max_{j,l\in S}|\det(A_j,A_l)|\). Each real eligible candidate gives a common positive-column sum \(Z\) in the two supports whose first coordinate is bounded below dimensionally and whose norm and original coefficients are bounded above. It follows that every \(A_j\), \(j\in S\), is within \(C_d\Delta_S\) of the line of \(Z\). For small \(\Delta_S\) the normalized first columns therefore have a common positive lower bound: \(\|A_j\|\ge 1/\sqrt2\) and the slope of \(Z\) is bounded. The normalized slope ratios then give
\(\operatorname{span}(w_j:j\in S)\ll_d t\Delta_S\ll_d\Delta_S\); for large \(\Delta_S\) this follows from span at most one. This argument uses only real eligibility constraints; other weight/chart/sign choices give zero counts. Completing the outside coordinates to all \(d\) coordinates other than a maximizing column pair inside \(S\), the complementary-minor formula and the operator norm at most one give \(\sigma_{\min}(F_K)\gg_d\Delta_S\), interpreting the minimum among its \(k\) nonzero singular values.

Let \(y\) be shortest in the projected dual \(L_0^*=\mathrm{proj}_H L^*\), use a reduced lift of \(y\), and put \(D=\operatorname{span}(u,y)\), \(L_2=L\cap D^\perp\). The reduced lift with longitudinal component at most \(\|u\|/2\) implies \(M\ll R\) by shortestness of \(u\). The selected dual pair is a primitive flag, and \(\det L_2=\|u\|\|y\|\asymp (RM)^{-1}\). At fixed orientation let \(U\) be the \(k\)-dimensional row span of \(F_K\) in \(E\), and let
\[
 \delta=\min_{\xi\in D,\ \|\xi\|=1}\|P_{U^\perp}\xi\|.
\]
Taking adjoints of the orthogonal projections shows \(\sigma_{\min}(F_K|_{D^\perp})\gg_d \Delta_S\delta\). As in 4010, starting with a vector in \(D^\perp\) whose outside coordinates all equal twice the covering radius \(Q_2\) of \(L_2\) and rounding within \(Q_2\) supplies a displacement in \(L_2\) of norm \(O_d(Q_2/(\Delta_S\delta))\), positive on the outside rows. By the generator displacement test of [3991](../fixed-weight-haar-moments-above-two-3991/theorem.md), every generator is within one of the boundedly many intrinsic strips on rows in its support: if all strictly positive support coordinates were larger than that displacement can change, adding the displacement would put the supports in the same component. The strip width is measured using the row norm restricted to \(D^\perp\); a zero row there cannot be made negative.

There are \(O(1)\) labels along \(u\) and \(O(1+R/M)\) along the reduced lift of \(y\), so here only \(O_c(1)\) affine layers. In each layer, the radius-\(O_d(R)\) strip thickened by covering cells has volume \(O_d(R^{d-3}Q_2/(\Delta_S\delta))\) when the width and \(Q_2\) are at most \(R\); divide by layer covolume \(\asymp(RM)^{-1}\). As in 4010, otherwise the universal cap \(O_d(R^d)\) yields the same necessary angle upper bound (enlarge constants). Thus a count exceeding \(N\) forces
\[
 R\gg_d N^{1/d},\qquad \delta\ll_{d,c}R^{d-1}Q_2/(\Delta_S N).
\]

## Flag average and near-collision integration
Use two primitive-vector unfoldings, dropping shortestness only after obtaining the necessary conditions above. The dyadic shell has total radial intensity \(O_d(R^{-d}\cdot R^{-1}M^{-(d-1)})=O_{d,c}(R^{-2d})\) in the comparable sector. The first quotient has determinant \(\asymp R\), the second annihilator lattice determinant \(\asymp(RM)^{-1}\), and its scalar-normalized Haar shape is independent of the plane orientation at fixed radii. This is the rank-one parabolic disintegration twice, as detailed in 4010 and [Kim's block Haar factorization](https://arxiv.org/pdf/2005.10874v3); it is not a conditional-Haar assertion about a selected shortest direction.

For uniform \(D\), an \(s\)-net of \(O(1/s)\) points on its unit circle gives \(\Pr(\delta<s)\ll_d s^{d-k-1}=s^a\), since a uniform spherical point has projection to \(U^\perp\) of size at most \(2s\) with probability \(O_d(s^{d-k})\). Use a trivial enlargement for \(s\ge1\). Transference and the Siegel shortest-vector bound in dimension \(d-2\) give the finite covering moment
\(\mathbb E Q_2^a\ll_d(RM)^{-a/(d-2)}\), since \(a<d-2\). Therefore the conditional one-split, one-chart shell bound is
\[
 \ll_{d,c}\Delta_S^{-a}N^{-a}
 R^{-2d+a(d-1)-2a/(d-2)} .
\]
Combine with the unconditional flag mass \(O_{d,c}(R^{-2d})\). Write \(T=d-1-2/(d-2)=d(d-3)/(d-2)\). If \(aT<2d\), sum the displayed bound over \(R\gg_d N^{1/d}\) to get \(O_{d,c}(\Delta_S^{-a}N^{-2-a/(d-2)})\). If \(aT>2d\), sum the minimum of the two bounds, splitting the dyadic sum at \(R=(N\Delta_S)^{1/T}\). Extending the lower sum to all small positive dyadic radii only enlarges it. The result is \(O_{d,c}((N\Delta_S)^{-2d/T})\). Equality cannot occur here: the threshold \(2d/T=2+2/(d-3)\) is nonintegral for \(d>5\), while at \(d=5\) it equals three and \(a\le2\).

For \(s_*=d+2-k\) and \(\sigma\) the smallest span of \(s_*\) marks, \(\Delta_S\gg_d \sigma\), and \(\Pr(\sigma<x)\ll_d x^{s_*-1}=x^{a+2}\): the minimizing block can be consecutive, and summing its \(s_*-1\) uniform-simplex gaps gives this bound. In both cases the inverse power of \(\Delta_S\) is at most \(a\). Thus \(\mathbb E[\sigma^{-a}J^{1+\tau}]<\infty\) for the chart bound \(J\ll_d1+\log(1/\omega)\), by Hölder and the minimum-gap marginal bound. Apply a chart/sign union at threshold \(N/O_d(J)\). All angular and occupancy statements used for the weight factors hold pointwise before any integration. A cold independent audit checked the geometric extension, power of the covolume scaling, radial cutoff, and near-collision moment.
