# Fixed-offset Bessel conversion has no endpoint atom

AI-assisted companion dated 27 December 2026. Two independent mathematics/source audits passed; priority provisional.

**Theorem.** For every fixed nonnegative integer a, its Bessel ratio limit P_a satisfies Pr(P_a=1)=0. Consequently the limiting CDF is continuous everywhere and Pr(P_n=1)→0 also follows in the fixed-offset model from weak convergence and the closed-set Portmanteau bound. The latter already has an independent finite-dimensional theorem in Jain–Kwan–Michelen and is not claimed novel; the endpoint atom exclusion for the limiting law is the distinct conclusion.

**Prior inputs.** Bufetov arXiv:1506.07581 (https://arxiv.org/pdf/1506.07581), §1.1 definition and §3.1 Bessel number rigidity theorem, covers every bounded Borel set, including initial intervals. General DPP tail triviality: Osada–Osada, Discrete Approximations of Determinantal Point Processes on Continuous Spaces, DOI10.1007/s10955-017-1928-2, and Lyons arXiv:1807.06167 (https://arxiv.org/abs/1807.06167). Finally Basor–Ehrhardt arXiv:math/0204304 (https://arxiv.org/pdf/math/0204304), Theorem 1.1 Eq.(5), p.2, proves the smooth truncated Bessel determinant asymptotic, with variance integral of frequency times squared cosine-transform. Gorbunov arXiv:2403.16219v2 §5 Proposition 5.1 supplies the determinant representation of scaled Bessel linear statistics. No need for Gorbunov’s stronger Theorem 2.2 norms. All of these inputs are credited, not reproved. The contribution is the convex-dual step and the rigidity/tail argument for conversion. No priority certified.

**Proof.** Let xi_j and xi'_j be independent Bessel point sequences, as in the fixed-offset manuscript, and write r_j=sqrt(xi_j), r'_j=sqrt(xi'_j). In root coordinates the determinantal kernel is the Hankel projection B_{1_[0,1]}, with kernel sqrt(xy) integral_0^1 t J_a(xt) J_a(yt) dt, precisely Gorbunov's §5 normalization. (This follows by change of variable from the standard squared-coordinate kernel.)

For any sequence of increasing positive points xi_j with finite count on bounded intervals and xi_j→infinity, put A(T)=sum_j(T-xi_j)_+. This is the discrete convex dual

A(T)=max_{k>=0}(k T−sum_{j<=k} xi_j)

where the empty sum is zero. Indeed the successive differences are T−xi_j, so the maximum occurs when the differences change sign. Therefore if P_a=1 all bottom sums of xi dominate the primed bottom sums, and A(T)≤A'(T) for every T>0.

Fix a nonzero nonnegative smooth function w compactly supported in (1,2), and define even smooth compactly supported b on R by

b(u)=integral_1^2 w(s)(s−u²)_+ ds.

It is smooth because g(v)=integral_1^2 w(s)(s−v)_+ ds has g''=w on the whole line after extending w by zero and g is linear below 1; composing with u² gives a polynomial near zero. It is zero for |u|≥sqrt2, is real, not constant, and satisfies Basor–Ehrhardt Theorem 1.1 hypotheses (i)–(ii) for every real multiple t b: continuous piecewise C², bounded integrable, vanishing at infinity, and integrable weighted first and unweighted second derivatives. There is no additional Sobolev norm of x b in this source. The determinant at τ=R, symbol a=exp(tb)−1, equals E exp(t sum b(r_j/R)). Indeed the projection B_{1_[0,1]} is Hankel-conjugate to multiplication by 1_[0,1]; multiplication by b(x/R) becomes the dilated operator B_b on support [0,R] under the inverse-scale Hankel dilation. The trace-class determinant equality is Gorbunov §5 Proposition 5.1 (or can be seen by exchanging product factors of the restricted Hilbert–Schmidt operators and applying unitary dilations). Thus, using Basor–Ehrhardt Eq.(5), for every real t the MGF is asymptotic to

exp(t R b_hat(0)−t a b(0)/2+t² V/2),

where V=integral_0^infty x b_hat(x)² dx and b_hat is the source's cosine transform. V finite by smoothness and strictly positive by nonzero L² Fourier transform. For the difference of independent equal-law sums the two linear deterministic terms cancel exactly in the product of MGFs at t and −t, yielding exp(t² V), the MGF of N(0,2V). The ordinary MGF continuity theorem gives convergence without requiring an expectation-centering estimate.

Define D_R=sum_j b(r_j/R)−sum_j b(r'_j/R) for positive integer R. It is exactly R^-2 integral w(s)[A(s R²)−A'(s R²)]ds. On P_a=1 all D_R≤0. The preceding determinant proof gives D_R=>N(0,2V).

For every fixed integer L, write D_R as its exterior part (r_j>L and r'_j>L) plus its initial part. On configurations with finite counts there, the initial part tends as R→infinity to b(0)(N_L−N'_L) by continuity. Number rigidity says these two counts are measurable with respect to the corresponding exterior configurations, modulo completion. Consequently E={limsup_{R integer→∞} D_R>1} belongs to the completed exterior sigma-field for each L. The two colored processes together form a DPP on a disjoint union of two half-lines, kernel block diagonal, locally trace class positive contraction; DPP tail triviality therefore applies to their joint tail. For clarity, the intersection of completed decreasing exterior sigma-fields coincides with the completion of the uncompleted tail modulo null sets: take measurable representatives E_L of E in each field and use limsup E_L. Hence Pr(E)∈{0,1}. The Gaussian limit gives limsup_R Pr(D_R>2)=Pr(N(0,2V)>2)>0, and Fatou on the bounded event complements gives Pr(limsup_R{D_R>2})≥limsup probability. This event is contained in E, so Pr(E)=1. Thus P_a=1 is impossible almost surely, as asserted.

No result on density, exact asymptotic probability at p→1, or all finite-n comparability rate is claimed.
