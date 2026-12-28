# Mean-field Heisenberg critical window: exact quartic color law, largest-cycle scale N^{3/4}, and absence of Gaussian squared-mass dust

Internally audited theorem, 28 December 2026. Two independent cold mathematical/source reviews and director reconstruction passed. No outside peer review; priority remains provisional. Same family as the all-q expander theorem and distinct q>=3 first-order complete-graph logarithmic window. No claim of ranked-cycle Poisson–Dirichlet law or uniqueness of subsequential ranked limits.

## 1. Prior/source

Tóth and Penrose's 1990–1991 solution of mean-field spin-half free energy, critical parameter and magnetization is known. See Björnberg arXiv:1512.06986v1 introduction and Theorem1.2; Tóth, *Phase transition in an interacting Bose system*, J. Stat. Phys. 61 (1990), and Penrose, *Bose-Einstein condensation in an exactly soluble system of interacting particles*, J. Stat. Phys. 63 (1991), are the original means of analysis. This packet makes no first claim for the mean-field transition or its representation.

Direct source Alon–Kozma, *The mean-field quantum Heisenberg ferromagnet via representation theory*, Ann. Inst. H. Poincaré Probab. Statist. 57 (2021), 1203–1228, DOI 10.1214/20-AIHP1067, arXiv:1811.10530, https://arxiv.org/html/1811.10530. Their Theorem1 explicitly covers only fixed scaled times on strict sides of 2: m(t)<=C√N below and m(t)>=cN above, with m²=E sum cycle length². Their Theorem2 gives exact finite cycle-based magnetization expression and explicitly notes finer analysis could yield more detailed transition but does not perform it (HTML lines84–108). Prior Björnberg–Fröhlich–Ueltschi arXiv:1811.12834 Thm2.1 and 2.4, averaged spin transform on unscaled N and classical mean-field critical exponents; they do not assert this mesoscopic ranked cycle law.

Mandatory latest adjacent primary: João Basso, Thiago Bergamaschi et al. (verified exact paper arXiv:2607.21798, *Spectral Gap of the Davies Generator for the Mean-Field Heisenberg Model*, https://arxiv.org/html/2607.21798), Appendix D.2.5 lines1384–1400, D.3 lines1403–1409, use quartic Laplace bounds at β=2 and D.71 contains N^{3/4} scale, already establishes quartic stationary spin control for spectral estimates. Their Theorem1.1 and text around lines149–154 concern Davies gap, not ranked cycles. Thus the quartic spin mechanism is explicitly prior-aware, and its exact probability density/critical-window integration here are straightforward sharpenings. Related exact prior Zixuan He, [WRS-P000921-v1](https://worldresearchstate.com/research/papers/WRS-P000921/v/1/), December 1, 2026, proves the spin-half Davies gap crossover and a quartic-diffusion profile, including the N^{3/4} radial static law. We credit that radial law and make no first claim for it, or for the Davies gap. The ranked permutation-cycle no-dust and sharp largest-cycle conclusion differ. Classical mean-field O(3) quartic fluctuations are known, e.g. Kirkpatrick–Nawaz arXiv:1602.03257; not a first claim for quartic mean-field distributions in general. The distinct result is strong ℓ² tightness and sharp largest-cycle scale at every point of finite spin-half critical window via universal Rademacher-color dust obstruction from super-Gaussian tails. Conventional exact searches for weighted interchange critical N^{3/4} largest cycle and critical spin-half loop window returned the above priors, no exact ranked result. Direct live Luminary archive (806 papers, Dec27) interchange 1 unrelated phylogenetic NNI, Heisenberg zero. A subsequent direct live WRS search of exact IDs, source author names, interchange process, Heisenberg, mesoscopic cycles and Poisson–Dirichlet terms found unrelated entries and the adjacent He Davies-gap/static-radial prior just credited; direct Diderot author/title/alias searches were negative. Together with Luminary and conventional screening, no matching ranked critical law surfaced. Priority remains provisional. No real-world extrapolation.

## 2. Main statement

For fixed real τ, consider complete graph N vertices, independent Poisson bridge rate t_N per unordered pair on time [0,1), tilted by 2^{#permutation cycles}. Put L=N+1 and b_N=L t_N, assume
 √L(b_N−2)→τ.
This is equivalent to √N(N t_N−2)→τ, or √N((N−1)t_N−2)→τ. Let ℓ_{N,1}≥ℓ_{N,2}≥... be sorted cycle lengths padded with zeros, and color cycles independently with signs ε_j∈{−1,+1} uniformly. Write
 M_N= (1/(2N^{3/4})) ∑_j ε_j ℓ_{N,j},
 a_{N,j}=ℓ_{N,j}/N^{3/4}, Q_N=∑_j a_{N,j}².
Here M_N is exactly normalized total S^z, or N^{1/4}(color-one fraction−1/2), in the spin-half convention.

Then:
(A) M_N ⇒ R_τ U, where U uniform [−1,1] independent of positive R_τ having density proportional to r² exp(τ r²−(4/3)r⁴), r>0. Every positive absolute moment converges and sup_N E exp(c|M_N|⁴)<∞ for each fixed c<4/3 (ignore finitely many initial N equivalently). The actual total-spin representation label J_N/N^{3/4} converges to R_τ, also with these moment bounds.

(B) The laws of the sorted sequences a_N are tight in ℓ². More precisely, along every subsequence there is a further subsequence with weak ℓ² limit a=(a_i), a_1≥a_2≥...≥0, ∑a_i²<∞, and
 P(a_1>0)=1,
 Law( (1/2)∑ ε_i a_i ) = Law(R_τ U).
The signs here are independent of limit a and series converges in L² conditionally. No positive residual Gaussian variance from a noncompact diffuse cloud of vanishing normalized cycles is possible. Equivalently,
 lim_{m→∞} limsup_N P(∑_{i>m} a_{N,i}²>δ)=0 for each δ>0;
 the corresponding tail sums vanish uniformly also in every positive moment.

(C) Sharp largest-cycle order in probability:
 lim_{ε↓0} liminf_N P(ε N^{3/4}≤ℓ_{N,1}≤ε^{-1} N^{3/4})=1.
Thus neither the unweighted N^{2/3} critical scale nor the macroscopic N scale describes this cycle-weighted critical regime. No claim of a specific limiting largest-cycle distribution.
The squared cycle-susceptibility converges in mean:
 N^{-3/2} E∑ ℓ_{N,j}² → (4/3) E R_τ².
At τ=0 this is (2/√3) Γ(5/4)/Γ(3/4). In addition sup_N E exp(c Q_N²/16)<∞ for each c<4/3, and every positive moment of ℓ² norm and largest mass is uniformly integrable along subsequences. The whole ℓ² tail result is stronger than just one large cycle.

## 3. Exact spin weights and quartic saddle

Use q=2 Schur–Weyl decomposition. Partitions λ=(λ_1,λ_2), λ_1+λ_2=N, λ_1≥λ_2≥0 integers, have spin label J=(λ_1−λ_2)/2 (half-integer if N odd). Representation dimension 2J+1, each magnetic quantum number m=−J,−J+1,...,J occurs once in U(2) representation. The transposition class sum eigenvalue is κ_λ= (1/2)∑ λ_i(λ_i−2i+1), as in Alon–Kozma and Basso et al. Set l_1=λ_1+1,l_2=λ_2, L=N+1. Exact weight of λ in zero-field Gibbs state is proportional to
 (l_1−l_2)² binom(L,l_1) exp[(b_N/(2L))(l_1²+l_2²)],             (1)
from two-row Weyl dimension, hook-length formula and all linear corrections in κ_λ constant when ∑l_i=L. This is exact with L not N and strict l_1>l_2. Put x=(l_1−l_2)/(2L)=(J+1/2)/L, r=L^{1/4}x=(J+1/2)/L^{3/4}. The mesh in r is L^-3/4 with offset 1/2 or 1 according to parity; this offset vanishes and does not affect Riemann density. For p=(1/2+x,1/2−x), write g_b(p)=H(p)+(b/2)||p||². Then
 g_b(p)−g_b(1/2,1/2)=(b−2)x²−(4/3)x⁴−∑_{k>=3} [ (2x)^{2k}/((2k)(2k−1)) ],
where all entropy terms after the quartic have positive coefficients (expand derivative log[(1+2x)/(1−2x)] and integrate; their sum converges also at x=1/2). So for b_N in critical window and bounded r,
 L(g_{b_N}(p)−g_{b_N}(1/2,1/2))→τ r²−(4/3)r⁴.
Uniform bound by T r²−(4/3)r⁴ for all admissible r and large N, with T a finite bound for |√L(b_N−2)|.

For |x|≤1/4 use uniform Stirling:
 binom(L,l_1)=(2πL)^−1/2[(1/2+x)(1/2−x)]^−1/2 exp[L H(p)](1+O(1/L)).
Vandermonde factor (l_1−l_2)²=4 L^{3/2} r². Hence total weight after common e^{L g_b(1/2,1/2)} factored out has per-r summand order L r² and Riemann density L^{3/4}, leading L^{7/4} times a strictly positive finite constant. More precisely on compact r sets the weight divided by L e^{Lg_b(uniform)} tends to (8/√(2π)) r² exp(τ r²−4r⁴/3). Dominated Riemann sums on r≥0 yield density in (A). For |x|>1/4, multinomial bound binom≤exp(L H(p)) and polynomial l-gap²≤L² show exponential negligible, since r≥L^{1/4}/4 and T r²−(4/3)r⁴≤−c_0 L. This remains true after multiplying by exp(c r⁴) whenever c<4/3, with the remaining positive quartic coefficient. On main region same dominated Riemann argument with c<4/3 proves uniform exponential r⁴ moments. Polynomial tails and moments follow. Because J/N^{3/4} differs from r by deterministic relative factor (L/N)^{3/4}→1 and negligible half-unit, the same exponential statement holds for J/N^{3/4} by choosing a slightly larger exponent c'<4/3. All parity cases exact.

At zero field Gibbs is scalar in each representation; conditional on J_N, total S^z is uniform over m=−J_N,...,J_N. Its ratio m/J_N converges to Uniform[−1,1] uniformly in J_N→∞; here J_N→∞ in probability since scaled R_τ>0 a.s. Coupling by common uniform variable over unit interval can make the error from replacing discrete uniform by scaled continuous uniform at most 1/N^{3/4}. Thus M_N→R_τ U jointly with J_N scale; |M_N|≤J_N/N^{3/4}, so all exponential and moment bounds follow. Loop identity is exact as explained in the expander parent: each permutation cycle gets independent sign, each spin contributes ±1/2. The limit has no atoms (positive continuous radial and independent continuous U) and tails bounded by C_c exp(−c x⁴) for every c<4/3 by the radial exponential moment.

## 4. Universal no-dust inference from colored sums

We prove a reusable lemma. Let any random finite nonnegative descending mass vectors a_{N} padded with zeros, and independent iid symmetric signs. Suppose M_N=(1/2)∑ ε_j a_{N,j} converges in law to M, with sup_N E M_N²<∞, and M has no atom at zero and has tails faster than every Gaussian in the sense P(|M|>x) ≤ C_c exp(−c x⁴) for some c>0. Then a_N is tight in ℓ² and every subsequential ℓ² limit has a_1>0 a.s.; its colored series gives M. The quartic tail can be replaced by any tail o(exp(−K x²)) for all fixed K.

First Q_N=∑ a_{N,j}²=4 E(M_N²|a_N), so Q_N tight. Each coordinate bounded by sqrt Q_N, hence joint laws of (a_N,Q_N) are tight in countable product [0,∞)^∞ × [0,∞): sets ∏ [0,√K] × [0,K] compact, with probability ≥1−sup E Q_N/K. Along any subsequence choose joint product weak limit (a,Q), nonincreasing nonnegative, ∑ a_i²≤Q by finite truncations. In particular a∈ℓ² a.s.
For fixed Fourier frequency u∈R,
 E(e^{iu M_N}|a_N)=∏_j cos(u a_{N,j}/2).
For first m factors retain exact product. Tail max² ≤Q_N/(m+1) by monotone sorting. On Q_N≤K and at sufficiently large m (depending K,u), every tail cosine positive with argument absolute ≤1/2. Since log cos y=−y²/2+O(y⁴) uniformly on |y|≤1/2, tail product differs from
 exp[−u²(Q_N−∑_{j≤m}a_{N,j}²)/8]
by ≤C_u K²/(m+1) times a bounded factor (or the 1-Lipschitz bound of exp on nonpositive arguments). This uses ∑_{j>m} a_{N,j}⁴≤Q_N²/(m+1); first m product absolute ≤1. On Q_N>K simply bound difference by 2 and then choose large K via tightness. Passing N→∞ at each fixed m is justified by continuity and boundedness of the finite approximating product-exponential on the closed domain Q≥sum first m squares; globally put positive part on residual if desired. Then m→∞, dominated convergence and ∑ a_j² finite give limit char function
 E [∏_{j≥1} cos(u a_j/2) exp(−u² (Q−∑ a_j²)/8)].
Conditional Rademacher series X=(1/2)∑ ε_j a_j converges in conditional L² and almost surely (Kolmogorov convergence), and product is its char function, including any zero cosine factors. Therefore M has distribution X+√(Q−∑a_j²) G/2 with G~N(0,1) independent of a,Q,ε.

Let V=Q−∑ a_j²≥0. If P(V≥η)>0 for any η>0, then for each real x>0, conditional on a,Q,ε and this event the probability |X+√V G/2|>x is at least P(|√η G/2|>x). Indeed a centered interval of fixed length captures maximal mass under a symmetric unimodal Gaussian when centered at its mean, and increasing scales only increase centered absolute tails. This yields a fixed strictly positive multiple of a Gaussian tail as lower bound for M at every x. Its logarithmic order is −O(x²), contradicting faster-than-every-Gaussian tail. So V=0 a.s. This no-dust conclusion is why variance tightness alone is not enough and why the quartic law's full tails are useful.

On a Skorokhod representation of joint weak convergence in Polish product space, coordinate convergence is a.s. and Q_N→Q=∑a_i²=||a||². Bounded norms plus coordinate convergence imply weak ℓ² convergence of deterministic realized vectors (first truncate arbitrary ℓ² test vector, use Cauchy–Schwarz on tail), and convergence of norms upgrades to strong ℓ² convergence. Thus every subsequence has a further ℓ² distributional limit, proving tightness. Law of M is conditional sign series of a, and if a_1=0 then all a_i=0, M has atom at 0 of mass at least P(a_1=0); the no-atom hypothesis excludes it. It follows by subsequence contradiction and Portmanteau that lim_{ε→0} limsup_N P(a_{N,1}≤ε)=0. Upper tightness of a_1 follows Q_N tight. For the ℓ² tail uniform probability statement, compact subsets of ℓ² have uniformly small tails: choose finite norm-balls cover and truncate centers, then triangle inequality. Tightness with this fact proves tail statement. This lemma uses only positive finite coordinate vectors and independent cycle colors; no PD identification.

## 5. Exact expectation and all moments

Conditional variance identity E M_N²=(1/4)E Q_N, and M_N^2 moment convergence gives E Q_N→4 E(R_τ U)²=(4/3) E R_τ². At τ=0, Gamma substitution t=(4/3)r⁴ in density yields E R_0²= (4/3)^−1/2 Γ(5/4)/Γ(3/4), hence stated coefficient. There is no additional factor from Poisson normalizing exponential or color-to-spin conversion.

For nonnegative c<4/3 use conditional Jensen: E(M_N⁴|a_N)≥(E M_N²|a_N)^2=Q_N²/16, and another Jensen applied to exp(c M_N⁴) gives E exp(cQ_N²/16)≤E exp(cM_N⁴), uniformly bounded for each c<4/3. This implies uniform integrability of every positive power of Q_N, the ℓ² norm sqrt Q_N, any individual coordinate and tail norms. Combined with uniform tail-in-probability result gives tail sums converging uniformly in any fixed positive moment (lim_m limsup_N). For a simple largest-cycle tail bound, condition on all signs except the largest, then at least one choice of largest sign gives |M_N|≥a_{N,1}/2. Thus P(a_{N,1}>2x)≤2P(|M_N|>x), so uniform quartic upper tails for largest normalized cycle. Exact q=2 window lower and upper probability theorem follows (B).

## 6. Scope and limitations

The new sharp N^{3/4} order applies to every fixed finite scaled parameter τ, including both signs and τ=0, for the complete graph. It is not a result for the finite-dimensional Hamming or arbitrary high-degree expander critical window, which need quantitative finite-size control of spin shape. Unlike the unweighted interchange critical scale, weights 2^{cycles} alter the exponent. The proof uses no approximation of cycles by FK components and no assertion of asymptotic independence among actual cycle lengths. The distribution of the entire nonnegative sorted ℓ² vector, beyond its colored sign-series law and moment/tightness constraints, remains uncharacterized. The classical spin quartic mechanism and earlier exact spin weights are explicitly credited. Independent cold mathematical and source checks passed. No historical priority or external review guarantee.

[Further critical-cycle intensity and expected power sums](SpinHalf-Critical-Cycle-Intensity.md) and [kernel-checked quartic and tail estimates](QuarticEntropy-Lean/README.md).
