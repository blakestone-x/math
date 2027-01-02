# Direct Wishart proof of the sharp magic typicality threshold, with a constructive stabilizer mixture

## Abstract
We give an independent random-matrix proof of the exact asymptotic magic typicality threshold for n-qubit random induced states, recently obtained from the stabilizer polytope's Gaussian gauge asymptotic. If d=2^n and ρ_{d,k} is induced by a Haar vector on C^d⊗C^k, then magic persists with probability tending to one for k below any fixed-relative decrement of d²/(n² ln2), and disappears with probability tending to one for k above any fixed-relative increment. The proof does not invoke an induced-state Gaussian approximation. Instead, we construct a nonnegative truncated exponential tilt of pure stabilizer projectors using Wishart fluctuations themselves. Above threshold the random induced state is, with probability tending to one, a convex mixture of an explicitly specified tilted stabilizer ensemble and a state in the known stabilizer inradius ball. Exact complex-Wishart determinant moments, stabilizer overlap counts, and a linear-response cancellation control the residual. A direct Gaussian-type union bound for Wishart linear forms and Hilbert–Schmidt concentration give the lower side. This gives a constructive probabilistic membership proof, not a polynomial-time certification algorithm or an exact finite-n threshold.

## 1. Statement and prior results

Put d=2^n, let S_n be the collection of rank-one pure n-qubit stabilizer projectors, let v_s=s−I/d, and K=conv{v_s:s∈S_n} in the real traceless Hermitian Hilbert–Schmidt space of dimension m=d²−1. We use natural logarithms. Define
$$
 a=\frac1{d(d+1)},\quad r^2=1-\frac1d,\quad b_*=\sqrt{\ln2},\quad
 K_0(n)=\frac{d^2}{b_*^2n^2}.
$$
From the earlier exact Gaussian gauge result [2] and the induced-state threshold theorem of Liu–Liu [1, Theorem 3 and Appendix C], K₀ is already known to be asymptotically sharp. We give a direct proof here, with an explicit positive-mixture certificate on the upper side. The only imported geometric inputs are the uniform inradius bound of [1, Theorem 1] and the stabilizer overlap law/tight frame proved in [2, Section 2]. For clarity, the latter formulas are set out below.

**Theorem 1.** Let ρ_{d,k} be the d-dimensional reduced state of a Haar-random unit vector in C^d⊗C^k. For each fixed 0<η<1 and every positive-integer sequence k=k(n), as n→∞,
$$
 \begin{aligned}
 k\le(1-\eta)K_0(n)&\ \Longrightarrow\
   \Pr(\rho_{d,k}\notin\operatorname{STAB}_n)\to1,\\
 k\ge(1+\eta)K_0(n)&\ \Longrightarrow\
   \Pr(\rho_{d,k}\in\operatorname{STAB}_n)\to1. 
 \end{aligned}                                                    \tag{1}
$$
For the upper side, choose any fixed b with b_*/√(1+η)<b<b_* and suitable fixed truncation constants described below. With probability tending to one the state admits the following specified decomposition. Let W be the complex Wishart matrix associated with ρ=W/Tr W, let
$$
 H=\frac{W-(\operatorname{Tr}W/d)I}{\sqrt k},\quad
 X_s=\langle H,v_s\rangle,\quad \beta=bn.
$$
Let M(β)=E e^{βX_s}, independent of s; define nonnegative weights f(X_s) and normalized stabilizer mixture σ as in Section 3. Then, with t=√k/Tr W and Z the weight normalizer,
$$
 \rho=\lambda\sigma+(1-\lambda)\tau,\qquad
 \lambda=\frac{tZ}{\beta a},\qquad
 \|\tau-I/d\|_2\le c_0/d,                                      \tag{2}
$$
where c₀>0 is the known universal stabilizer inradius constant. On the high-probability event 0≤λ<1. The second term τ is obtained explicitly from the residual formula in Section 4; the known inradius theorem ensures that it belongs to the stabilizer polytope. The leading threshold proof is uniform in k in the specified ranges, without an induced-state Gaussian approximation. No efficient implementation is claimed: enumeration of the stabilizer ensemble is potentially very costly.

## 2. Exact Wishart and overlap estimates

Let g_1,…,g_k be independent standard complex Gaussian column vectors in C^d: entries have independent real and imaginary N(0,1/2) parts. Put W=Σ g_i g_i^*. The normalized Gaussian vector in C^{dk} is Haar, so ρ=W/Tr W has exactly the random-induced distribution.

For any traceless Hermitian A, define Y_A=\langle H,A\rangle. If a real x satisfies |x|\|A\|_∞<√k, the complex Gaussian integral yields
$$
 L_A(x):=\ln\mathbb E e^{xY_A}
 =-k\ln\det(I-xA/\sqrt k).
                                                                    \tag{3}
$$
To see this, diagonalize A unitarily; each independent complex Gaussian coordinate has squared modulus exponential of mean one. The product of the k Gaussian integrals is (3). The trace correction in H drops out because A has trace zero. Expansion of the logarithm gives
$$
 L_A(x)=\frac{x^2}{2}\operatorname{Tr}A^2+
    \sum_{\ell\ge3}\frac{x^\ell k^{1-\ell/2}}{\ell}\operatorname{Tr}A^\ell.
                                                                    \tag{4}
$$
If \|A\|_2 and \|A\|_∞ are bounded by absolute constants, and |x|≤Cn with k≥d, the remainder is O_C(|x|³/√k), uniformly in A and k. This follows from the bound |\operatorname{Tr}A^\ell|≤\|A\|_2²\|A\|_∞^{\ell-2} and a geometric series, for all sufficiently large n. Its derivative is O_C(x²/√k) by the same absolute series. In particular \|v_s\|_∞≤1 and \|v_s\|₂=r. Define the scalar M(x)=exp L_{v_s}(x), which is identical for all s by their common spectrum. The differentiated formula yields
$$
 \ln M(x)=x^2r^2/2+O_C(|x|^3/\sqrt k),\qquad
 (\ln M)'(x)=xr^2+O_C(x^2/\sqrt k).                             \tag{5}
$$

We recall from [2, Lemmas 3–4] the exact stabilizer frame
$$
 \mathbb E_s v_s=0,\quad \mathbb E_s v_s\langle v_s,A\rangle=aA,\quad
 ma=r^2,                                                       \tag{6}
$$
and, for c=c_{st}=\operatorname{Tr}(st)−1/d and p=\operatorname{Tr}(st)≥0,
$$
 \mathbb E c=0,\quad \mathbb E c^2=ar^2,\quad \mathbb E p=1/d,\quad
 \mathbb E |c|^q=O_q(d^{-q})\quad(q\ge1).
                                                                    \tag{7}
$$
Independent uniform s,t are used in (7). The exact overlap count is
$$
 \Pr(p=2^{-j})=
 \frac{2^{j(j+1)/2+j}}{d\prod_{i=1}^n(2^i+1)}
 {n\brack j}_2,\quad 0\le j\le n,
$$
and the remaining mass is at p=0. Therefore for fixed δ∈(0,1),
$$
 \Pr(|c|>d^{-\delta})
 \le\exp[-\tfrac12(\ln2)(1-\delta)^2 n^2+O(n)].                \tag{8}
$$
All these statements were established by exact binary symplectic Lagrangian counting in [2]. The frame moments are exact, not an asymptotic design approximation.

### 2.1 Mixed Wishart cumulants

**Lemma 2.** Let β=bn, b fixed. Uniformly over stabilizer projectors s,t and k≥d for sufficiently large n,
$$
 \ln R_{st}:=\ln\frac{\mathbb E e^{\beta(X_s+X_t)}}{M(\beta)^2}
 =\beta^2 c+\Delta_{st},\qquad
 |\Delta_{st}|\le C_b\frac{\beta^3}{\sqrt k}(p+1/d).             \tag{9}
$$

Proof. Formula (4) for A=v_s+v_t, minus the formulas for v_s and v_t, yields the quadratic coefficient β²c. To bound the mixed series, for each integer ℓ≥3 expand the difference
$$
 \operatorname{Tr}[(v_s+v_t)^\ell-v_s^\ell-v_t^\ell]
$$
as the sum of words containing both v_s and v_t. Expand each such word into s,t and factors −I/d. Terms still containing both s and t have trace of modulus ≤p: after cyclic permutation and idempotence of rank-one projectors, trace of a product containing both is p^q for some integer q≥1. Terms containing exactly one of s,t have at least one factor 1/d and remaining trace one, so absolute value ≤1/d. Terms containing neither have trace d times d^{-ℓ}≤1/d. With at most 2^ℓ mixed words and 2^ℓ expanded terms in each, the absolute mixed trace bound is 4^ℓ(p+1/d). Summation of the absolutely converging logarithmic series for |β|/√k<1/8 gives (9). ∎

### 2.2 Wishart tilted tail estimates

We will use scalar and joint exponential changes of measure. More generally, tilt the joint complex Gaussian columns by e^{βY_A}/E e^{βY_A} with A traceless Hermitian, \|A\|∞,\|A\|₂≤2. The columns under this law are independent centered complex Gaussians of covariance
$$
 Q=(I-\beta A/\sqrt k)^{-1}.
$$
This follows from completing the positive definite quadratic form in the Gaussian density. In particular for v_s,
$$
 \mu_A(s):=\mathbb E_A X_s=\sqrt k\operatorname{Tr}(Qv_s)
 =\beta\operatorname{Tr}(Av_s)+O_b(\beta^2/\sqrt k).
                                                                    \tag{10}
$$
The linear term of the Neumann series gives the displayed mean; its remainder in trace pairing is bounded by the Hilbert–Schmidt estimate \|A^j\|₂≤\|A\|₂\|A\|∞^{j-1} and \|v_s\|₂≤1. This estimate is uniform over s and permitted A. For A=v_s or v_s+v_t, the leading mean is respectively βr² or β(r²+c).

Let B=Q^{1/2}v_sQ^{1/2}. For k≥d and sufficiently large n, \|Q\|∞≤2 hence \|B\|∞,\|B\|₂≤2. Under the tilted law, X_s−μ_A(s) is the normalized sum of centered quadratic forms g_i^* B g_i−Tr B in independent standard complex Gaussian g_i. Even though B need not be traceless, centering removes the first determinant term. The same series as (4) gives
$$
 \ln\mathbb E_A e^{x(X_s-\mu_A(s))}\le Cx^2
 \quad\text{for }|x|\le C'n                                   \tag{11}
$$
with constants independent of s,t,k for any fixed C', for sufficiently large n. The variance is Tr B²≤4. Chernoff with x proportional to n, using (11), implies for each fixed γ>0
$$
 \Pr_A(|X_s-\mu_A(s)|>\gamma n)\le 2e^{-C_\gamma n^2}.           \tag{12}
$$
All constants may depend on the fixed b,γ, but are uniform over k≥d. This treats the single tilt and the pair tilt even when s=t or s,t are orthogonal.

## 3. Truncated Wishart mixture

Fix constants b∈(0,b_*), δ∈(0,1), and ε∈(0,b/4) so that
$$
 \frac{b^2}{2}+b\varepsilon<
      \frac{\ln2}{2}(1-\delta)^2.                              \tag{13}
$$
These exist for every b<b_*. Fix also any c_1>0 and restrict this section to k≥c_1 d²/n². Then k≥d for sufficiently large n, and β³/√k=O(n⁴/d). All bounds in this section are uniform over that whole k-range for fixed c₁,b,δ,ε.

Define
$$
 f(x)=\frac{e^{\beta x}}{M(\beta)}
       \mathbf1_{\{x\le \beta r^2+\varepsilon n\}},\quad
 Z=\mathbb E_s f(X_s),\quad F=\mathbb E_s v_s f(X_s).             \tag{14}
$$
The weights are positive or zero. For Z>0 the state σ=I/d+F/Z belongs to the stabilizer polytope; if Z=0, F=0. We will prove
$$
 Z\xrightarrow{L^2}1,\qquad
 \mathbb E\|F-\beta aH\|_2^2=O(n^4/d^3).                       \tag{15}
$$

**Single expectation.** Under the scalar exponential tilt A=v_s, (10) gives μ=βr²+O(β²/√k), and the cutoff lies at least εn/2 above μ for large n. By (12), E f(X_s)=1+O(e^{-C n²}), with error nonpositive. The truncated first moment p_1=E X_s f(X_s) agrees with the tilted mean up to O(ne^{-Cn²}), by Cauchy–Schwarz on the omitted event and the bounded tilted variance. Hence
$$
 p_1=\beta r^2+O(\beta^2/\sqrt k)+O(ne^{-Cn^2}).               \tag{16}
$$

**Low covariances.** When |c|≤d^{-δ}, the pair expectation of untruncated weights is R_{st} from (9), and the pair tilt uses A=v_s+v_t. By (10), each tilted mean is β(r²+c)+O(β²/√k), so the cutoff is at least εn/2 above each. Equation (12) and a union bound give
$$
 |\mathbb E[f(X_s)f(X_t)]-R_{st}|
 \le 4R_{st}e^{-Cn^2}.                                        \tag{17}
$$
Here β²c and Δ_{st} tend uniformly to zero in the low region, since p=c+1/d≥0 and p≤d^{-δ}+1/d. Taylor expansion with uniform constants therefore gives
$$
 |\mathbb E[f(X_s)f(X_t)]-1-\beta^2c|
 \le C\beta^4 c^2+C\frac{\beta^3}{\sqrt k}(p+1/d)+Ce^{-Cn^2}.
                                                                    \tag{18}
$$
Both positive and negative centered covariance are included.

**High covariances.** The scalar second moment is controlled with the same leading truncation exponent as in the Gaussian proof, without a distributional approximation. Let h=βr²+εn and put θ=h/r²=β+εn/r²<2β. On X≤h, exp[(2β−θ)X]≤exp[(2β−θ)h]. Thus
$$
 \begin{aligned}
 \mathbb E f(X_s)^2
 &\le \exp[(2\beta-\theta)h]\,M(\theta)/M(\beta)^2\\
 &\le\exp[(b^2/2+b\varepsilon)n^2+O(n^3/\sqrt k)].
 \end{aligned}                                                    \tag{19}
$$
For the second line use (5): the quadratic exponent is
(2β−θ)h+θ²r²/2−β²r²=β²r²/2+βεn−ε²n²/(2r²), and both cubic errors are O(n³/√k). Since ε<b/4 and r²≥1/2, θ<2β as required. By Cauchy–Schwarz the same bound applies to the pair expectation at every covariance. Combining (19), (8), (13), the high-region probability times this bound is e^{-Cn²} up to a fixed constant, uniformly. The polynomial terms 1 and β²|c| have exponentially small average over this region too.

For the unweighted average of (18), (7) and the high-region bound give
$$
 \mathbb E_{s,t}|\mathbb E f(X_s)f(X_t)-1-\beta^2c|
 \le O(\beta^4/d^2)+O(\beta^3/(\sqrt k d))+O(e^{-Cn^2})
 =O(n^4/d^2).                                                  \tag{20}
$$
Using E c=0, E Z²=1+O(n⁴/d²), and E Z→1 by the single expectation. This proves the first assertion of (15).

For the corresponding average weighted by |c|, note that p+1/d≤|c|+2/d. Thus E |c|(p+1/d)≤E c²+(2/d)E|c|=O(d^-2), and E|c|³=O(d^-3). The weighted version of (18), plus the exponentially negligible high region (where |c|≤1), gives
$$
 \mathbb E_{s,t}|c|\,|\mathbb E f(X_s)f(X_t)-1-\beta^2c|
 \le O(\beta^4/d^3)+O(\beta^3/(\sqrt k d^2))+O(e^{-Cn^2})
 =O(n^4/d^3).                                                  \tag{21}
$$
Consequently the exact signed identity
$$
 \mathbb E\|F\|_2^2=\mathbb E_{s,t}c_{st}\,\mathbb E f(X_s)f(X_t)
 =\beta^2ar^2+O(n^4/d^3)                                       \tag{22}
$$
follows by (7). In (21) we used absolute values only for the errors; the signed covariance is essential in (22).

Finally H is isotropic as a centered random vector in the real Hilbert–Schmidt subspace. Indeed the covariance of quadratic forms in one standard complex Gaussian column is E[(g^*Ag−Tr A)(g^*Bg−Tr B)]=Tr AB for Hermitian A,B, by direct fourth moments of its entries. The normalization by √k preserves this identity, so E\|H\|₂²=m. Moreover E〈H,F〉=p₁. Expand the squared residual:
$$
 \begin{aligned}
 \mathbb E\|F-\beta aH\|_2^2
 &=\mathbb E\|F\|_2^2-2\beta a p_1+\beta^2a^2m\\
 &=O(n^4/d^3)+O(\beta^3/(\sqrt k d^2))
 =O(n^4/d^3),
 \end{aligned}
$$
using ma=r², (16), (22), and the lower bound on k. This completes (15).

## 4. High-probability stabilizer membership and explicit certificate

The bound [1, Theorem 1] supplies c₀>0 such that (c₀/d)B₂⊂K. Let R=βaH−F. By (15) and Markov,
$$
 d\|R\|_2\xrightarrow{\Pr}0,\qquad Z\xrightarrow{\Pr}1          \tag{23}
$$
uniformly in k≥c₁d²/n², since d² E||R||₂²=O(n⁴/d)→0. The normalization T=Tr W is the sum of dk independent mean-one exponential variables, with variance dk, hence T/(dk)→1 in probability uniformly in that range.

Observe exactly that ρ−I/d=tH with t=√k/T. Therefore
$$
 \rho-I/d=\frac{t}{\beta a}(F+R),\qquad
 \frac{t}{\beta a}=\frac{d(d+1)\sqrt k}{\beta T}
 =(1+o_{\Pr}(1))\frac{d+1}{bn\sqrt k}.                         \tag{24}
$$
If k≥(1+η)K₀ and b>b_*/√(1+η), the last deterministic bound in (24) is less than a fixed constant strictly below one for sufficiently large n. With probability tending to one, Z>0 by (23), σ=I/d+F/Z is the explicitly weighted stabilizer mixture, and λ=tZ/(βa) lies in [0,1−κ] for some κ>0 depending only on b,η. Define
$$
 \tau=I/d+\frac{tR}{(1-\lambda)\beta a}.                        \tag{25}
$$
Its traceless correction has norm o_{\Pr}(1/d) by (23), (24), and the fixed gap 1−λ≥κ. Thus with probability tending to one it lies inside (c₀/d)B₂, and τ is a stabilizer state by the known inradius theorem. Equations (24), (25) give exactly ρ=λσ+(1−λ)τ. This proves both the upper side of (1) and (2). The formula specifies the ensemble weights of σ and the residual τ; the inradius theorem ensures existence of a stabilizer decomposition of τ, without claiming an efficient algorithm for finding that decomposition.

## 5. Direct lower side

For k≥d we first bound h_K(H)=\max_s X_s. Fix ζ>0 and choose x=(b_*+ζ)n/r². The scalar cumulant estimate (5) applies uniformly for k≥d and yields, by Chernoff and the exact count N_n,
$$
 \begin{aligned}
 \Pr(h_K(H)>(b_*+\zeta)n)
 &\le N_n\exp[-(b_*+\zeta)^2 n^2/(2r^2)+O(n^3/\sqrt k)]\\
 &\le e^{-C_\zeta n^2}. 
 \end{aligned}                                                   \tag{26}
$$
This uses ln N_n=(ln2)n²/2+O(n) and b_*²=ln2. No Gaussian approximation to H is involved.

The Hilbert–Schmidt norm concentrates directly, uniformly in k. Define independent real traceless Hermitian vectors
$$
 U_i=g_i g_i^*-(\|g_i\|_2^2/d)I,\qquad H=k^{-1/2}\sum_{i=1}^k U_i.
$$
They have mean zero and covariance I in the Hilbert–Schmidt inner product by the fourth moment identity above, so E\|U_i\|₂²=m and E〈U_i,U_j〉²=m for i≠j. The norm square expands as the sum of diagonal norm squares and twice the pair inner products. Cross-covariances between distinct terms vanish: conditioning on a variable with an independent centered partner makes a term of degree one in that partner zero. Thus
$$
 \operatorname{Var}(\|H\|_2^2)
 =\frac1k\operatorname{Var}(\|U_1\|_2^2)
       +\frac{2(k-1)}k\,m.                                     \tag{27}
$$
Since \|U_1\|₂²=(1−1/d)\|g_1\|₂⁴ and S=\|g_1\|₂² has Gamma(d,1) law, its moments E S²=d(d+1) and E S⁴=d(d+1)(d+2)(d+3) give Var(S²)=O(d³). Hence the variance in (27) is O(d³/k+d²), while E\|H\|₂²=m∼d². It follows that \|H\|₂²/d²→1 in probability, uniformly for all k≥1 as d→∞. Also T/(dk)→1 in probability uniformly for all such k.

As before the gauge/support inequality \|H\|₂²≤\|H\|_K h_K(H) holds pointwise for all nonzero H. For all k≥d, (26), (27) and exact normalization imply with probability tending to one
$$
 \|\rho-I/d\|_K
 =t\|H\|_K
 \ge(1-o_{\Pr}(1))\frac{d}{(b_*+\zeta)n\sqrt k}.                \tag{28}
$$
If k≤(1−η)K₀, choose ζ>0 sufficiently small that b_*/[(b_*+ζ)\sqrt{1−η}]>1. Then (28) exceeds one with probability tending to one. This proves the lower side whenever k≥d, including sequences far below the transition.

If k<d, the independent continuous Gaussian columns almost surely have rank k and their span is Haar-uniform on the Grassmannian of k-planes, by unitary invariance of their joint distribution. A rank-k stabilizer mixture must have support spanned by some subset of the finite set of pure stabilizer vectors, because a positive mixture's support is the span of its contributing vectors. There are only finitely many such k-dimensional subspaces. A Haar-uniform k-plane equals any one fixed subspace with probability zero for 1≤k<d; this follows from the continuous Haar measure on the positive-dimensional Grassmannian. Hence random induced states in this range have magic almost surely. Together this proves (1) for all positive integer k in the prescribed lower range.

## 6. Scope

This is an alternative direct proof of the already established sharp asymptotic constant from [2], with the additional constructive decomposition (2). It avoids an induced-state Gaussian replacement and uses no approximation of the Wishart law by a jointly Gaussian vector. Its moment computations rely only on exact Gaussian-column determinant transforms, Taylor bounds with uniformly controlled remainders, and the exact stabilizer overlap law. Its only geometric black box is the order-1/d inradius bound of Liu–Liu, not the exact inradius conjecture. It does not identify the narrow critical window, the finite-size optimal threshold, or an efficient algorithm for the residual stabilizer decomposition.

## References
[1] Z. Liu and Z.-W. Liu, On the geometry, typicality, and detectability of quantum magic, arXiv:2609.03944v3, 5 November 2026, https://arxiv.org/html/2609.03944v3 . Theorems 1–3 and Appendix C.
[2] Companion exact leading Gaussian geometry theorem, Sharp leading constants for the stabilizer polytope: Gaussian gauge, volume radius and magic typicality threshold, January 2027, Sections 2–6. Immutable repository version: https://github.com/blakestone-x/math/blob/cc4c817e4bb851d3ce07da497f3b4a9b09bb7e03/Mathematical-Physics/LiuLiu-StabilizerPolytope-SharpGaussianGaugeVolumeRadius-MagicTypicalityExactLeadingThreshold-TruncatedExponentialTilt-20270102/paper.md.

## Verification record
Director, prior and discovery independently cold-reconstructed the full 20,371-byte mathematical core: exact complex-Wishart determinant and mixed cumulant bounds, tilted covariance and uniform tails, truncated high-overlap second moment, normalized mixture weights and signed linear-response residual, explicit residual membership via inherited inradius, and all-k direct lower via concentration/rank. All three passed. Fresh prior broad 09:05 WRS 14,045/AIRR 5,368 topic screen returned no matching magic volume-radius/Gaussian gauge/typicality result, and current exact direct Wishart stabilizer mixture search found no matching construction; Liu–Liu Haar threshold theorem and our now-pinned Gaussian parent are explicitly credited. This companion is an alternative direct proof and explicit probabilistic convex-mixture certificate, not a first claim of the threshold after [2].
