# The source coefficient two in a cut neighborhood of a regular host

**Theorem.** Fix an odd integer \(m\ge1\). Let \(W_0:[0,1]^2\to[0,1]\) be a symmetric regular graphon of positive degree \(\rho_0\), and suppose \(\rho_0\) is a simple eigenvalue of its integral operator \(T_0\). There is a neighborhood of \(W_0\) in cut distance such that every graphon \(W\) in the neighborhood and every tree \(H\) with \(E\ge2m\) edges satisfy
\[
       t(H,W)^{1/E}\ge t(P_{m+1},W)^{1/m}.
\]
Here \(P_{m+1}\) has \(m\) edges. Inequality is strict if \(W\) is nonregular, and is an equality if \(W\) is regular. For fixed \(m,W_0\) the neighborhood is uniform over all source trees \(E\ge2m\), but not asserted uniform in \(m,W_0\). No uniform degree closeness of \(W\) to \(W_0\) is assumed, and the host may be disconnected. The result does not handle arbitrary hosts at coefficient two.

All operators below are on \(L^2(\mu)\), \(\mu\) Lebesgue probability measure. First assume \(\|T-T_0\|_{2\to2}=\delta\) is small, where \(T\) is the operator of \(W\). Define the edge mean \(c=\langle1,T1\rangle\), put \(M=T/c\), \(S=T_0/\rho_0\), \(B=M-S\), and \(r=B1=M1-1\). The kernels of \(M,S,B\) are uniformly bounded for small \(\delta\) because \(c\ge \rho_0-\delta>0\); \(S\) is a symmetric Markov operator; \(\|B\|_{2\to2}=O_{W_0}(\delta)\); \(\int r=0,\ r\ge-1\), and \(\|r\|_2=O_{W_0}(\delta)\). In expressions such as \(t(H,M)\), use the kernel of the named operator.

## 1. Degree-defect expansion with no pointwise smallness assumption

For a tree \(H\) with at least one edge, write \(d_v=\deg_H(v)\), \(\psi_d(t)=(1+t)^d-1-dt\), and for disjoint edges \(e,f\) let \(d(e,f)\ge1\) be the distance between the closest endpoints. The following estimate is uniform over the nearby hosts for each fixed \(H\):
\[
 \log t(H,M)=\sum_{v\in V(H)}\int\psi_{d_v}(r)\,d\mu
   +\sum_{\{e,f\}\ {\rm disjoint}}\langle r,S^{d(e,f)}r\rangle
   +O_{H,W_0}(\delta\|r\|_2^2).
\]
To establish this, expand \(M=S+B\) on all source edges. The term selecting no \(B\)'s integrates to one. For a nonempty selected set, take its minimal connecting subtree \(L\) and integrate away all \(S\) branches outside \(L\) using \(S1=1\). Every leaf edge of \(L\) is selected. If \(L\) is a single edge its term is \(\int r=0\). If \(L\) is a star with at least two edges, all its edges are selected, and integrating its leaves gives \(\int r^k\) for its \(k\) edges. Each star has a unique center, and summing all selected stars gives exactly the displayed star sum.

If \(L\) is a path with at least three edges, integrate the two terminal \(B\)-edges, leaving \(r\) at each of the two nearer internal endpoints. The term becomes their bilinear form through the product of the intervening operators. If any intervening operator is \(B\), its norm yields \(O_{H,W_0}(\delta\|r\|_2^2)\). Otherwise the selected set is exactly two disjoint edges and the bilinear form is the one stated. The intervening operator count is their closest-endpoint distance. Finally, if \(L\) is neither a star nor a path, it has at least three leaves and their incident \(B\)-edges have at least two distinct parent vertices. Integrate those leaves first; at parent \(i\) with \(k_i\) leaves this supplies \(r^{k_i}\). Bound the remaining kernels absolutely by a fixed constant, and integrate the parent factors separately. Since \(r\) is bounded uniformly and \(\|r^{k_i}\|_1\le C_H\|r\|_2^{\min(k_i,2)}\), while \(\sum_i\min(k_i,2)\ge3\), the term is \(O_{H,W_0}(\|r\|_2^3)\), which is an allowed error. There are finitely many selected sets for this fixed tree. The resulting exponential density is \(1+O_{H,W_0}(\|r\|_2^2)\), using the binomial expression for \(\psi_d\) and boundedness of \(r\), so taking its logarithm incurs an error \(O_{H,W_0}(\|r\|_2^4)\), also allowed.

## 2. Separate concentrated defects from the quadratic spectrum

Write \(r_s=r\,1_{\{|r|\le\sqrt\delta\}}\) and \(r_b=r-r_s\) (the case \(\delta=0\) is immediate). For \(j\ge1\), \(S^j\) has bounded nonnegative kernel, since \(S\) has bounded kernel and the row integrals of \(S^j\) equal one. The large part obeys \(\|r_b\|_1\le \|r\|_2^2/\sqrt\delta=O_{W_0}(\sqrt\delta\,\|r\|_2)\). Thus the correlation terms may replace \(r\) by \(r_s\) at total cost \(O_{H,W_0}(\sqrt\delta\,\|r\|_2^2)\). On the small part the star terms may replace \(\psi_d(t)\) by \(\binom d2 t^2\) at the same error. On the large part, for \(t\ge-1\) and \(d\ge1\),
\[
  \psi_d(t)\ge(d-1)t^2.
\]
Indeed put \(u=1+t\ge0\); this is \(u^d\ge u[(d-1)u-(d-2)]\), the tangent bound for \(u^{d-1}\) at one when \(d\ge2\) (for \(d=1\), equality). A path has only degrees 1 and 2, so its large-part bound is exact. Since \(\sum_v(d_v-1)=E-1\), the large-part contribution to the per-edge tree/path difference is at least
\[
            (1/m-1/E)\|r_b\|_2^2.
\]
The normalization by \(c\) cancels in this per-edge difference.

Small-part contributions are described by the polynomial
\[
       Q_H(s)=\sum_v\binom{d_v}{2}
                   +\sum_{\{e,f\}\ {\rm disjoint}}s^{d(e,f)} .
\]
That is, their contribution to the respective tree log-density is \(\langle r_s,Q_H(S)r_s\rangle\); no centering of \(r_s\) is required. We claim \(Q_H(s)/E-Q_{P_{m+1}}(s)/m>0\) throughout \([-1,1]\) for \(m\) odd and \(E\ge2m\).

To see this, set \(c_v=d_v-2,\ S_H(s)=\sum_{u,v}s^{d_H(u,v)},\ V_H(s)=\sum_{u,v}c_uc_vs^{d_H(u,v)}\), with \(s^0=1\). Every unordered vertex pair at distance \(j\ge2\) has a unique first and last edge, and conversely every unordered pair of distinct edges comes from the two outer endpoints of its connecting path. Hence \(S_H(s)=E+1+2Es+2s^2Q_H(s)\). Grouping charges by levels about a vertex gives
\[
 \sum_u c_us^{d_H(u,v)}=-2+\frac{1-s}{s}\sum_{u\ne v}s^{d_H(u,v)}
\]
since the level-\(j\) charge is \(N_{j+1}-N_j\) for \(j\ge1\) and the root charge is \(N_1-2\). Applying this twice, using \(\sum c_v=-2\), yields the polynomial identity
\[
              \tfrac12(V_H(s)-4)=-E(1-s)+(1-s)^2 Q_H(s).
\]
For \(0<s<1\), inductively deleting a leaf proves \(S_H(s)\ge S_{P_{E+1}}(s)\), since the leaf's ordered distances to the rest satisfy \(d_{(j)}\le j\) by connectedness. By the identities, \(V_H(s)\ge V_{P_{E+1}}(s)=2+2s^E\), also true at zero by continuity. Then \((V_H(s)-4)/E>(2s^m-2)/m\) for \(s\in[0,1)\), because \((1-s^n)/n\) strictly decreases with \(n\) and \(E>m\). For \(-1\le s<0\), \(V_H(s)\ge0\): \(s^{d_H(u,v)}\) is a covariance matrix, as realized by assigning centered variance-one variables on the source tree via \(X_{\rm child}=sX_{\rm parent}+\sqrt{1-s^2}\,\xi_{\rm child}\) with independent centered variance-one innovations and root. Since \(m\) is odd and \(E\ge2m\), \((V_H(s)-4)/E\ge-4/E\ge-2/m>(2s^m-2)/m\). The polynomial identity proves the claim at every \(s<1\). At \(s=1\), \(Q_H(1)=\binom E2\) just counts all pairs of distinct source edges, and the claim follows as well.

By the spectral theorem the small-part normalized difference is bounded below by a positive constant times \(\|r_s\|_2^2\), because \(S\) is a symmetric Markov operator whose spectrum lies in \([-1,1]\) and the continuous polynomial difference has a strictly positive minimum there. Together with the large-part bound and the uniform \(O_{H,W_0}(\sqrt\delta\|r\|_2^2)\) error, this proves strict inequality when \(r\ne0\) and \(\delta\) is sufficiently small depending on fixed \(H,m,W_0\). If \(r=0\), then \(W\) is regular and all per-edge tree densities equal its edge mean.

## 3. Uniformity over source trees and cut-metric form

For a uniform large-\(E\) tail, use the elementary stationary Perron bound. Let \(\rho\) be the Perron eigenvalue of \(T\), and \(f\ge0\) an \(L^2\)-unit Perron eigenfunction. It satisfies \(\|f\|_\infty\le1/\rho\), since \(W\le1\) and \(\int f\le1\). Generate a homomorphism from a rooted source tree by the reversible Markov edge kernel \(W(x,y)f(y)\mu(dy)/(\rho f(x))\) on the positive support of \(f\), starting the source root from \(f^2\mu\). Its marginals are \(f^2\mu\), and Jensen on the reciprocal labeling likelihood gives \(t(H,W)\ge\rho^E e^{-D}\), where \(D=\int f^2\log f^2\,d\mu\). This remains a lower bound if \(f\) has zeros, because one counts only maps in its positive support, and \(f^2\log f^2\) is integrable with its continuous value at zero. If \(A=(\int f)^2\), Taylor's upper bound for \(x^2\log x^2-x^2+1\) at one gives \(D\le4(1+\log\|f\|_\infty)(1-A)\).

Simplicity and isolation of the top eigenvalue of the compact \(T_0\) imply, by operator-norm perturbation, that in a sufficiently small neighborhood \(\rho\ge\rho_0/2\) and the upper non-Perron eigenvalue ratio, truncated below at zero, is at most a fixed \(\tau<1\). Odd path spectral powers therefore give \(t(P_{m+1},W)/\rho^m\le1-(1-A)(1-\tau^m)\). Thus \(E\ge Cm\), with \(C=\max(2,4(1+\log(2/\rho_0))/(1-\tau^m))\), gives uniform domination and strictness for \(A<1\) by \(-\log(1-z)>z\) when \(z>0\). If \(A=1\) the eigenfunction is constant and \(W\) is regular. There are only finitely many source isomorphism types with \(2m\le E<Cm\). Taking the minimum of their operator-norm neighborhoods from Section 2 gives the stated uniformity.

Finally, small cut norm gives small operator norm for bounded kernels. Indeed for real unit \(L^2\) test functions truncate them at magnitude \(L\); the change in the bilinear form is \(O(1/L)\) using the bounded kernel and tail \(L^1\) norms, and the truncated form is at most \(4L^2\|W-W_0\|_\square\) by layer-cake applied to their positive and negative parts. Taking \(L=\|W-W_0\|_\square^{-1/3}\) suffices, and homomorphism densities are unaffected by the relabeling in cut distance. This establishes a full cut-metric neighborhood with no degree or pointwise graphon regularity requirement on perturbations.

Context: [Behague–Crudele–Noel–Simbaqueba](https://arxiv.org/abs/2305.16542) poses the eventual even-path domination question. Stationary Perron entropy supplies the separated-host large-source tail; earlier private neighborhood proof used pointwise smallness of root log-variation. The star/path/branch support expansion and the split of concentrated versus spectral defects remove this pointwise condition. No universal coefficient-two comparison, \(m\)-uniform neighborhood, novelty priority, or external review is claimed.


The fixed-source expansion in Sections 1–2 already applies to any positive regular base, without a simple top eigenvalue. Simplicity is used in Section 3 to make the neighborhood uniform over all qualifying source sizes. This strengthens the [operator-and-degree neighborhood result](../regular-host-neighborhood-4160/theorem.md). The support expansion, polynomial comparison through negative and positive spectral endpoints, large-source tail, and cut-norm reduction were independently reconstructed internally.
