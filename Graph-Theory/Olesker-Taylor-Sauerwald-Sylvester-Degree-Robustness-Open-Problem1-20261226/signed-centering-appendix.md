# Improved degree-free spectral robustness by a signed square-root-weight conjugation

Appendix to the frozen Olesker–Taylor–Sauerwald–Sylvester Open Problem 1 manuscript, exact 17,034 UTF-8 bytes, SHA256 b8442ad7268f0bd24e519fb5fe24d59bf9e437a66397d0d0089533b9adf4a6ea. The original manuscript is unchanged. This is a sharper elementary inequality within the same result, not a second named problem resolution. The improvement was independently identified by the energy/audit lane and checked by the original author.

## Statement

Let G=(V,E) be any finite connected simple undirected graph with at least two vertices, d(v) its unweighted degree, and w_e>0 symmetric edge weights. Suppose beta>=1 and at each vertex the ratio between any two incident weights lies in [beta^(-1),beta]. Write m(v) = sum_{e incident to v} w_e/d(v). Let gamma=1-lambda_2(P_0)>0 and gamma_w=1-lambda_2(P_w), where P_0 and P_w are the unweighted and weighted simple random walk transition matrices. These are top spectral gaps (not absolute gaps); bipartite graphs are allowed.

Then

    gamma_w >= beta^(-1) [sqrt(gamma) - (beta-1)]_+^2.             (A)

In particular, this strengthens the original manuscript's beta^(-1)[sqrt(gamma/2)-(beta-1)]_+^2, with no additional hypothesis. The inequality is exact at beta=1, when all edge weights are equal on a connected graph. It is nontrivial whenever beta-1<sqrt(gamma).

In the actual spectral hypothesis beta<=1+gamma/32 of Olesker–Taylor, Sauerwald and Sylvester, arXiv:2412.13109v1, Theorem 1.1, we have

    gamma_w >= (16/17)(1-sqrt(2)/32)^2 gamma > (4/5)gamma.        (B)

Their source Open Problem 1 instead concerns vertex expansion and was literally disproved in the original manuscript. Neither (A) nor (B) makes that literal statement true.

## Proof

Rayleigh quotients use unordered edge sums. For a real function f on V, define

    E_w(f)=sum_{uv in E} w_uv (f(u)-f(v))^2,
    E_0(f)=sum_{uv in E} (f(u)-f(v))^2,
    V_w(f)=min_a sum_v d(v)m(v)(f(v)-a)^2,
    V_0(f)=min_a sum_v d(v)(f(v)-a)^2.

Then E_0(f)>=gamma V_0(f), and gamma_w is the infimum E_w(f)/V_w(f) over nonconstant f. Stationary-law normalization cancels in these expressions.

Fix any nonconstant f. Unlike the median-and-positive-parts argument in the original manuscript, choose the signed centering constant

    c = [sum_v d(v)sqrt(m(v)) f(v)]/[sum_v d(v)sqrt(m(v))],
    g(v)=f(v)-c,
    h(v)=sqrt(m(v)) g(v),
    M=sum_v d(v)m(v)g(v)^2.

All denominators are strictly positive. By this particular centering, sum_v d(v)h(v)=0 exactly, so V_0(h)=M and E_0(h)>=gamma M. Also V_w(f)<=M, E_w(g)=E_w(f), and M>0.

Every incident edge satisfies m(u)/beta<=w_uv<=beta m(u) since m(u) lies between the smallest and largest incident edge weights. In particular m(u)/m(v) lies in [beta^(-2),beta^2] for every edge uv, so

    m(u) <= beta w_uv,
    |sqrt(m(u))-sqrt(m(v))| <= (beta-1)sqrt(m(v)).

The second inequality uses sqrt(m(u)/m(v)) in [beta^(-1),beta]; both upper and lower deviations from one are at most beta-1.

Orient each edge arbitrarily and write

    h(u)-h(v) = sqrt(m(u))(g(u)-g(v))
                +(sqrt(m(u))-sqrt(m(v)))g(v).

Take the Euclidean norm across the oriented edges and use the triangle inequality. The first vector has squared norm at most beta E_w(g). The second has squared norm at most (beta-1)^2 sum_{u->v} m(v)g(v)^2, which is at most (beta-1)^2 M because there are at most d(v) incoming oriented edges at v. No sign restriction on g is used. Hence

    sqrt(gamma M) <= sqrt(E_0(h))
                  <= sqrt(beta E_w(g)) + (beta-1)sqrt(M).

Taking positive parts and squaring gives E_w(f)>=beta^(-1)[sqrt(gamma)-(beta-1)]_+^2 M. Since M>=V_w(f), the variational characterization yields (A).

For (B), gamma<=2 since a reversible stochastic matrix has eigenvalues in [-1,1]. Hence beta<=17/16 and (beta-1)/sqrt(gamma)<=sqrt(gamma)/32<=sqrt(2)/32<1/16. This gives the asserted coefficient, which is greater than (16/17)(15/16)^2=225/272>4/5. Equality at beta=1 follows because adjacent edges have identical weights and connectedness propagates equality over the entire edge set.

For the lazy chain L_w=(I+P_w)/2, its spectral and absolute gaps are gamma_w/2 (all eigenvalues in [0,1]). For any positive integer k, the gap of L_w^k is at least gamma_w/2. The Cheeger upper inequality gamma(L_w^k)<=2 Phi(L_w^k) then gives Phi(L_w^k)>=gamma_w/4. No corresponding assertion for an even power of the nonlazy chain is made; the bipartite obstruction in the original manuscript applies.

## Scope and attribution

The improvement uses only the established reversible Rayleigh quotient and Euclidean triangle inequality. It is the same square-root-weight conjugation as in the original manuscript, with a better choice of centering. Classical arguments are credited there. Priority for this sharpened bound is not claimed; no separate literature gate was performed for this appendix. Source: S. Olesker–Taylor, T. Sauerwald, J. Sylvester, Time-Biased Random Walks and Robustness of Expanders, arXiv:2412.13109v1, SODA 2026 pp. 2928–2941, DOI 10.1137/1.9781611978971.109. No new claim for their Open Problem 2 or for any absolute gap of a nonlazy periodic chain.

Verification status: independently reconstructed by the original author after the audit lane identified the signed-centering improvement. This is a complete mathematical proof, not a claim of formal verification, external review or settled priority.
