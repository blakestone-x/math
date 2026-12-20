# Every larger tree dominates the fixed even path near a regular host

**Theorem.** Fix an odd integer \(m\ge1\). Let \(W_0:[0,1]^2\to[0,1]\) be a symmetric regular graphon of positive degree \(\rho_0\), and suppose \(\rho_0\) is a simple eigenvalue of its integral operator \(T_0\). There is a neighborhood of \(W_0\) in cut distance such that every graphon \(W\) in the neighborhood and every tree \(H\) with \(E\ge m+1\) edges satisfy
\[
       t(H,W)^{1/E}\ge t(P_{m+1},W)^{1/m}.
\]
Here \(P_{m+1}\) has \(m\) edges. Inequality is strict if \(W\) is nonregular, and is an equality if \(W\) is regular. For fixed \(m,W_0\) the neighborhood is uniform over all source trees \(E\ge m+1\), but not asserted uniform in \(m,W_0\). No uniform degree closeness of \(W\) to \(W_0\) is assumed, and the host may be disconnected. This does not compare a larger source tree to the path on arbitrary hosts.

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
That is, their contribution to the respective tree log-density is \(\langle r_s,Q_H(S)r_s\rangle\); no centering of \(r_s\) is required. We claim \(Q_H(s)/E-Q_{P_{m+1}}(s)/m>0\) throughout \([-1,1]\) for \(m\) odd and \(E\ge m+1\).

To see this, set \(c_v=d_v-2,\ S_H(s)=\sum_{u,v}s^{d_H(u,v)},\ V_H(s)=\sum_{u,v}c_uc_vs^{d_H(u,v)}\), with \(s^0=1\). Every unordered vertex pair at distance \(j\ge2\) has a unique first and last edge, and conversely every unordered pair of distinct edges comes from the two outer endpoints of its connecting path. Hence \(S_H(s)=E+1+2Es+2s^2Q_H(s)\). Grouping charges by levels about a vertex gives
\[
 \sum_u c_us^{d_H(u,v)}=-2+\frac{1-s}{s}\sum_{u\ne v}s^{d_H(u,v)}
\]
since the level-\(j\) charge is \(N_{j+1}-N_j\) for \(j\ge1\) and the root charge is \(N_1-2\). Applying this twice, using \(\sum c_v=-2\), yields the polynomial identity
\[
              \tfrac12(V_H(s)-4)=-E(1-s)+(1-s)^2 Q_H(s).
\]
We now prove a stronger charge inequality that handles negative spectrum without losing a factor of two. Give every source edge its own parameter \(s_e\in[-1,1]\) and put
\[
 V_H((s_e))=\sum_{u,v}c_uc_v\prod_{e\in P(u,v)}s_e .
\]
The difference \(V_H((s_e))-2-2\prod_e s_e\) is affine separately in every \(s_e\), so its minimum on the cube occurs at a signed corner. At a corner \(s_e\in\{-1,1\}\), choose vertex signs \(\sigma_v\in\{-1,1\}\) such that \(s_{uv}=\sigma_u\sigma_v\) for each edge; this is possible by propagating signs along a rooted tree. Hence \(V_H=(\sum_v c_v\sigma_v)^2\). If \(\prod_e s_e=-1\), the comparator is zero. If \(\prod_e s_e=1\), an even number of edges cross between the two vertex-sign sets. The odd-sign set \(U=\{v:\sigma_v=-1\}\) therefore has \(\sum_{v\in U}c_v\) even, since this sum is congruent to the crossing count modulo two. Consequently \(\sum_v c_v\sigma_v=-2-2\sum_{v\in U}c_v\equiv2\pmod4\), with square at least four. This proves \(V_H(s)\ge2+2s^E\) throughout \([-1,1]\) by taking all parameters equal to \(s\).

For \(0\le s<1\), \((1-s^E)/E<(1-s^m)/m\) because the averages of the first terms of the decreasing geometric sequence strictly decrease with the length. For \(s<0\) and \(m\) odd, the same strict inequality holds: the numerator for \(E\) is at most \(1+|s|^m=1-s^m\), and \(E>m\). The charge identity and the path equality \(V_{P_{m+1}}(s)=2+2s^m\) give the strict polynomial gap for all \(s<1\). At \(s=1\) the gap also holds because \(Q_H(1)=\binom E2\).

In fact the gap is at least \(1/(4m(m+1))\). For \(s<0\), the difference of the two normalized quantities \((1-s^m)/m-(1-s^E)/E\) is at least \((E-m)/(mE)\), and the charge identity divides this by \((1-s)^2\le4\). For \(0\le s<1\) the difference is \(\int_s^1 x^{m-1}(1-x^{E-m})\,dx\). Bound \(1-x^{E-m}\ge1-x\), set \(x=s+(1-s)y\ge y\), and divide by \((1-s)^2\) to obtain \(\int_0^1 y^{m-1}(1-y)\,dy=1/(m(m+1))\). The value at \(s=1\) is \((E-m)/2\).

By the spectral theorem the small-part normalized difference is bounded below by a positive constant times \(\|r_s\|_2^2\), because \(S\) is a symmetric Markov operator whose spectrum lies in \([-1,1]\) and the continuous polynomial difference has a strictly positive minimum there. Together with the large-part bound and the uniform \(O_{H,W_0}(\sqrt\delta\|r\|_2^2)\) error, this proves strict inequality when \(r\ne0\) and \(\delta\) is sufficiently small depending on fixed \(H,m,W_0\). If \(r=0\), then \(W\) is regular and all per-edge tree densities equal its edge mean.

## 3. Uniformity over source trees and cut-metric form

For a uniform large-\(E\) tail, use the elementary stationary Perron bound. Let \(\rho\) be the Perron eigenvalue of \(T\), and \(f\ge0\) an \(L^2\)-unit Perron eigenfunction. It satisfies \(\|f\|_\infty\le1/\rho\), since \(W\le1\) and \(\int f\le1\). Generate a homomorphism from a rooted source tree by the reversible Markov edge kernel \(W(x,y)f(y)\mu(dy)/(\rho f(x))\) on the positive support of \(f\), starting the source root from \(f^2\mu\). Its marginals are \(f^2\mu\), and Jensen on the reciprocal labeling likelihood gives \(t(H,W)\ge\rho^E e^{-D}\), where \(D=\int f^2\log f^2\,d\mu\). This remains a lower bound if \(f\) has zeros, because one counts only maps in its positive support, and \(f^2\log f^2\) is integrable with its continuous value at zero. If \(A=(\int f)^2\), Taylor's upper bound for \(x^2\log x^2-x^2+1\) at one gives \(D\le4(1+\log\|f\|_\infty)(1-A)\).

Simplicity and isolation of the top eigenvalue of the compact \(T_0\) imply, by operator-norm perturbation, that in a sufficiently small neighborhood \(\rho\ge\rho_0/2\) and the upper non-Perron eigenvalue ratio, truncated below at zero, is at most a fixed \(\tau<1\). Odd path spectral powers therefore give \(t(P_{m+1},W)/\rho^m\le1-(1-A)(1-\tau^m)\). Thus \(E\ge Cm\), with \(C=\max(2,4(1+\log(2/\rho_0))/(1-\tau^m))\), gives uniform domination and strictness for \(A<1\) by \(-\log(1-z)>z\) when \(z>0\). If \(A=1\) the eigenfunction is constant and \(W\) is regular. There are only finitely many source isomorphism types with \(m+1\le E<Cm\). Taking the minimum of their operator-norm neighborhoods from Section 2 gives the stated uniformity.

Finally, small cut norm gives small operator norm for bounded kernels. Indeed for real unit \(L^2\) test functions truncate them at magnitude \(L\); the change in the bilinear form is \(O(1/L)\) using the bounded kernel and tail \(L^1\) norms, and the truncated form is at most \(4L^2\|W-W_0\|_\square\) by layer-cake applied to their positive and negative parts. Taking \(L=\|W-W_0\|_\square^{-1/3}\) suffices, and homomorphism densities are unaffected by the relabeling in cut distance. This establishes a full cut-metric neighborhood with no degree or pointwise graphon regularity requirement on perturbations.

Context: [Behague–Crudele–Noel–Simbaqueba](https://arxiv.org/abs/2305.16542) poses the eventual even-path domination question. Stationary Perron entropy supplies the separated-host large-source tail; earlier private neighborhood proof used pointwise smallness of root log-variation. The star/path/branch support expansion and the split of concentrated versus spectral defects remove this pointwise condition. No arbitrary-host comparison, \(m\)-uniform neighborhood, novelty priority, or external review is claimed.


This improves the [cut-neighborhood coefficient-two result](../regular-cut-neighborhood-4161/theorem.md). The new step is the signed-corner bound on the source-charge polynomial; the support expansion and Perron uniform tail are unchanged. The fixed-source conclusion does not require the base Perron eigenvalue to be simple; simplicity is used for the uniform all-source tail.


## Threshold and parity checks

The strict cutoff cannot be lowered below \(m+1\) in every cut neighborhood of a positive regular base. On a block of mass \(1-\epsilon\) put a rescaled copy of \(W_0\) and set all other pairs to zero. These nonregular graphons approach \(W_0\) in \(L^1\) (dilation is continuous in \(L^1\), for example by approximation by interval step functions). Every tree of \(E\) edges then has density \(\rho_0^E(1-\epsilon)^{E+1}\). Thus \(E<m\) gives the opposite strict inequality, and \(E=m\) can give equality even on nonregular hosts. This does not rule out a non-strict statement for equal-size sources.

Odd \(m\) is essential. If the target has \(m=2j\) edges, a complete bipartite host with side masses \(a,1-a\) gives \(t(P_{m+1})^{1/m}=\sqrt{a(1-a)}\). An odd longer path, of edge count \(E>m\), has normalized density \(\sqrt{a(1-a)}[2\sqrt{a(1-a)}]^{1/E}\), strictly smaller for \(a\ne1/2\). Such hosts are arbitrarily cut-close to the balanced regular complete bipartite graphon.

The signed-corner estimate and its use in the uniform cut-neighborhood argument were independently checked internally.


**Prior result on the scalar distance polynomial.** Julien Weibel, [*Ergodic theorem for branching Markov chains indexed by trees with arbitrary shape*, Lemma 1.5](https://arxiv.org/abs/2403.16505) ([journal version](https://www.cambridge.org/core/journals/journal-of-applied-probability/article/abs/ergodic-theorem-for-branching-markov-chains-indexed-by-trees-with-arbitrary-shape/855160246349B3F771678098B27874FD)), already proves that the path minimizes the Hosoya–Wiener polynomial of a fixed-order tree for every scalar in \([-1,1]\), with strictness at the interior nonzero scalars for nonpaths. Via the charge identity this supplies another route to the scalar inequality used here. The signed-corner argument above is an alternative derivation in independent edge parameters; no novelty is claimed for Weibel’s scalar conclusion. The result here is its application to the homomorphism comparison in a cut neighborhood, with the support expansion and uniform large-source argument.
