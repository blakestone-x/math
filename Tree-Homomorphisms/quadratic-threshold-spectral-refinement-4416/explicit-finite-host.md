# Explicit finite simple counterexample hosts for the quadratic lower family

This is an independent dual-certificate sequel to [quadratic lower theorem](../quadratic-threshold-lower-4415/theorem.md). It proves true nondomination directly by constructing weighted path-block models and finite simple equitable realizations, without invoking necessity of the Kopparty–Rossman forest LP. No new constant claim. It may be useful for external reproducibility.

Use the notation of the spectral-strengthened theorem: m=2H+1 with H≥4, 1≤p<rho_H, source spider p length-two arms, one length-one arm, one length-L arm with L≥3, E=2p+1+L, e=E/m<(p+2)/2. Fold the target path and reindex its colors by the two-step order sigma. Every ordinary source-to-original-target map induces a folded map; we will work with the latter, and all estimates hold individually for each such map (no certificate assumed).

## 1. A strictly separating charge functional

For a deterministic folded map f, let h be the hub's order index and Q_i its original source charge summed at order index i. Thus p at h, negative one at each leaf, zeros elsewhere. At cut k≥1 in the two-step order, the net outward crossing of each length-two arm is at most its hub indicator at k because each arm's endpoint is either the same state or adjacent state. Summing over p such arms and subtracting the short leaf and long leaf charges gives
\[
 \sum_{i\ge k}Q_i\le p\,1_{\{h=k\}}-1_{\{h\le H-k\}}.
 \tag{1}
\]
The second term is valid because the one-edge leaf's order index sum with h is H or H+1. This is the same transport inequality as in the necessity proof, before taking expectations.

Let n=H−1, M_{kj}=1_{k+j≤H} for k,j=1,…,n. Since p<rho(M) and M is primitive (irreducible with loop at index1), choose a positive integer vector v with Mv>pv entrywise; concretely take v=M^t 1 for sufficiently large t, as Perron convergence gives the strict inequality eventually. Alternatively rational approximation to the positive Perron eigenvector and clearing denominators suffices. Define integer weights in sigma order
\[
 a_i=\sum_{k=1}^{\min(i,H-1)} v_k,\quad i=0,\ldots,H .
\]
In particular a_0=0. Sum (1) with weights v_k, k=1,…,H−1. The functional A(f)=Σ_i a_i Q_i then satisfies
\[
 A(f)\le
 \begin{cases}
 -\sum_kv_k\le-1,&h=0,\\
 p v_h-(Mv)_h\le-1,&1\le h\le H-1,\\
 0,&h=H.
 \end{cases}
 \tag{2}
\]
So it is nonpositive on every map, strictly negative unless hub order H, i.e. original folded color1.

For the following two functionals only, use the original folded colors:
B(f)=sum of charges at folded colors ≥1 other than color1, and C(f)=charge at color1.
If hub is at1 then B≤0, with B=0 iff no leaf occupies any other positive folded color. If also B=0, the p length-two leaves must be at1 and the short leaf at0. Therefore C≤0, with C=0 iff the long leaf is also at0. For hub outside1, B≤p, C≤0. For hub at1 and B≤−1, C≤p. Choose integer K_B=p+1 and K_A=pK_B+1. Then
\[
 P(f)=K_A A(f)+K_B B(f)+C(f)\le0
\]
for every folded map, with strict inequality (at most −1) unless all the forced good placements hold. In fact if hub not1, (2) gives P≤−K_A+pK_B<0; if hub1 and B<0 then P≤−K_B+p<0; otherwise C≤0. Under all good placements A=0 as well, so P=0. This is a linear functional of charge with nonnegative integer coefficients on folded colors and coefficient0 at bottom.

Scale this functional by an even integer K>8e; write its nonnegative even integer vertex coefficients as a*_i in original folded order. Then every bad map has Σ a*_i Q_i≤−K, and every good map has weighted charge zero.

## 2. Explicit monomial path host

Use unfurled target path vertices x=0,…,m as types. Give type x exponent a_x=a*_{min(x,m−x)}. In particular a_0=a_m=0. For an adjacent path edge xy define C_xy=1 if its folded edge is one of the first two ordinary edges 0–1 or 1–2, and C_xy=0 otherwise. Exactly four original path edges have C_xy=1. Choose an integer baseline T0≥max_x a_x, and put
\[
 b_{xy}=T_0+C_{xy}-(a_x+a_y)/2\ge0
\]
(integers since the a's even). For rational 0<ε<1, assign type masses μ_x=ε^{a_x}/Z, where Z=Σ_x ε^{a_x}. Assign host cross-type edge probabilities ε^{b_xy} exactly on adjacent path types, and zero on other pairs (including within types). Let W_ε be this finite weighted graphon on type masses.

For any nontrivial tree F, its density is
\[
 t(F,W_\varepsilon)=Z^{-|V(F)|}
 \sum_{f\in\operatorname{Hom}(F,P_{m+1})}\varepsilon^{\mathcal E(f)},
 \quad
 \mathcal E(f)=\sum_v a_{f(v)}+\sum_{uv}b_{f(u)f(v)} .
\]
For the target P itself the identity homomorphism has exponent mT0+4, since the target charges are −1 at endpoints (weights zero) and zero elsewhere. Thus \(t(P,W_\varepsilon)\ge Z^{-(m+1)}\varepsilon^{mT_0+4}\).

For source S, the charge identity gives for every map
\[
 \mathcal E(f)=E T_0+N_2(f)-\frac12\sum_i a_i^*Q_i,
\]
where N_2 counts source edges using the first two ordinary folded edges. On a good map all p length-two arms return from hub1 to1, both other leaves at0; its long arm of length at least three uses at least three of the first two edges, so N_2≥2p+4>4e. Weighted charge is zero there. On a bad map the weighted charge penalty is at least K/2>4e, and N_2≥0. Hence in every case
\[
 \mathcal E(f)>E T_0+4e=e(mT_0+4).
\]
All exponents are integers, and so \(m\min\mathcal E(f)-E(mT_0+4)\) is a positive integer at least one. Consequently
\[
 \frac{t(S,W_\varepsilon)^m}{t(P,W_\varepsilon)^E}
 \le Z^{E-m} (m+1)^{m(E+1)}\varepsilon
 \le (m+1)^{(m+1)E}\varepsilon
\]
using E≥m (as in the lower-bound family; the E<m case already has an elementary single-edge host) and Z≤m+1. Choosing, for example, rational \(\varepsilon=(m+1)^{-((m+1)E+1)}\) makes this ratio strictly below one. This exhibits an explicit weighted path-block witness, with no asymptotic ambiguity in choosing ε.

## 3. Exact finite simple host realization

Every μ_x and adjacent weight W_xy=ε^{b_xy} is rational. Choose N a sufficiently large common multiple so block sizes n_x=N μ_x and quotas c_xy=N μ_y W_xy are positive integers for adjacent types. These satisfy c_xy≤n_y and n_x c_xy=n_y c_yx. Build a finite simple graph with disjoint blocks of sizes n_x, no within-block edges or edges between nonadjacent types. Between every adjacent pair, make a biregular bipartite graph with row/column degrees c_xy,c_yx. One explicit construction gives consecutive rows consecutive cyclic intervals of length c_xy in the n_y right vertices, advancing the interval start by c_xy modulo n_y; equality of total degrees ensures every right vertex receives exactly c_yx edges. Rows have no repeats because c_xy≤n_y, and all block pairs are distinct; the result is simple.

For every tree F the normalized homomorphism density in this graph equals \(t(F,W_\varepsilon)\) exactly. Root F, and use the ordinary homomorphism recursion. Leaf count functions are constant on blocks; induction uses the type quotas to show that the normalized sum over child image neighbors equals the weighted operator with entries μ_y W_xy, independently of chosen vertex within type x. Root averaging uses precisely μ_x. Thus the same strict ratio below one holds in this finite simple host.

This explicit construction is extremely large; its purpose is a direct algebraic witness, not an efficient minimal counterexample. The core forcing theorem remains valid by the shorter exact forest LP proof. No additional external novelty claim; independent internal cold audit passed.
