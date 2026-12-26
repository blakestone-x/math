# Sharp homothetic covering by Laplace/exponential tilting: an independent proof and correction to a prior shell argument

Date: 26 December 2026. Status: independent internal mathematical audits passed; explicit prior statement below. No external peer review, formal verification or first-priority claim.

## Statement and source scope

For a convex body K in R^n and 0<r<1, let N(K,rK) be the least number of translates of rK needed to cover all of K, with unrestricted translation vectors. Write B_n={x:sum_i |x_i|≤1} and S_n={x:x_i≥0,sum_i x_i≤1}. All logs below are natural. For every fixed 0<r<1,
[
\lim_{n\to\infty} n^{-1}\log N(B_n,rB_n)
=\lim_{n\to\infty} n^{-1}\log N(S_n,rS_n)=\log(1/r).
]
Consequently, for every fixed R>0 and either family,
[
\Gamma_{\lceil \exp(Rn)\rceil}(K_n)\longrightarrow e^{-R},
]
in particular the cross-polytope covering functional with 2^n translates has limit 1/2.

Chen, He and Wu, *Dimension-free estimates for covering functionals of simplices and ℓ_p balls*, arXiv:2606.01082v2 (20 Nov 2026), https://arxiv.org/html/2606.01082v2, define Γ_m by exactly this unrestricted-translation convention (Introduction, equation preceding Theorem 1.1); Theorem 1.1 already proves the 2^n simplex limit 1/2. Theorem 1.3 gives only a cross-polytope limsup ≤γ_sgn=0.641..., where -log γ_sgn+(1-γ_sgn)log 2=log 2. Theorem 1.2 concerns the uniform finite-dimensional bound 5/6. Earlier Lian–Xia–Xue–Zhang, *On the covering functionals of simplices and cross-polytopes*, Results Math. 81 (2026), 82, DOI 10.1007/s00025-026-02651-2, gives the older cross-polytope limsup 0.824.... The fixed-radius statement gives the quantitatively sharp cross-polytope asymptotic at every exponential rate. However, this statement already follows from the 2006 information-theoretic type covering lemma below. We do not claim priority over that statement; the independent proof supplies a rigorous alternate argument addressing a particular gap in the printed proof. We do not assert a new proof of the already established simplex 2^n limit, a finite-dimensional equality at 1/2, or a general Hadwiger theorem.

The Laplace self-decomposition and its exponential analogue are classical rate-distortion mechanisms, not new. For contextual primary sources, K. Watanabe, *Projection to Mixture Families and Rate-Distortion Bounds with Power Distortion Measures*, Entropy 19 (2017) 262, DOI 10.3390/e19060262, https://www.mdpi.com/1099-4300/19/6/262, explicitly credits the exact Laplacian absolute-error Shannon lower bound. H.-A. Shen, S. M. Moser and J.-P. Pfister, *Sphere Covering for Poisson Processes*, 2021, https://moser-isi.ethz.ch/docs/papers/shen-smos-jppfi-2021-1.pdf, studies geometric Laplace/ℓ1 and exponential/one-sided distortion converses (Introduction explicitly omits achievability proofs). Average-distortion rate-distortion achievability alone does not give a covering of every point; this proof supplies worst-case uniformity by type-dependent tilting, finite-alphabet nets and a separate sparse-tail cover. We give the elementary convolution identity directly.

## Earlier exact statement and printed proof gap

Zhong–Alajaji–Campbell, *A Type Covering Lemma and the Excess Distortion Exponent for Coding Memoryless Laplacian Sources* (2006), [primary author PDF, Lemma 3](https://mast.queensu.ca/~communications/Papers/QBSC06-Laplace.pdf#page=2), already states geometric covering of all vectors in each thin ℓ1 shell at the Laplace rate-distortion exponent. Combining finitely many shells with the central ball implies the complete ℓ1-ball exponent asserted here. Their extended author report [Lemma 5, Appendix H](https://mast.queensu.ca/~communications/Papers/con-jscc-exp2.pdf) cites the earlier type covering lemma. Thus the underlying sharp exponent and Γ limit cannot be claimed as first stated here; the 2026 geometric paper gives a weaker upper bound despite the prior information-theoretic statement.

The conference proof on page 3, immediately before display (5), uses two set inclusions involving the conditional type class with center (1−D/α)^2 s and normalized radius D−D²/α. Both inclusions fail as printed. For α=1, D=1/4, any dimension k, choose s=k e_1 and c=(3k/8)e_1. Then ||c−(1−D)^2 s||_1/k=3/16 exactly, so c is in the conditional shell for every positive tolerance. Yet ||c||_1/k=3/8 is not within ξ=(1+(1−D)^2)ε of the claimed shell mean α−D=3/4 for sufficiently small ε; and ||s−c||_1/k=5/8>D. One may take Δ=D+ε as in the proof. Consequently their volume-ratio lower bound (5) does not follow from those inclusions. This identifies an error in the displayed argument, not a disproof of their type-covering lemma or a claim of an accepted erratum. The type-adaptive posterior and sparse grid proof below does not use that inclusion, and gives an independent rigorous proof of the geometric conclusion. Standard Laplace/exponential rate-distortion mechanisms and prior statements are credited.

## Proof

The volume lower bound holds for either body because a union of m translates of rK has volume at most m r^n vol(K). Hence N≥r^{-n}. To prove the reverse exponential bound, scale the bodies by n, so vectors satisfy sum abs≤n (and nonnegative for the simplex), and the desired error budget is rn. In the cross-polytope case an error x-y is admissible when its ℓ1 norm is at most rn; in the simplex case we additionally require y≤x coordinatewise. Thus in the latter case all errors are nonnegative and their sum at most rn.

### 1. Common scalar posterior identity

Let L_d denote the centered Laplace law with density (2d)^{-1}exp(-|z|/d), and E_d the exponential law on [0,∞) with density d^{-1}exp(-z/d). For 0<d≤1 set
- signed model: Q_d = d² δ_0+(1-d²)L_1;
- nonnegative model: Q_d = d δ_0+(1-d)E_1.

In the signed model Q_d*L_d=L_1: their characteristic functions multiply as ((1+d²t²)/(1+t²))·(1/(1+d²t²))=1/(1+t²). Both convolution and target have continuous densities, so for every real x the normalizing integral Z_d(x)=∫exp(-|x-y|/d)Q_d(dy)=d exp(-|x|).

In the nonnegative model Q_d*E_d=E_1 by the Laplace transforms ((1+ds)/(1+s))·(1/(1+ds))=1/(1+s). More directly, for x≥0 and d<1,
Z_d(x)=d exp(-x/d)+(1-d)∫_0^x exp(-(x-y)/d) exp(-y)dy=d exp(-x);
the identity is also valid at d=1, and at x=0 the integral equals the contribution of the atom. Here Z uses the kernel exp(-(x-y)/d) 1_{0≤y≤x}. Define P_{d,x} by weighting Q_d by the respective kernel and dividing by Z; in the nonnegative case P is supported on y≤x. In either model the scalar error W=|x-y| is nonnegative, and on posterior support dP/dQ = exp(-W/d)/Z. For d=1 the posterior is δ_0 and W=|x|.

Fix a bounded range |x|≤T. Uniformly here, E_{P_{d,x}} W→0 as d↓0. In the signed case the numerator ∫W exp(-W/d)Q_d is at most d²T+d², since the continuous density is bounded by 1/2 and ∫_R |z| exp(-|z|/d) dz=2d². In the nonnegative case the atom contribution d x exp(-x/d) is at most d²/e, using max_{u≥0}u exp(-u)=1/e. The continuous numerator is at most ∫_0^∞ z exp(-z/d)dz=d². In both cases divide by Z≥d exp(-T), yielding E W≤C_T d with C_T=e^T(T+2). For each fixed x the mean is continuous in d∈(0,1] by dominated convergence on the two fixed measures δ_0 and the relevant d=1 continuous base law. This holds also at x=0, including the atom of the one-sided kernel. For any d≥a>0, the posterior factor is at most e^T/a, and Q_d has second moment at most 2. Thus E W²≤2e^T(T²+2)/a, uniformly on the bounded range.

### 2. Type-adapted uniform small-ball bound

Fix 0<D<r and a finite grid alphabet A⊂[-T,T], restricted to nonnegative symbols in the simplex model. For every type of length n vectors x∈A^n with sum_i |x_i|≤n, let m= n^{-1}sum_i |x_i|. If m≤D, a single zero center covers this entire type at budget Dn. Otherwise choose a=min(1/2,D/(2C_T))>0. At d=a the average posterior mean error is ≤D/2, while at d=1 it equals m>D. Continuity and the intermediate value theorem supply d∈[a,1) for which the average is exactly D. The mean depends only on the type (multiset of coordinates), so one common d works for the entire type; uniqueness is unnecessary.

Let Q be Q_d^{⊗n}, and P_x the product of the corresponding scalar posteriors. Under P_x, E_n=sum_i |x_i-Y_i| has mean Dn and variance≤Cn for a constant C depending only on T,a. In the simplex case additionally Y≤x almost surely. For any fixed δ∈(0,D), uniform Chebyshev yields P_x(F_x)≥1/2 for all sufficiently large n, where F_x consists of (D-δ)n≤E_n≤(D+δ)n, with Y≤x coordinatewise in the simplex case. This bound is uniform in type, including when its chosen d tends to 1, because the second moment bound is uniform over [a,1].

On the posterior support the reciprocal likelihood ratio is ∏_i Z_d(x_i) exp(E_n/d); it is positive and finite, and in the one-sided case we integrate only on that support. Therefore
[
Q(F_x)\ge\tfrac12\exp\{n\log d-\sum_i|x_i|+(D-\delta)n/d\}
\ge\tfrac12\exp\{n(\log D-\delta/a)\}.
]
The last step uses m≤1 and log d-1+D/d≥log D, which follows by putting t=d/D and applying log t-1+1/t≥0 for all t>0 (one-variable differentiation gives the minimum zero at t=1). This verifies the sign of the inequality; no optimality of the selected d is required.

Choose a positive η and take δ/a≤η. For this type draw L_n=ceil(exp(n(log(1/D)+2η))) independent centers from Q. For any x of the type, each center covers it at budget (D+δ)n with probability at least (1/2)exp[-n(log(1/D)+η)]. Its probability of being missed by the entire codebook is at most exp[-(1/2)exp(nη)]. There are at most |A|^n words in the type, so the union bound over all words in this fixed type is less than 1 for sufficiently large n, independently of the type. Thus there exists a deterministic finite codebook covering all vectors of that type. There are at most (n+1)^{|A|} types, and their codebooks together cover all bounded-grid vectors of ℓ1 norm at most n, with cardinality ≤(n+1)^{|A|}L_n. In the simplex model, every membership certified here is actually a one-sided cover, not just an ℓ1 cover. No probability of success over a random source is being substituted for worst-case coverage.

### 3. Sparse large-coordinate part and grid error

Fix D<r and η>0. Choose g∈(0,1) so small that D+2g<r. Choose T>2 fixed but arbitrarily large. Split any vector x with sum abs≤n into u_i=x_i 1_{|x_i|>T} and v=x-u. Each has sum abs≤n; u has at most floor(n/T) nonzero coordinates, v has |v_i|≤T. Round each coordinate of u and v toward zero to the nearest multiple of g, giving u',v'. The sum of their individual ℓ1 errors is at most 2gn; their ℓ1 constraints remain ≤n. In the simplex model both rounding residuals are nonnegative. The alphabet of v' is fixed and finite (gZ∩[-T,T], or its nonnegative part); its covering codebook was constructed in step 2.

Cover the possible u' exactly by listing all signed g-grid vectors of support ≤floor(n/T) and sum abs≤n. This is also an upper bound on their number in the simplex case, where only nonnegative vectors need be listed. The number is
[
M_n\le\sum_{k=0}^{\lfloor n/T\rfloor}\binom nk 2^k\binom{\lfloor n/g\rfloor}{k}.
]
Indeed choose k coordinates and signs; their positive integer magnitudes sum to at most floor(n/g), whose number is binomial(floor(n/g),k) by slack-variable stars-and-bars. The k=0 term is one. For k>0 put z=k/n; the elementary binomial bound gives each term ≤exp[n z log(2e²/(g z²))]. Because z log(2e²/(g z²))→0 as z↓0 and its continuous extension is zero, the supremum over 0≤z≤1/T tends to zero as T→∞. Choose T sufficiently large (for fixed g,η) that this supremum is ≤η. Then M_n≤(n+1)exp(nη), so the sparse component incurs only an arbitrarily small exponential overhead.

With T,g now fixed, select a as in step 2 and choose δ>0 with δ<D, δ/a≤η, and D+δ+2g<r. These choices are independent of n and in the required order; even if a is extremely small, δ can be positive. Construct the bounded-grid codebook C_n from step 2. The final codebook consists of all sums of a possible u' and a member y of C_n. Every original x is covered: signed case by the triangle inequality,
||x-(u'+y)||_1≤||u-u'||_1+||v-v'||_1+||v'-y||_1≤(2g+D+δ)n<rn.
In the simplex case u'≤u, v'≤v and the selected y≤v', hence u'+y≤x; the same estimate gives sum of nonnegative residual≤rn. These indeed correspond to translates of rnK_n after scaling; the centers are allowed to be outside nK_n by the source's definition. (No restriction to internal centers is claimed.)

Therefore, for all sufficiently large n, both families have covering cardinality at most
[
(n+1)^{|A|+1}\exp(n\eta)\left\lceil e^{n(\log(1/D)+2\eta)}\right\rceil.
]
Taking logarithms divided by n gives limsup≤log(1/D)+3η. Let η↓0 and D↑r to obtain the asserted upper bound log(1/r). This is a limit argument with fixed grid and truncation parameters at each stage, not an unproved uniform-in-T/n estimate. Combining the volume lower bound proves both equalities.

### 4. Inversion to Γ

For m_n=ceil(exp(Rn)), Γ_{m_n}≥m_n^{-1/n} by volume (the inequality also holds for the infimum). For each fixed e^{-R}<r<1, the just-proved limit log N(K_n,rK_n)/n=log(1/r)<R implies N(K_n,rK_n)<exp(Rn)≤m_n for sufficiently large n. Then Γ_{m_n}≤r. Let r↓e^{-R}. The two bounds give the claimed Γ limit. For R=log 2, m_n=2^n exactly.

For the strict interior regime 0<ε<Δ<α, the extended 2008 author report Appendix H Lemma 5, preceding the 2009 IEEE publication, gives an explicit slack ζ₄(ε) whose first term log(Δ/(Δ−ε)) already exceeds log(1+ε/α); remaining terms nonnegative. The shell is contained in the ℓ1 ball of normalized radius α+ε, so our proved full-ball asymptotic upper exponent log((α+ε)/Δ) is strictly below log(α/Δ)+ζ₄(ε). Hence the extended fixed-ε upper bound follows for sufficiently large dimension with slack, in this strict regime. We do not claim to repair every endpoint convention or every dependent later coding result.

## Priority and limitations

Direct current primary checked above, including the 20 Nov 2026 revision (do not quote the obsolete .824 as its latest bound). Standard rate-distortion achievability and self-decomposability mechanisms are credited; the compact type-adapted uniform estimate and explicit tail cover are the proof of the geometric improvement. Searches on 26 Dec 2026 for cross-polytope sharp asymptotic homothetic covering, ℓ1 ball covering exact exponential rate, worst-case Laplace rate distortion, and indexed aiXiv exact source/title produced no exact geometric upper bound. Internal repository search for arXiv:2606.01082 returned no matches. This initial limited search missed Zhong–Alajaji–Campbell's earlier exact type-covering statement, identified during the second priority gate and credited above. We claim neither original statement nor confirmed priority for the alternative proof. Wider specialist archive coverage remains incomplete. Shen–Moser–Pfister's geometric converse does not supply the all-point achievability proved here. Ordinary Rogers/Zong generic volumetric upper estimates use an enlarged Minkowski body and do not directly yield the sharp exponent here. The theorem does not imply exact finite-dimensional tilings, an explicit effective optimal codebook, all p, uniform-in-r rates, or a solution of general Hadwiger covering. Independent audits should examine the normalizer at x=0 in the simplex case, uniform posterior mean and variance for d≥a, likelihood ratio restricted to the one-sided support, rounding/support counting, and the rate inversion.

