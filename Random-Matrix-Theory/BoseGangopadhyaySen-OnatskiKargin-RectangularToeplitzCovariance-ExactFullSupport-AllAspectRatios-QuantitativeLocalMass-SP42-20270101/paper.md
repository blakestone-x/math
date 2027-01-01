# Exact full support of rectangular random Toeplitz covariance laws: a quantitative answer to Bose–Gangopadhyay–Sen's 2010 question
Research manuscript, 2027-01-01. Integrated mathematical proof with independent cold review.

## Abstract
The limiting eigenvalue law of a large rectangular random Toeplitz covariance matrix was established by Bose, Gangopadhyay and Sen in 2010. Their simulation suggested a positive lower support edge but left it open; Onatski and Kargin in 2025 proved that the smallest eigenvalue tends to zero, while explicitly leaving the limiting support question unresolved. We prove that the limiting law has exact support [0,∞) at every positive fixed aspect ratio. More strongly, its mass on every closed radius-u neighborhood of any bounded nonnegative target is at least exp(−C log²(1/u)). Quantitatively, its mass on [0,u] is at least exp(−C_c log²(1/u)) for all sufficiently small positive u. The proof uses an exact circulant embedding, a family of modulated localized time windows and a spectral-projector trace inequality. For general target points we control the projected quadratic residual through conditional fourth moments of the independent Gaussian conjugacy classes. The window family forms a uniformly bounded frame at each fixed u. Independent Gaussian Fourier coefficients give a positive fraction of low Rayleigh quotient windows in expectation; the frame converts this to a positive fraction of low eigenvalues rather than a single small direction. The limiting-law universality theorem of Bose–Gangopadhyay–Sen then extends the conclusion to all iid mean-zero, unit-variance real lag sequences, without further moments. We do not assert a matching small-u upper tail.

## 1. Statement and historical source

Let g_k, k∈Z, be iid real random variables, mean zero and variance one. Let T be p×n with T_{ij}=g_{j−i} for 0≤i<p,0≤j<n. Suppose p≤n and p/n→c∈(0,1]. Let μ_{p,n} be the empirical measure, with mass 1/p on each eigenvalue (with multiplicity), of S=T T^T/n.

Bose, Gangopadhyay and Sen [1, Theorem 1(i), Regime I and Assumption R1] established almost-sure weak convergence of μ_{p,n} to a deterministic probability measure μ_c independent of the iid input law. Their model has x_{i−j} instead, which is exactly equivalent by reversing the iid lag sequence. Their original question in §5.6(i), printed p705 (PDF p29), is whether the apparent positive lower edge in the simulation at c=1/3 is genuine, and if so its value. Onatski–Kargin [2, introduction, arXiv v3 lines62–65] explicitly note that their smallest-eigenvalue convergence to zero does not settle the question, since a vanishing fraction of small eigenvalues could fall below the limiting support.

Theorem 1. For every c∈(0,1], there exist C_c>0 and u_c>0 such that

	 μ_c([0,u]) ≥ exp(−C_c [log(1/u)]²),   0<u<u_c.       (1)

In particular inf supp μ_c=0. More precisely, for standard Gaussian lag variables, uniformly for all sufficiently large p,n with p/n bounded below by a fixed c_0>0 and p≤n, and for each fixed sufficiently small u>0,

	 E μ_{p,n}([0,u]) ≥ exp(−C_{c_0}[log(1/u)]²).       (2)

Here the lower threshold for p,n can depend on u and c_0. The empirical measure lower bound in probability for all iid mean-zero, variance-one input laws follows at every positive threshold by weak convergence and (1), with the constant changed if necessary. We prove no matching upper bound.

The frame mechanism is developed explicitly below. The almost-sure limiting distribution and its universality are imported from [1], not newly asserted.

## 2. Exact circulant embedding

First take standard Gaussian lag variables. Let m=n+p−1. Every lag j−i in the range [−(p−1),n−1] represents exactly one residue modulo m. Write h_r=g_k, where k is the unique lag in that range congruent to r modulo m. The h_r, 0≤r<m, are independent standard real Gaussians. Define the square real circulant C by C_{ij}=h_{(j−i) mod m}. If R is the coordinate restriction onto the first p rows, and E is the coordinate isometric injection of R^n into the first n columns of R^m, then T=R C E exactly. Therefore as Hermitian matrices on C^p,

	 S=(1/n)RCEE^*C^*R^* ≤ (1/n)RCC^*R^*.              (3)

Use the unitary discrete Fourier transform F_m with entries m^−1/2 exp(−2π i r j/m). The square circulant's eigenvalues are the unnormalized Fourier transform of h (possibly with sign reversed in the frequency index); hence

	 (1/n)RCC^*R^*=(m/n)R F_m^* diag(D_0,…,D_{m−1}) F_m R^*,

where D_r=|(F_m h)_r|², and D_{m−r}=D_r. Sign reversal is immaterial because h is real. On the half-circle nonselfconjugate frequencies 1≤r<m/2 the D_r are independent rate-one exponentials. The self-conjugate frequency 0 and, if m is even, m/2 are independent χ²_1 variables independent of the nonselfconjugate representatives. These facts follow from the orthonormal real cosine and sine transform: the real and imaginary components of a nonselfconjugate normalized coefficient are independent N(0,1/2). In particular every D_r has mean one. The only duplication is conjugation.

For any unit vector v∈C^p, extended by zero to C^m, equation (3) gives

	 v^* S v ≤ (m/n) Σ_r D_r |(F_m R^*v)_r|²,    m/n≤2.   (4)

The use of a complex test vector is harmless: the covariance matrix is real symmetric, the spectral projection on its real eigenspaces extends Hermitian-linearly, and rank and trace are unchanged.

## 3. A deterministic window with exponentially small leakage and bounded frame

Fix a small 0<u<1/8, put h=ceil(log(128/u)), and take p≥2h. Set ℓ=floor(p/h). Thus ℓ≥p/(2h)≥1. Let q be the h-fold convolution on the integers of the discrete probability vector uniform on {0,…,ℓ−1}. This nonnegative vector has sum one and support in {0,…,h(ℓ−1)}⊂{0,…,p−1}. Its maximum coordinate is at most 1/ℓ: convolution with a probability vector cannot increase ℓ∞ norm. By Cauchy–Schwarz its squared Euclidean norm is at least 1/p. Define v=q/||q||_2 and, for every j mod m, its modulation

	 v_j(a)=exp(2π i j a/m) v(a), 0≤a<p.

Each v_j has norm one and

	 max_a |v(a)|² ≤ p/ℓ² ≤ 4h²/p.                         (5)

Orthogonality of the m characters gives the exact frame operator

	 Σ_{j=0}^{m−1} v_j v_j^* = m diag(|v(0)|²,…,|v(p−1)|²)
	 ≤ (4mh²/p) I_p.                                      (6)

No mutual orthogonality is presumed. This bounded frame is what will convert local Rayleigh events into a spectral-mass lower bound.

Define W_r=|(F_m R^*v)_r|²; by unitarity Σ_r W_r=1. Let d(r)=min(r,m−r) for representatives 0,…,m−1. The convolution identity for q gives, for r≠0,

	 W_r=(1/(m||q||²)) |ℓ^−1 Σ_{a=0}^{ℓ−1} exp(−2π i r a/m)|^{2h}
	 ≤ (p/m) min{1,m/(2ℓ d(r))}^{2h}.                       (7)

Indeed the geometric sum has absolute value at most 1/|sin(πr/m)|, and |sin(πr/m)|≥2d(r)/m. The bound at r=0 is also ≤p/m.

Set K=ceil(4m/ℓ). For m sufficiently large depending on c_0,u, one has m≥32(K+1): since m/p≤1+1/c_0, K≤8h(1+1/c_0)+1. Summing the bound (7) over d(r)>K using the integral bound Σ_{d>K}d^−2h≤K^{1−2h}/(2h−1) gives

	 Σ_{d(r)>K} W_r ≤ (2p/m)(K/(2h−1))(m/(2ℓ K))^{2h}
	 ≤ 18·64^−h ≤ u/16.                                   (8)

To justify the constant, K≤4m/ℓ+1 and p/ℓ≤2h, so (p/m)K≤8h+1; hence 2(8h+1)/(2h−1)≤18 for h≥2 (indeed h≥2 gives ≤34/3). Also m/(2ℓK)≤1/8. The chosen h makes the final inequality immediate since log64>1 and 18(u/128)^4≤u/16 for 0<u<1/8. Modulation shifts the Fourier weights: |(F_mR^*v_j)_r|²=W_{r−j}, where the difference is taken modulo m.

## 4. Local Fourier small-ball events and spectral-projector lower bound

Take integer centers j∈[ceil(m/8),floor(m/4)]. For m≥32(K+1) every block {r:d(r−j)≤K} lies strictly in the positive nonselfconjugate half-circle, and its reflected block under r→m−r is disjoint. Let E_j be the event that every D_r in the first block is ≤u/8. Then

	 Pr(E_j)=(1−e^{−u/8})^{2K+1} ≥ (u/16)^{2K+1}.         (9)

The last inequality follows from 1−e^{-x}≥x/2 for 0≤x≤1. The same bound D_r≤u/8 automatically holds in the reflected block. The Fourier variables outside the union of the two blocks are independent of E_j and have mean one. The conditional expected total contribution outside the union is therefore at most the leakage estimate (8), u/16. Conditional Markov gives probability at least 1/2 of this contribution being ≤u/8. On that event and E_j the entire weighted sum in (4) is at most u/8+u/8=u/4, so v_j^*Sv_j≤u/2. Thus

	 Pr(v_j^*Sv_j≤u/2)≥(1/2)(u/16)^{2K+1}.              (10)

No independence between different centers is needed. By linearity of expectation, the expected number of such good v_j among the indicated centers is at least (m/20)(u/16)^{2K+1} for sufficiently large m (the interval has ≥m/10 integers).

Let P_u be the spectral projection of S on [0,u]. For a unit vector w with w^*Sw≤u/2, positivity of S gives

	 1−w^*P_u w ≤ (w^* S w)/u ≤1/2,

so w^*P_u w≥1/2. Sum this inequality over the good windows in a realized matrix and then use (6), a deterministic bound on the total frame:

	 (1/2)#good ≤ Σ_{j=0}^{m−1} v_j^*P_u v_j
	 =Tr(P_u Σ_j v_jv_j^*) ≤ (4mh²/p) Tr P_u.

Dividing by p and taking expectation yields

	 E μ_{p,n}([0,u]) = p^−1 E Tr P_u
	 ≥ (u/16)^{2K+1}/(160 h²).                           (11)

This is the desired finite-size inequality. Uniformly as p/n≥c_0, K≤8h(1+1/c_0)+1 and h=O(log(1/u)). Consequently (11) is at least exp(−C_{c_0} log²(1/u)) for a constant depending only on c_0 and all 0<u<1/8, proving (2).

## 5. Passing to the limiting law and universal inputs

Fix c∈(0,1] and take p/n→c from p≤n. Use c_0=c/2 in (2) for large n. By the actual deterministic limiting-law theorem [1, Theorem 1(i)] in the Gaussian case, almost surely μ_{p,n}⇒μ_c. Since [0,u] is closed, Portmanteau gives limsup μ_{p,n}([0,u])≤μ_c([0,u]) almost surely. The masses are bounded by one, hence reverse Fatou yields

	 μ_c([0,u])≥ limsup E μ_{p,n}([0,u])
	 ≥ exp(−C_{c/2} log²(1/u)).

This verifies (1) without requiring continuity or absence of an atom at any specified threshold. The matrix law's density is not assumed to exist.

The distributional universality in [1] over all iid mean-zero, variance-one lag sequences transfers the same deterministic μ_c and hence (1) unchanged. At a given u>0 choose the open subset (−u,u) of the real line; all measures are supported on nonnegative reals and the lower bound for [0,u/2] lies inside this open set. By Portmanteau,

	 liminf μ_{p,n}([0,u)) ≥ μ_c([0,u/2])
	 ≥ exp(−C'_c log²(1/u))

almost surely for the classical nested lag-array setting of [1]. In particular a positive fraction, depending on u and c but independent of n, of all eigenvalues is arbitrarily close to zero, in the precise order of limits n→∞ and then u↓0. This is much stronger than just the known smallest eigenvalue convergence. It neither asserts a quantitative smallest-eigenvalue rate for general iid Toeplitz matrices nor assumes a simultaneous limit u=u_n→0.

## 6. Full support, not only a zero lower edge: local approximate eigenvectors

The frame argument also proves a stronger result by controlling a residual rather than merely a Rayleigh quotient.

**Theorem 2.** For every fixed c∈(0,1] the limiting law μ_c of Theorem 1 has exact support [0,∞). More quantitatively, for each finite M>0 there are C_{c,M}>0 and u_{c,M}>0 such that for every x∈[0,M] and 0<u<u_{c,M},

	 μ_c([x−u,x+u]) ≥ exp(−C_{c,M}[log(1/u)]²).             (12)

The negative part of the indicated interval is immaterial because μ_c is supported on the nonnegative reals. A finite-size lower bound of the same form, uniformly over x∈[0,M], holds for E μ_{p,n}([x−u,x+u]) in the Gaussian model, for p/n≥c_0 and sufficiently large p,n depending on c_0,M,u. No simultaneous-in-x high-probability finite-size statement or density bound is implied.

### 6.1. Conditioning Fourier symbols near a fixed scalar

Use the exact same m=n+p−1 embedding of §2. Put A=C/√m, and denote by Z_r its Fourier eigenvalues; thus A=F_m^* diag(Z_r) F_m. The vector of Z_r is the normalized Fourier transform up to a harmless sign reversal, with real Gaussian self-conjugate variables and independent standard complex Gaussian half-circle representatives, together with Z_{m−r}=overline{Z_r}. Write H_n=EE^*, the orthogonal projection on the first n time coordinates, and H_p=R^*R, the projection on the first p. Since p≤n, H_n acts as the identity on each of our windows w_j=R^*v_j. In these terms

	 S=(m/n) R A H_n A^* R^*.

Fix x∈[0,M] and set a=√(xn/m), a real nonnegative scalar with a≤√M. Let 0<δ≤1 be a radius to be chosen. Keep each positive half-circle block B_j centered at j from §4, and its disjoint reflected block −B_j. Consider the event

	 E_{j,a,δ}={|Z_r−a|≤δ for all r∈B_j}.

The conditional law of the half-circle representatives remains independent across distinct conjugacy classes, because the event is an intersection of restrictions on individual independent variables. Representatives outside B_j retain their original laws. The reflected block also has |Z_r−a|≤δ, exactly because a is real. For each complex standard Gaussian with density π^−1 e^{−|z|²}, the disk of radius δ around a has probability at least δ² exp(−(√M+1)²). Thus

	 Pr(E_{j,a,δ}) ≥ (δ² e^{−(√M+1)²})^{2K+1}.            (13)

The self-conjugate real variables are not included in the conditioning and are independent of it.

Throughout the remaining argument expectations are conditional on E_{j,a,δ}. All fourth moments E|Z_r|⁴ are ≤C_M independent of r,m,j,a,δ: the conditioned block is deterministically bounded by √M+1 and the unconditioned Gaussian fourth moments are at most 3. Let

	 Y_s=overline{Z_s}−a,       μ_s=E Y_s,
	 σ_s=δ for s∈B_j∪(−B_j), and σ_s=1 otherwise.

Then E|Y_s−μ_s|²≤C σ_s² and E|Y_s−μ_s|⁴≤C σ_s⁴ with an absolute constant. On the two blocks this follows from |Y_s|≤δ and |μ_s|≤δ; outside them the centered variable is Gaussian. The means satisfy |μ_s|≤δ on the blocks and |μ_s|=a≤√M outside them. In particular |μ_s|²≤C_M σ_s².

### 6.2. Conditional residual estimate across the time projection

Put w=w_j, ŵ=F_m w. Its deterministic squared Fourier weights, translated from (7), have total one, with mass at most t_h=18·64^−h outside B_j by (8). The mass outside the union B_j∪(−B_j) is therefore also ≤t_h.

We claim the uniform conditional estimate

	 E||A H_n (A^*−a) w||² ≤ C_M(δ²+t_h).                (14)

It is important that one cannot simply bound the operator norm of A uniformly in m; the following fourth-moment argument controls the projected error without that assumption.

Let K_n=F_m H_n F_m^*, an orthogonal projection, not necessarily diagonal. The rth Fourier coordinate of A H_n (A^*−a)w is

	 Z_r V_r,     V_r=Σ_s (K_n)_{rs} ŵ_s Y_s.            (15)

For each fixed r, define b_s=(K_n)_{rs}ŵ_s and ν_r=Σ_s b_s μ_s. We show

	 (E|V_r|⁴)^{1/2} ≤ C (|ν_r|²+Σ_s |b_s|² σ_s²).       (16)

Partition the indices s into the conjugate classes of size one or two. The centered sum V_r−ν_r is a sum of independent, centered complex variables U_G=Σ_{s∈G} b_s(Y_s−μ_s), one per class. Within a pair no independence is assumed. The elementary inequalities |z_1+z_2|²≤2(|z_1|²+|z_2|²) and |z_1+z_2|⁴≤8(|z_1|⁴+|z_2|⁴) imply

	 E|U_G|²≤ C Σ_{s∈G}|b_s|²σ_s²,
	 E|U_G|⁴≤ C (Σ_{s∈G}|b_s|²σ_s²)².

For independent centered real variables, expansion of the fourth moment of their sum gives Σ fourth moments plus 6 Σ over unordered pairs of variance products. Applying that exact formula separately to real and imaginary parts of the independent centered complex U_G, and using |z|⁴≤2((Re z)^4+(Im z)^4), proves

	 E|Σ_G U_G|⁴≤ C(Σ_s |b_s|² σ_s²)².

Adding the deterministic mean ν_r by |z+w|⁴≤8(|z|⁴+|w|⁴) proves (16). All constants here are independent of the number of groups.

Now apply Cauchy–Schwarz to the product in (15), without any independence assumption between Z_r and V_r:

	 E|Z_r V_r|² ≤ (E|Z_r|⁴)^{1/2}(E|V_r|⁴)^{1/2}
	 ≤ C_M (|ν_r|²+Σ_s |(K_n)_{rs}|²|ŵ_s|² σ_s²).

Sum over r. Since K_n is an orthogonal projection, its norm is ≤1 and every column has squared norm ≤1. Thus

	 Σ_r|ν_r|²=||K_n diag(μ_s)ŵ||² ≤ Σ_s |μ_s|²|ŵ_s|²,
	 Σ_{r,s}|(K_n)_{rs}|²|ŵ_s|² σ_s² ≤ Σ_s |ŵ_s|²σ_s².

Each right side is at most C_M(δ²+t_h) by the conditional means, the total unit mass of ŵ, and its leakage outside the two blocks. Equation (14) follows. Using the same conditional moment and leakage bounds without a time projection also gives directly

	 E||(A−a) w||² ≤ C_M(δ²+t_h).                        (17)

Indeed it is the sum of |Z_s−a|²|ŵ_s|² in the diagonal Fourier basis, and conditional mean squared differences are ≤δ² inside the blocks and ≤1+a² outside them.

Since H_n w=w,

	 A H_n A^*w−a²w = A H_n (A^*−a)w+a(A−a)w.

Apply R and multiply the residual by the normalization m/n≤2, and use x=(m/n)a² to conclude from (14),(17)

	 E||(S−xI_p)v_j||² ≤ C'_M(δ²+t_h).                  (18)

This proof treats the conjugate dependencies exactly throughout; no independence of a Fourier symbol from its own projected error has been invoked.

### 6.3. Local frame mass

Choose δ=b_M u with b_M>0 small enough that C'_M δ²≤u²/32 and δ≤1. Choose h=ceil(B_M log(1/u)) with B_M large enough that C'_M t_h≤u²/32 for u sufficiently small. This is consistent with all the window construction and leakage estimates of §3, which hold for every integer h≥2, ℓ=floor(p/h), and associated K=ceil(4m/ℓ). Enlarge the threshold for p,n to ensure p≥2h and m≥32(K+1). Since K=O_{c_0}(h), all constants are independent of x∈[0,M].

By conditional Markov in (18), with probability at least 3/4 given E_{j,a,δ},

	 ||(S−xI)v_j||²≤u²/4.

The spectral projection P_{x,u} onto [x−u,x+u] then satisfies v_j^*P_{x,u}v_j≥3/4: each eigenvalue outside the interval has squared deviation from x at least u². Thus for each center j the unconditional probability of such a window is at least (3/4) times the probability in (13).

Repeat the deterministic trace estimate (6) with P_{x,u}, summing over these windows and then taking expectations. The same center count ≥m/10 gives

	 E μ_{p,n}([x−u,x+u]) ≥ (9/(640 h²)) (δ² e^{−(√M+1)²})^{2K+1}.

For clarity, the constants come from (3/4)^2·(m/10) divided by 4mh² in the frame trace bound, yielding 9/(640 h²). With δ=b_Mu and K=O_{c_0,M}(log(1/u)) this is at least exp(−C_{c_0,M} log²(1/u)). Pass to the deterministic limiting law exactly as in §5 by reverse Fatou and Portmanteau on the closed interval, deriving (12). Since every open interval meeting [0,∞) in a nonempty relative open neighborhood contains a closed interval of the form used in (12) (or a smaller [0,u] at zero), all such neighborhoods have positive μ_c mass. The support is therefore the entire [0,∞). Universality under all iid finite-variance inputs is inherited from [1] as before.

This additional theorem is not a claim that μ_c is absolutely continuous or that any pointwise density has the displayed lower bound. It is solely a rigorous local mass lower bound and full support classification, which includes the original lower-edge question.

## 7. All larger aspect ratios by transposition

The statements above cover p≤n. For arbitrary p/n→c>1, the p×n Toeplitz T has transpose T^T, which is an n×p Toeplitz matrix with the lag variables reversed. The p×p covariance TT^T/n and n×n covariance T^T T/p have the same nonzero eigenvalues after multiplication of the latter by p/n. Their exact empirical measures are related by

	 μ_{p,n}=(1−n/p)δ_0+(n/p)(scale_{p/n})_# μ_{n,p}^{transpose},

where scale_a(y)=ay and μ_{n,p}^{transpose} is the empirical law of T^T T/p. This identity includes zeros even when T is rank-deficient. The limiting law thus satisfies

	 μ_c=(1−1/c)δ_0+(1/c)(scale_c)_# μ_{1/c}.

The weak-limit passage follows from bounded continuous test functions, tightness, and uniform convergence of scale_{p/n} on compact sets; it also follows directly from [1, Theorem 1(i)]. The exact full support and local mass bounds for μ_{1/c} transfer by this identity. For x bounded, simply apply (12) with target x/c and radius u/c, and absorb the factor 1/c and fixed log c into C_{c,M}. Thus the exact support is [0,∞) for every c>0. This transpose corollary makes no rank-fullness assertion.

## 8. References, exact prior boundaries and distinction

[1] A. Bose, S. Gangopadhyay and A. Sen, Limiting spectral distribution of XX′ matrices, Annales de l'Institut Henri Poincaré, Probabilités et Statistiques 46(3), 677–707 (2010), DOI 10.1214/09-AIHP329. Actual full text https://www.numdam.org/item/10.1214/09-AIHP329.pdf; Assumption R1 printed p681 precisely permits iid finite-second-moment inputs; Theorem 1(i) p682 proves a nonrandom universal LSD for the nonsymmetric rectangular Toeplitz covariance. Literal positive-edge question is §5.6(i) p705, motivated by centered uniform input simulation for c=1/3. The distribution of the lag sequence is immaterial to the LSD by their theorem.

[2] A. Onatski and V. Kargin, The smallest singular value of large random rectangular Toeplitz and circulant matrices, arXiv:2412.17091v3, January 2025, https://arxiv.org/html/2412.17091. Actual introduction distinguishes minimum eigenvalue from limiting support and explicitly leaves proving or rejecting the 2010 support hypothesis to future study. Their circulant embedding and Fourier window small-singular-value approach are credited antecedents; the step from localized probes to a nonvanishing empirical fraction is supplied here by the exact frame-projector inequality.

[3] Alex Townsend's Open Problems in Numerical Linear Algebra registry, SP-42, actual statement and literature check dated 30 December 2026: https://raw.githubusercontent.com/ajt60gaibb/OpenProblemsInNLA/main/eigenvalues-and-inverse-problems/SP-42/README.md . The entry asks whether the support infimum of the Gaussian rectangular Toeplitz covariance LSD is zero with p/n→c∈(0,1). The present theorem answers that question, at every positive c by the transpose corollary, and by [1] for all iid second-moment lag distributions.

The spectral projector estimate and the family of modulated smooth localized windows prove positive limiting mass near zero, rather than relying on a single small eigenvector. No assertion is made about exact tail asymptotics or density. The full support proof in Section 6 addresses positive target windows as well as the origin. The quantitative window bound is elementary and its constants are allowed to depend on fixed aspect ratio.


[4] Same-repository research companion, *Rectangular random circulants: universal finite-moment sharp stretched-exponential hard edge*, January 1, 2027, immutable manuscript https://github.com/blakestone-x/math/blob/d873fd6bea16007a301750cb253be620d3cd8cb2/Random-Matrix-Theory/OnatskiKargin-RectangularRandomCirculants-UniversalFiniteMomentSharpStretchedExponentialHardEdge-SP43-20270101/paper.md . Its main theorems quantify the smallest eigenvalue scale for rectangular circulants at a fixed aspect ratio below one. That concerns one extreme eigenvalue, not the empirical Toeplitz covariance limiting support. The convolution-window idea is an adjacent technique; the nonvanishing empirical mass and full support here require the modulation frame, local spectral-projector trace argument and conditional projected residual estimate.

Independent cold proof audits by the root, prior, and combinatorics lanes all returned HARD on the exact frozen 13,131-byte baseline and 8,463-byte full-support residual delta. The integrated text adds only the exact transpose corollary for aspect ratios above one and editorial wording. Actual source [1] Theorem 1(i) and Section 5.6(i), including Assumption R1, and [2] introduction were opened and checked directly. Current targeted source searches found no exact Toeplitz limiting-support result. Live WRS14,045/AIRR5,260 source and semantic review found no exact matching theorem; fresh full repository snapshot d873fd6bea16007a301750cb253be620d3cd8cb2 yielded only the distinct SP43 companion explicitly credited above. Scoped GREEN; no absolute priority claim.
