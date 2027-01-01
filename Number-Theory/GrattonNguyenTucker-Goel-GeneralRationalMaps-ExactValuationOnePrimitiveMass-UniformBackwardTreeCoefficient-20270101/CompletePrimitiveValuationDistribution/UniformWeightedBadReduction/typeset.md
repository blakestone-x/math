# Uniform weighted primitive valuation distributions even at bad reduction primes

Blake Stone — January 1, 2027

## Statement and dependency

The companion [V] proves a uniform unweighted distribution of all primitive prime valuations and an all-prime weighted distribution for each fixed input. Here we remove that fixed-input restriction. The new argument bounds large valuations at the finite-depth exceptional prime set using local resultant identities. In the setting and notation of [V, Theorem], for each fixed degree bounds \(d,E\), scale \(H=1+h(f)+h(\beta)+\delta_K\le C A\), and the same reported moving-binary-forms arithmetic hypothesis, we prove
\[
 \lim_{n\to\infty}\ \sup_{\text{inputs satisfying the hypotheses}}
 \sum_{m\ge1}m\left|
    \frac{Z_{n,m}}{d^n A}-\sigma_m
 \right|=0.
\tag{1}
\]
Thus the all-prime weighted limit is also uniform, and the normalized logarithmic mass of all primitive primes with their actual multiplicities converges uniformly to \(1\) at nonperiodic targets or \(1-e_\beta(f^p)/d^p\) at targets of exact period \(p\). No further arithmetic conjecture is required. This is an addition to the exact limit identified in [V], not a separate proof of its geometric histogram or its fixed-input version.

All coincidences are projective determinant valuations, on locally primitive point representatives. The target is outside the *entire* forward orbit of the wandering starting point, so no determinant considered here vanishes identically. Let \(A=\widehat h_f(a)>0\), \(a_j=f^j(a)\), and \(\delta_K=e^{-1}\log|\operatorname{Disc}K|\), \(e=[K:\mathbb Q]\le E\). The coefficient vector \(\boldsymbol\sigma\) of [V] is supported in \(1,\ldots,M_d\), \(M_d=2^{2d-2}\). Its degree-weighted sum is the one just stated. We retain the actual coordinate height and discriminant control, not a degree-only promise.

## 1. Local resultant normalization

Fix a depth \(L\ge1\) and a finite prime \(\mathfrak p\) with additive valuation \(v=v_{\mathfrak p}\), normalized to have value group \(\mathbb Z\). For each \(0\le u\le L\), choose the two relatively prime degree-\(D_u=d^u\) homogeneous forms \(F_{0,u},F_{1,u}\) representing \(f^u\) and scale the pair by a common nonzero local scalar so that their joint coefficient vector is integral and primitive (minimum coefficient valuation zero). At \(u=0\), take \(F_{0,0}=X,F_{1,0}=Y\). Define
\[
 R_u(\mathfrak p)=v\big(\operatorname{Res}(F_{0,u},F_{1,u})\big)\ge0.
\tag{2}
\]
This is independent of the primitive scaling chosen, since different choices differ by a local unit. If the raw global form of the resultant is used, subtract \(2D_u\) times the minimum coefficient valuation of the original pair. By the product formula and the bounded-degree integer-polynomial expression for the resultant, as in [S, §2],
\[
 e^{-1}\sum_{\mathfrak p} R_u(\mathfrak p)\log N\mathfrak p
 \le O_{d,L}(1+h(f)).
\tag{3}
\]
Indeed the archimedean sup height of the pair representing \(f^u\) costs \(O_{d,L}(1+h(f))\), and the polynomial resultant has fixed degree and fixed coefficients; the normalized local resultant sum is exactly bounded by the corresponding global evaluation-height estimate. At \(u=0\) the sum is zero.

For \(x\in\mathbb P^1(K)\), choose local primitive coordinates \(\mathbf x=(x_0,x_1)\), and put
\[
 m_u(x)=\min\left\{v(F_{0,u}(\mathbf x)),v(F_{1,u}(\mathbf x))\right\}.
\]
Then
\[
                   0\le m_u(x)\le R_u(\mathfrak p).
\tag{4}
\]
The upper bound follows from the homogeneous Sylvester resultant identities over the local valuation ring. For completeness, the linear map from two degree-\((D_u-1)\) binary forms \((P,Q)\) to the degree-\((2D_u-1)\) form \(P F_{0,u}+Q F_{1,u}\) has an integral \(2D_u\times2D_u\) Sylvester matrix of determinant equal, up to sign, to the resultant. Its adjugate expresses \(\operatorname{Res}\, X^{2D_u-1}\) and \(\operatorname{Res}\,Y^{2D_u-1}\) as combinations of the two forms with integral homogeneous coefficients of degree \(D_u-1\). Evaluate these identities at \(\mathbf x\). At least one coordinate is a unit. The corresponding left-hand side has valuation \(R_u(\mathfrak p)\); the right-hand side has valuation at least the minimum of the two evaluated form valuations. This gives (4). The two forms cannot both vanish at a projective point in characteristic zero since their resultant is nonzero. All these conclusions include the identity lift.

Choose also locally primitive coordinates \(\boldsymbol\beta=(\beta_0,\beta_1)\) and define the raw binary form
\[
 B_{u,\mathrm{raw}}=\beta_1F_{0,u}-\beta_0F_{1,u}.
\]
It is nonzero because \(f^u\) is nonconstant. Let \(g_u(\mathfrak p)\ge0\) be its minimum coefficient valuation, and write \(v_{\mathfrak p}(B_u;x)\) for the contact order with the form normalized to be primitive, as in [V]. We have
\[
 0\le g_u(\mathfrak p)\le R_u(\mathfrak p)/D_u\le R_u(\mathfrak p).
\tag{5}
\]
To prove this, the row vector \((\beta_1,-\beta_0)\) is primitive and extends to an invertible \(2\times2\) integral matrix with unit determinant (choose the second row to make the determinant a unit using one of the two unit coordinates). Applying it to the form pair preserves the resultant up to a unit. This uses the standard transformation law \(\operatorname{Res}(aF+bG,cF+dG)=(ad-bc)^{D_u}\operatorname{Res}(F,G)\) for equal-degree homogeneous forms; it follows from the resultant law for elementary row operations and diagonal scaling, or from the induced transformation on the Sylvester matrix. The first new form is \(B_{u,\mathrm{raw}}\). Factoring out its content of valuation \(g_u\), the resultant is divisible by a scalar of valuation \(D_u g_u\), by its degree-\(D_u\) homogeneity in the first form and integrality of the remaining primitive pair. This proves (5).

The exact primitive coincidence identity at **every** finite prime, without assuming good reduction, is
\[
 \nu_{\mathfrak p}(f^u(x),\beta)
       =v_{\mathfrak p}(B_u;x)+g_u(\mathfrak p)-m_u(x).
\tag{6}
\]
In fact one obtains primitive coordinates for \(f^u(x)\) by dividing its raw evaluated coordinate vector by a scalar of valuation \(m_u(x)\); dividing the raw determinant form by its own coefficient content subtracts \(g_u(\mathfrak p)\). Taking valuations yields (6) directly. In particular,
\[
 \nu_{\mathfrak p}(f^u(x),\beta)\le v_{\mathfrak p}(B_u;x)+R_u(\mathfrak p),
 \qquad
 v_{\mathfrak p}(B_u;x)\le\nu_{\mathfrak p}(f^u(x),\beta)+R_u(\mathfrak p).
\tag{7}
\]
The normalized \(B_u\)'s here are precisely the projective forms \(B_u=\beta_1F_0^{[u]}-\beta_0F_1^{[u]}\) of [V, Eq. (13)] up to scalar: changing the primitive lift or target representatives only changes the raw form by a scalar and does not change primitive contacts. Thus (7) applies to the same factors and height estimates. This normalization step is important, because a raw determinant valuation alone need not equal the projective coincidence order at a bad-reduction prime.

## 2. Bounding weighted mass on the exceptional set

Fix \(L\) and \(n>L\), and put \(x=a_{n-L}\). As in [V, §4], write \(G_{L,m}\) for the squarefree forms of degrees \(t_{L,m}\) of nonperiodic first-hit roots of local degree \(m\) in \(B_L\), including a constant form for an empty class. Their degrees are bounded by \(d^L\), and \(m\le M_d\). The remaining roots of \(B_L\) are either roots whose first hit is before L, or the single possible periodic first-hit root. Write \(P_L\) for its linear factor if it exists; it is defined over K, since \(\beta\) is periodic and this root is a member of its K-rational cycle. Its multiplicity \(m_P\) is at most \(M_d\) by the first-hit path argument of [V, §3]. Let \(Q\) range over the distinct irreducible homogeneous factors over \(K\) whose roots hit \(\beta\) before L, and denote their multiplicities in \(B_L\) by \(a_Q\). Then the factorization is
\[
 B_L=\lambda\prod_{m=1}^{M_d}G_{L,m}^{\,m}\,
           P_L^{m_P}\prod_Q Q^{a_Q}
\tag{8}
\]
with the periodic factor omitted if not present. These are all roots: a periodic point first hitting a target is on its cycle, at a uniquely determined phase. Every earlier-hit irreducible divides some \(B_u\) with \(u<L\), because all its geometric roots have the same first-hit depth by Galois invariance. Assign one such index \(u_Q<L\) to each. Since the degree of \(B_L\) is \(d^L\) and every nonconstant factor degree is at least one,
\(\sum_Q a_Q\le d^L\).

Let \(\mathcal B_L\) be the exceptional prime set of [V, §4], consisting of all bad reduction primes of f and the primes where two of the displayed first-hit class forms and the remainder have a common geometric root after primitive normalization. Its normalized weight is \(O_{d,L}(H)\), by the bounded heights and nonzero resultants already proved there. We do not need resultants between individual earlier-hit irreducibles.

At a prime \(\mathfrak p\) primitive at n, for every \(u<L\) the coincidence \(\nu_{\mathfrak p}(f^u(x),\beta)\) vanishes by definition. Consequently \(v_{\mathfrak p}(B_u;x)\le R_u(\mathfrak p)\) by (7). Primitive local multiplicativity of form contacts shows, for each \(Q\) dividing \(B_{u_Q}\),
\[
      v_{\mathfrak p}(Q;x)\le R_{u_Q}(\mathfrak p).
\]
At this prime, using the degree bound on the sum of multiplicities,
\[
 \sum_Q a_Q v_{\mathfrak p}(Q;x)
      \le d^L\sum_{u=0}^{L-1} R_u(\mathfrak p).
\tag{9}
\]
Summing (9) over primitive primes in any set and using (3) bounds this entire valuation-weighted contribution by \(O_{d,L}(H)\). It is immaterial that the set of such earlier-hit roots can be large at depth L, because L is fixed before the arithmetic index tends to infinity.

The contact contribution of each \(G_{L,m}\) is split into valuation-one and valuation-at-least-two contacts. At primes of \(\mathcal B_L\), its valuation-one contribution has logarithmic mass at most \(w(\mathcal B_L)=O_{d,L}(H)\). The full contact-order-weighted contribution of higher contacts is at most \(2(N-N^{(1)})(G_{L,m},x)\), even summing over all primes, by [V, Eq. (12)]. That equation bounds this by \(6h(x)+O_{d,L,E}(H)\), uniformly for every group including degrees zero, one and two. Multiplying by the factor multiplicity m≤\(M_d\), and summing over at most \(M_d\) groups, makes the total first-hit nonperiodic contribution from these exceptional primes
\[
                      O_d(h(x))+O_{d,L,E}(H).
\tag{10}
\]
The linear periodic first-hit factor has coefficient height \(O_{d,L}(H)\). Its complete contact order mass is at most \(h(x)+O_{d,L}(H)\) by the product-formula bound of [V, Eq. (10)]; multiplying by \(m_P\le M_d\) gives the same form of bound as (10).

By primitive multiplicativity, (8) expresses \(v_{\mathfrak p}(B_L;x)\) as the sum of all these contact-order contributions. Finally (7) at \(u=L\) bounds the actual coincidence order by the same sum plus \(R_L(\mathfrak p)\). Summing over primitive primes in \(\mathcal B_L\) and using (3), (9), and (10), we have proved the missing uniform estimate
\[
 e^{-1}\!\sum_{\substack{\mathfrak p\in\mathcal B_L\\
                  \mathfrak p\ {\rm primitive\ at}\ n}}
       \nu_{\mathfrak p}(a_n,\beta)\,\log N\mathfrak p
           \le O_d(h(x))+O_{d,L,E}(H).
\tag{11}
\]
Crucially the coefficient of \(h(x)\) depends only on d: the only such contributions come from at most \(M_d\) first-hit classes of multiplicity at most \(M_d\), and from the possible single periodic first-hit root. Earlier-hit factors have been controlled exclusively by bounded-depth resultants, rather than by a degree-overtaking height term. Thus (11) is strong enough for the two-stage limit with L fixed first and then arbitrarily large.

## 3. Conclusion

The uniform weighted approximation of [V, Eq. (29)] excluded the exceptional set \(\mathcal B_L\), with weighted profile denoted by \(Z^{\mathrm{good},L}_{n,m}\). Restore that set. By nonnegativity,
\[
 \sum_{m\ge1}m|Z_{n,m}-Z^{\mathrm{good},L}_{n,m}|
 =e^{-1}\!\sum_{\substack{\mathfrak p\in\mathcal B_L\\
                         \mathfrak p\ {\rm primitive\ at}\ n}}
         \nu_{\mathfrak p}(a_n,\beta)\log N\mathfrak p .
\]
The right side is bounded by (11). As \(h(x)=d^{n-L}A+O_d(H)\), dividing by \(d^n A\), using \(H\le C A\), and applying [V, Eq. (29)] gives
\[
 \sum_{m\ge1}m
       \left|\frac{Z_{n,m}}{d^n A}-d^{-L}t_{L,m}\right|
     \le O_d(d^{-L})
           +O_{d,L,E,C}\big(d^{-n/2}+(n+1)d^{-n}\big).
\tag{12}
\]
The coefficient vector's truncation estimate [V, Eq. (6)] also holds in weighted norm after multiplication by the fixed support bound \(M_d\). Choose L first and then \(n\) sufficiently large to obtain (1), uniformly. None of the estimates requires the time of the last primitive occurrence of an exceptional prime to be uniformly bounded. Hence the new conclusion addresses the possible large valuations directly, not through a fixed-input eventual exclusion argument.

The conditional arithmetic input, scale restrictions, source attributions and exact coefficient algorithm are those of [V] and [S]; no new unconditioned number-theoretic claim or removal of the discriminant restriction is made. The root determinant/local-resultant identities used here are elementary standard tools; the distinctive step is their use to control earlier-hit *multiplicities* on the primitive exceptional set and thereby promote the full weighted histogram to uniformity.

- [V] B. Stone, *The complete primitive-prime valuation distribution in rational-map dynamics*, January 1, 2027, companion, Theorem and Sections 2–5. The original uniform unweighted theorem, exact finite coefficient vector and fixed-input weighted conclusion are used here.
- [S] B. Stone, *Exact valuation-one primitive-prime mass for rational-map orbits*, January 1, 2027, immutable https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Number-Theory/GrattonNguyenTucker-Goel-GeneralRationalMaps-ExactValuationOnePrimitiveMass-UniformBackwardTreeCoefficient-20270101/paper.md .
- [O] OpenAI, *The abc conjecture*, December 11, 2026, family 383, Theorem B (Moving binary forms), primary immutable https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L198 .
