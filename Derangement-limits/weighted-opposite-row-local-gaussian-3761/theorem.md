# Weighted canonical asymptotics, multivariate CLT, and independent gridding multiplicity for opposite two-row grids

Use the scope and conventions of [3758](https://github.com/blakestone-x/math/blob/cfc7efc74af24c1e842448e80b601df81016574d/Derangement-limits/opposite-rows-blank-spectral-ledger-3758/theorem.md): top occupied cells decreasing, bottom occupied cells increasing, at least one shared column, all-blank columns removed. Give each occupied cell a fixed positive multiplier w_rc. Write a_j for top/shared weights, b_j for bottom/shared weights, and let U,V sum all top and bottom weights. For shared columns j=1,…,s put c_j=√(a_j b_j), σ=Σc_j, Q=Σb_j. Let g>h≥0 be the two eigenvalues of [[U,σ],[σ,V]]. Put α=(s−1)/2. Set Δ=σ^(s−2)∏ c_j, also equal to 1 when s=1. Define the weight of a mark as the product of its cell multipliers over points.

A_n(w) sums the weights over all marked permutations. P_n(w) sums the weights of the minimum-height mark for each positional cut vector of each permutation. N_n(w) sums the weights of one canonical mark per permutation, choosing first minimum height over all marks and then lexicographically smallest positional cut vector. Then
- P_n(w)=A_n(w)−Q A_(n−1)(w) exactly, n≥1;
- 0≤P_n(w)−N_n(w)≤O(e^(−c n)A_n(w)), locally uniformly in positive w;
- A_n(w) ~ C(w) g^n n^(−α) locally uniformly, where C(w)=g/(g−h) [g(g−h)/(4π)]^α /√Δ. Thus N_n(w) ~ C(w)(1−Q/g)g^n n^(−α).

In particular let X count the cells of the canonical gridding of a uniformly chosen unmarked permutation, and take d to be the number of occupied cells. With L(θ)=log g(w_rc=exp θ_rc), µ=∇L(0), and Σ=∇²L(0),
\[
 \frac{X-n\mu}{\sqrt n}\Rightarrow \mathcal N(0,\Sigma).
\]
The only null direction of Σ is the common-scaling/all-ones direction. The same CLT holds under any positive fixed weighted canonical law, taking gradient/Hessian at log w. Cell count proportions there are μ_rc = B_rc p_r q_c/√g, where B_rc=√w_rc on occupied cells and 0 otherwise, and p,q are its positive unit top singular vectors. On the fixed count hyperplane this is a genuinely nondegenerate multivariate law.

Under this same canonical weighted law, let G be the full gridding multiplicity of the permutation. For i,j≥0 let T_(i,j) be g^(−i−j) times the sum over injective choices of i+j shared columns of the product of their top weights for the first i ordered requests and bottom weights for the last j. The limiting tail of G is
\[
  \Pr(G\ge i+1)\longrightarrow
  \frac{T_{i,0}-T_{i,1}}{1-Q/g}.
\]
G is asymptotically independent of the centered Gaussian cell-count vector. This is an exact formula for the limiting tilted law, not an identity of unweighted versus weighted multiplicity when the weights are different.

## 1. Weighted insertion and tilted typicality

By 3758 the height slice of a fixed positional vector is an integer interval or empty. Subtract from all marks every non-minimal member of its interval. A non-minimal member is the upper endpoint of exactly one adjacent-height edge. Deleting the switched point in that edge leaves any size-(n−1) mark plus a specified shared column, and its weight in the upper endpoint is precisely the bottom-cell weight of that column. Thus the weighted subtraction is Q A_(n−1)(w). Canonical global minimum is one of the remaining positional minima, so P_n−N_n is nonnegative and supported on permutations with multiple positional vectors.

For a type γ (normalized cell populations), the two row and column multinomial word systems give exponential rate F(γ)=H(C|R)+H(R|C)+Σ γ_rc log w_rc. For p,q as above define row transitions K_rc = B_rc q_c/(√g p_r) and column transitions J_cr = B_rc p_r/(√g q_c). These each sum to one in the conditioning index, with K_rc J_cr = w_rc/g. Consequently
\[
 F(\gamma)=\log g-\sum_r\gamma_r D(\gamma_{C|r}\Vert K_{r\cdot})-\sum_c\gamma_c D(\gamma_{R|c}\Vert J_{c\cdot}).
\]
Use the convention that empty marginal terms vanish. Equality forces all nonzero row and column masses to propagate across every occupied incident cell, by strict positivity of K and J. Since the graph is connected, equality then enforces the unique γ_rc = p_r B_rc q_c/√g, as follows by equating γ_r K_rc to γ_c J_cr and walking connected paths; normalization fixes the common ratio. For w in a compact neighbourhood of any positive fixed vector, Γ is interior uniformly, and continuity+compactness give a uniform rate gap outside any fixed small neighbourhood of Γ. The multinomial entropy bounds, polynomial number of types and rounding Γ to a nearest type give a uniform exponential probability bound. Conditional words are still independent uniform multiset words since the weight is constant given type. The endpoint-richness event of 3758 then has exponentially small complement, locally uniformly, by the same without-replacement estimate. Its geometric pinning proof is independent of weights. Every mark of a permutation with two positional vectors is thus atypical; summing weights of those positional minima is bounded by the weighted total of atypical marks. This proves the nonnegative error claim.

## 2. Weighted series and saddle

Use formal variables x,y for the top and bottom population. A shared column contributes exp(a_j x+b_j y) Σ_(r≥0) [(a_j b_j)xy]^r/(r!)²; a single-row column contributes only its exponential. Multiply and extract x^a y^b then multiply by a!b!. Thus the marked ordinary series is
\[
 \frac{1}{(1-Uz)(1-Vz)}
 H\!\left(\frac{z^2}{(1-Uz)(1-Vz)}\right),\quad
 H(t)=\sum_{\ell\ge0}t^\ell\sum_{\sum r_j=\ell}\binom{\ell}{r_1,\ldots,r_s}^{\!2}\prod c_j^{2r_j}.
\]
On the (s−1)-torus H is the average of 1/[1−t |c_s+Σ_(j<s)c_j exp(iφ_j)|²]. The larger reciprocal root of the substituted denominator peaks uniquely at φ=0 and the smaller root is negligible there. Away from zero the complete coefficient is bounded by (n+1) times the larger root to the nth power; the roots are nonnegative by UV≥σ². The quadratic loss of the squared modulus is \(φ^T D φ\) with \(D=\sigma\,\mathrm{diag}(c_1,\ldots,c_{s-1})- (c_i c_j)_{i,j<s}\). The determinant lemma gives det D = σ^(s−2)∏ c_j. Root derivative with respect to the squared modulus is 1/(g−h); integrating the Gaussian gives C(w). For s=1 use the exact reciprocal quadratic. Each estimate is locally uniform by strict positivity, compactness, and continuity of the saddle parameters, which also keeps D uniformly positive definite near each fixed weight vector. Since g>V≥Q, the leading unmarked constant is positive.

## 3. CLT and covariance

The canonical weighted sampling mgf is N_n(w exp(t/√n))/N_n(w). Uniform asymptotics and Taylor expansion of the smooth L show that after centering at n∇L(log w) it tends to exp(t^T Σ t/2) for every real t; the usual mgf convergence theorem or scalar projections give the stated CLT. Perron differentiation gives ∇L=Γ. To check covariance precisely, fix p to be the positive unit Perron vector at the base point. The Rayleigh quotient B(θ)B(θ)^T tested with this fixed p is
\[
 R(\theta)=\sum_{rc}p_r^2e^{\theta_{rc}}
 +2p_{\rm top}p_{\rm bottom}\sum_{j\ \mathrm{shared}}e^{(\theta_{{\rm top},j}+\theta_{{\rm bottom},j})/2}.
\]
The function L−log R is nonnegative and vanishes at the base point, so its Hessian there is positive semidefinite. The Hessian of log R is the covariance of the exponent vectors in this finite positive exponential sum. Each standard basis vector has positive mass, so its only possible null direction is along the all-ones vector, which is exactly null because all exponents have total degree one. Global scaling also shows L has linear change in this direction and the CLT is transverse to it.

## 4. Multiplicity and independence

At a typical weighted random mark, the fixed i upward and j downward requests end in distinct shared columns and the terminal row of each requested column must agree with the original row of its request, exactly as in 3758. Conditioning on types close to Γ, the fixed terminal-window labels tend independently to their appropriate row-word proportions Γ_rc/Γ_r, and terminal row probabilities in distinct columns tend to Γ_rc/Γ_c. The product is \( \Gamma_{rc}^2/(\Gamma_r\Gamma_c)=w_{rc}/g\). The finite summation over injective columns is therefore T_(i,j). These convergences are locally uniform in w (for a fixed number of requests the hypergeometric approximation is uniform on compact interior type sets). At typical marks the positional vector is unique; being the canonical mark is equivalent to having no downward move. Joint canonical selection and G≥i+1 therefore has tilted marked probability tending to T_(i,0)−T_(i,1); canonical selection itself has limiting marked probability 1−Q/g. Atypical contributions are exponentially small. Consequently the tail formula holds locally uniformly in w. Multiplying the centered mgf from §3 by the tail probability under the exp(t/√n) tilt proves joint convergence to the product law. The support is finite (uniformly in n by the bounded-height diameter after atypical marks vanish). At w=1, T_(i,j)=(s)_(i+j)/g^(i+j), recovering the limiting law of 3758.

No novelty claim or arbitrary mixed signs. Population concentration and the unweighted marked maximum are consistent with [Alshammari–Bevan](https://arxiv.org/html/2408.00607v4), Prop. 3.7 and Theorem 3.8; their one-corner overlaps are credited as in 3758. The claim here adds the canonical weighted ledger, all fixed positive tilts and asymptotic independence of the canonical fluctuations from multiplicity.


## 5. Stronger pointwise type counts and a joint local CLT

Let k_rc be a nonnegative integer cell-population vector of total n and let A(k), P(k), N(k) count marked, positional-minimum, and canonical griddings of this exact type. Let k_r and k_c be its row/column sums. With a vanished-row/column term interpreted as zero, the following finite identities and uniform relative approximation hold:
\[
 A(k)=\frac{\prod_r k_r!\prod_c k_c!}{\prod_{rc} k_{rc}!^2},\qquad
 \frac{P(k)}{A(k)}
 =1-\sum_{c\ \mathrm{shared}}\frac{k_{{\rm bottom},c}^2}{k_{\rm bottom}k_c},\qquad
 0\le\frac{P(k)-N(k)}{A(k)}=O_\delta(e^{-c_\delta n})
\]
whenever each occupied k_rc≥δn. The multinomial exact formula is the row/column multiset-word encoding. In the weighted ledger take the coefficient of ∏w_rc^{k_rc}; each shared-bottom subtraction is A(k−e_bottom,c), and its factorial ratio is stated. At this exact type, every cell has enough population and all type-conditioned endpoint windows fail exponentially rarely uniformly in k_rc≥δn. The geometric pinning lemma shows that only such atypical marks can be excluded when going from positional minima to canonical marks. The main factor is uniformly strictly positive on the δ-interior simplex: on each shared column \(k_{{\rm bottom},c}/k_c<1\), with uniform gap because the top cell holds at least δn points; also \(\sum_{\rm shared}k_{{\rm bottom},c}/k_{\rm bottom}\le1\).

There is a joint pointwise population/multiplicity formula. Set \(\gamma=k/n\), \(\rho_{rc}=\gamma_{rc}^2/(\gamma_r\gamma_c)\), and define \(T_{i,j}(\gamma)\) as the sum of products of \(\rho\) over injective shared-column choices for the i top and j bottom requests. For \(N_{\ge i+1}(k)\) counting only those canonical griddings whose permutation has at least i+1 legal marks,
\[
  \frac{N_{\ge i+1}(k)}{A(k)}
      =T_{i,0}(\gamma)-T_{i,1}(\gamma)+O_\delta(n^{-1}),
\]
uniformly on each δ-interior and for fixed i. Indeed conditional fixed rank requests from the two row words have independent-draw approximation with total variation O_\delta(1/n), found by comparing sampling with replacement to sampling without replacement. Independently the relevant column terminal probabilities are their exact column proportions. Each requested row label and corresponding terminal row has product ρ. Off the atypical set the canonical condition is no downward move, so subtracting one downward request gives the formula. The exceptional error is exponentially smaller than O(1/n). At i=0 the separate exact-ledger argument improves the error to exponential.

For completeness there is a genuine lattice local CLT for canonical cell counts, not just weak convergence. Fix any positive tilt w. Use the first d−1 occupied cell counts as free integer coordinates, the last determined by n, and write \(X'\) for this vector, \(\Gamma'\) for its limiting proportions. Let \(K\) be the negative Hessian of \(F\) in these affine simplex coordinates at \(\Gamma\). For every \(\eta<1/6\), uniformly at integer \(k'\) with \(\|k'-n\Gamma'\|=O(n^{1/2+\eta})\),
\[
 \Pr_w(X'=k')
 =\frac{\sqrt{\det K}}{(2\pi n)^{(d-1)/2}}
    \exp\!\left(-\tfrac{1}{2n}(k'-n\Gamma')^T K (k'-n\Gamma')\right)(1+o(1)).
\]
To check definiteness, in ambient tangent directions \(\sum v_{rc}=0\),
\[
 -D^2F(\Gamma)[v,v]
 =2\sum_{rc}\frac{v_{rc}^2}{\Gamma_{rc}}
  -\sum_r\frac{v_r^2}{\Gamma_r}
  -\sum_c\frac{v_c^2}{\Gamma_c}.
\]
Each row and column deficit is nonnegative by Cauchy–Schwarz. Equality requires \(v_{rc}/\Gamma_{rc}\) constant on each row and each column, hence constant throughout by connectedness and therefore zero by the tangent condition. Uniform Stirling in the δ-interior shows the tilted marked type mass is \(e^{nF}(2\pi n)^{(2+m)/2-d}\) times smooth positive \(\sqrt{\prod_r\gamma_r\prod_c\gamma_c}/\prod_{rc}\gamma_{rc}\) times \(1+O_\delta(n^{-1})\), where m is the number of retained columns. Multiply by the pointwise positional factor just established. In the displayed window Taylor's cubic error in the exponent is \(O(n^{-1/2+3\eta})=o(1)\); outside a fixed neighbourhood strict entropy loss yields a uniform exponential bound, and inside it the negative quadratic controls the tails. The usual Gaussian lattice Riemann sum gives the normalizing constant (hence does not require any complex saddle assumptions). The covariance in free coordinates is \(K^{-1}\), equivalently the corresponding principal block of the Hessian of L, as may also be obtained by differentiating the stationarity equations. The same formula jointly with fixed multiplicity \(G\ge i+1\) has the multiplicative limiting tail factor from §4 when that factor is positive, and an additive \(o(1)\) in the prefactor otherwise.

The finite weighted ledger and independent marked series were checked on 175 nonconstant-weight size-template pairs (all 25 connected column-type sequences of width at most three and sizes zero through six). For all-shared width three at size six, top weights (3,4,5), bottom (5,4,3), the checked (A,P,N) is (65,284,588;25,245,100;3,145,465).


**Determinant identity.** With \(m\) retained columns and \(d=m+s\), put \(J=\sqrt{\prod_r\Gamma_r\prod_c\Gamma_c}/\prod_{rc}\Gamma_{rc}\). Summing the type asymptotic of marked populations directly gives marked prefactor \((2\pi)^{-\alpha}J/\sqrt{\det K}\): the Stirling power is \((2+m)/2-d\) and the Gaussian lattice sum contributes \((d-1)/2\), leaving \(-\alpha\). Comparison with the torus saddle of §2 therefore provides
\[
 \det K=J^2\Delta\left(\frac{g-h}{g}\right)^2
            \left(\frac{2}{g(g-h)}\right)^{s-1},
 \qquad
 \det\operatorname{Cov}_{\infty}(X')=(\det K)^{-1},
\]
where the last determinant refers to the limiting covariance of centered and \(1/\sqrt n\)-scaled free coordinates. The choice of omitted cell changes these free lattice coordinates by a unimodular transformation, so the determinant is independent of which coordinate is omitted.

## Literature and scope

The unweighted population law and limiting shapes of marked connected grids are due to [Alshammari and Bevan](https://dmtcs.episciences.org/en/articles/14018); the proofs here use the exact type weights and bounded-height and pinning theorems for this two-row scope. Gaussian Laplace analysis and exponential tilting are classical techniques. We are not asserting priority, a boundary local limit theorem, or a result for arbitrary mixed row signs.
