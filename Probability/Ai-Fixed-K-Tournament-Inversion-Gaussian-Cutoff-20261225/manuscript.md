# Exact Gaussian cutoff profiles for every fixed-cardinality tournament inversion walk

Reviewed manuscript, December 25, 2026. The exact candidate manuscript (26,356 bytes; SHA256 0a7f8b2d05e6aee3bfa5c9171147269631fbb4e79cc6101c97d094c6096c8230) passed two independent skeptical internal mathematical audits. External expert acceptance, formal kernel verification, and final research priority remain unconfirmed. We address Ai [1, §7(2)] for every fixed k≥2. The reachable subspaces and classical k=2 hypercube are prior. For k≥3 the contribution is a sharp profile, location, and window, accounting for both genuine aperiodic convergence and period-two obstruction. All logs below are natural.

## 1. Statement and conventions

A tournament on [n] is encoded by its edge orientation disagreements with a fixed initial tournament, as a vector in F_2^m, m=binom(n,2). Inverting a k-set X reverses the internal edges of X, so the walk adds v_X, the incidence vector of the edges of the complete graph on X. At each step choose a uniform k-subset independently. Fix k≥2, let n→∞ with n≥k+2, and set
      b=binom(k,2),          p=b/m=k(k−1)/(n(n−1)).
Consider either the lazy walk (probability 1/2 of no change, otherwise inversion) or the ordinary walk (always invert). Put γ=1 for lazy and γ=2 for ordinary. The reachable group H=span_{F_2}{v_X:|X|=k}, or the initial coset of H before translating origins, is the exact finite state space as classified by Ai [1, Theorem 1.4]. We start at the zero vector; symmetry makes all other starts identical for the corresponding translated stationary law.

The ordinary walk is periodic precisely when b is odd, i.e. k≡2,3 mod4; in this case we consider distance to the uniform law on the parity coset reached at time t, as well as its distance to the uniform law on all H. Otherwise the reference is uniform on H, as for the lazy walk. Write D_n(t) for the former, parity-adjusted if necessary, distance.

**Theorem.** For all fixed c∈R let
   t_n(c)=floor[ (log m)/(2γ p) + c/p ],
   z=exp(−γ c)>0.
Then
        D_n(t_n(c)) → 2Φ(z/2)−1,                        (1)
where Φ is the standard normal cumulative distribution function. In particular this gives total variation cutoff at
        t_0=(log m)/(2γ p)
with exact window of order 1/p=Θ_k(n²), and precise mixing-time quantiles
 t_mix(ε) = t_0 − [(1/γ)log(2Φ^{-1}((1+ε)/2))]/p + o(1/p)
for every fixed 0<ε<1, using the parity-adjusted convention when needed. Equivalently t_0∼ n² log n/[γ k(k−1)].

For the ordinary period-two walk, the distance to uniform on all H is always at least 1/2, so there is no ordinary mixing to tolerance below 1/2. Its FULL uniform-distance profile at the same times is
   1/2 + (1/2)Φ(u)−Φ(u−z),
                      u=z/2−(log2)/z,  z=exp(−2c).      (2)
It decreases continuously from 1 to 1/2 as c increases, while the parity-adjusted profile (1) decreases from 1 to 0. This records the genuine periodic behavior rather than claiming mixing of a periodic chain to all of H. For tolerances 1/2<ε<1 relative to the full uniform law, the corresponding quantile is obtained by the unique c solving (2)=ε.

Ai [1, §7(2), p14] explicitly asks for the mixing time and cutoff behavior of each fixed-k restricted inversion walk; his Proposition 6.2 gives the classical lazy k=2 case only. We answer all fixed k, including all k≥3, and recover the known hypercube profile when k=2. This result concerns uniform k-subsets, not growing k=k(n) or arbitrary nonuniform subset choices. It is independent of the full uniform-subset triangular profile.

## 2. Fourier notation and a robust parity tester

For F⊂E(K_n), write
  q(F)=P_X(|F∩E(K_n[X])| is odd),       η(F)=min(q(F),1−q(F)).
The character χ_F(y)=(−1)^{|F∩y|} on the edge group has eigenvalue 1−γ q(F) for the two walk conventions. The annihilator K of H consists of the F with q(F)=0. The larger space E of characters constant on all steps consists of the F with q(F)∈{0,1}. (This capital E denotes a vector space of edge sets, not an expectation.) For any of these spaces A write
      dist(F,A)=min_{B∈A}|F△B|.

Let C be the cut space, all sets δ(S) of edges between S and its complement (a vector subspace over F_2); J is the all-edge set of K_n. The following quantitative tester also recovers the prior exact annihilator classification.

**Lemma 1.** For each fixed k≥2 there is a constant C_k such that for all sufficiently large n and every F,
  dist(F,K) ≤ C_k n² q(F),
  dist(F,E) ≤ C_k n² η(F).                              (3)
In fact E=C+span(J) for odd k and E=span(J) for even k. If b is even then E=K; if b is odd then K has codimension one in E and E=K+span(J), with the character χ_J equal to −1 on every step. Thus K=C for k≡3, K=C+span(J) for k≡1, K={0} for k≡2, K=span(J) for k≡0 (all congruences mod4), in agreement with [1].

Proof. We write F_xy∈F_2 for the edge labels. For four distinct vertices a,x,y,z, choose a uniform (k−2)-set R disjoint from them. The sum mod2 of the parities of the edges of F inside the four k-sets R∪{a,y},R∪{a,z},R∪{x,y},R∪{x,z} is
             F_ay+F_az+F_xy+F_xz.                       (4)
All R-internal and R-to-vertex contributions cancel. If the vertices and R are chosen uniformly jointly, each of these four k-sets is individually uniform. If the sum is odd, at least one of the four parities differs from either chosen constant value (zero or one). Thus for random distinct a,x,y,z, probability (4)=1 is at most 4η(F). This works for k=2 with R empty.

Fix an anchor a and label every unordered pair {x,y} not containing a by
              g_a(x,y)=F_ax+F_ay+F_xy.
The difference of labels of adjacent pairs {x,y},{x,z} is (4). Let P_a be the fraction of uniformly chosen distinct adjacent pairs on this (n−1)-vertex complete graph whose labels differ. By the previous averaging, E_a P_a≤4η(F). For two independently uniform unordered pairs, the label difference probability is at most 2P_a: it is zero when they coincide, P_a when adjacent; when disjoint, join {x,y} to {z,w} through {x,z} with uniformly random orientations of the pairs, and the two successive comparisons are each distributed uniformly among adjacent pairs. A union bound proves the assertion. If p_a is the fraction of pair labels equal to 1, that independent difference probability is 2p_a(1−p_a)≥min(p_a,1−p_a). Hence some anchor has at most 8η(F) minority fraction among its g_a labels.

Set c∈F_2 to the majority label for this anchor, t_x=F_ax for x≠a, and t_a=c. The graph F_0 defined by F_{0,xy}=t_x+t_y+c agrees with F on all anchor edges, and on all non-anchor edges except the minority labels. Thus F_0 is a cut plus possibly J, and
                 |F△F_0|≤4η(F)n².                     (5)
Since the probability of sampling any specified error edge is p, a union bound gives |q(F)−q(F_0)|≤p |F△F_0|≤C'_k η(F), for a constant depending only on k. We now classify which such near-cut graphs can have parity close to constant.

If k is odd, the parity of any cut on X is zero: for a cut determined by S it counts |X∩S|(k−|X∩S|), even when k is odd. Thus q(F_0) is exactly the constant bit b c mod2. In particular F_0∈C+span(J). If q(F) is sufficiently small that q(F_0) cannot equal 1, it is zero and F_0 is in the explicit annihilating subspace of cuts and, when b even, J. If q(F) is bounded away from zero, the bound for dist(F,K) in (3) is trivial by |F|≤m. Equation (5) proves the bound for the constant-parity space in all cases. Setting η=0 proves there are no other constant-parity characters.

If k is even, write a_0=min(|S|,n−|S|)≤n/2 for the size of the smaller cut side of F_0. The parity of its sampled cut is |X∩S| mod2. One may use the smaller side because k even. Uniformly over a_0 and n≥4k,
 P(|X∩S|=0)≥c_k>0,
 P(|X∩S|=1)≥c_k a_0/n,                                (6)
for example by the hypergeometric formulas and the bound (n−a_0−k+1)/n≥1/4. If η is sufficiently small that q(F_0) is close to a constant zero or one, the constant must be b c mod2; otherwise closeness contradicts the first bound (6). In this case the odd-cut probability is at most (1+C'_k)η(F), and the second bound implies a_0≤C''_k η(F)n. Deleting the cut from F_0 costs at most a_0 n, so F differs from the constant graph cJ in at most C_k η(F)n² edges. This proves the second bound for η small, and for η bounded below it is trivial. If q is sufficiently small, the constant bit b c is zero, giving an annihilating constant graph and the first bound with η=q. If q is bounded below, that bound again trivial. The exact annihilating spaces stated now follow by taking q or η zero and by direct parity of J. □

The kernel and constant-parity descriptions agree with the prior classification; the quantitative tester is the mechanism for the profile, not a claim that the state-space answer is new. The ordinary walk on H has period 2 precisely when E≠K (the nontrivial −1 character), otherwise it is aperiodic: in the Fourier diagonalization all nontrivial characters then have absolute eigenvalue <1.

For subsequent use let A=K for the lazy walk or ordinary aperiodic walk. For the ordinary walk when b odd, let A=E; restriction of characters to the time-parity coset identifies characters up to A, with possible sign. For each quotient F+A choose an arbitrary representative of minimum cardinality and call r=|F| its weight. For the reference uniform law, the restrictions of the corresponding characters form an orthonormal basis (real-valued ±1 functions), on H or on its affine parity coset. This follows from ordinary finite abelian character orthogonality, and on the affine coset the same proof applies after translating to its underlying subgroup. The Fourier coefficient of the time-t density in this basis is E_walk χ_F=(1−γ q(F))^t, since we started at zero. This also holds on the time-parity coset, even when a different representative would change a sign. The constant coefficient is 1 using representative zero.

Let d_eff(F)=q(F) for lazy and η(F) for ordinary. By (3) and the equality E=K for ordinary aperiodic, there is a constant c_0=c_0(k)>0 with
             d_eff(F)≥ c_0 p r.                         (7)
For the parity-adjusted ordinary walk this uses A=E. In all cases
          |1−γ q(F)|≤exp(−γ d_eff(F)).                 (8)
Every nonzero vector in A has support size at least n−1 for all sufficiently large n: a nonempty cut has at least n−1 edges, a complemented cut at least m−floor(n²/4)≥n−1 for n≥5, and J has all m edges. This elementary fact will give small representative uniqueness and moment independence later.

## 3. Additive sparse-character estimate

A coarse expansion such as (7) alone does not produce the sharp cutoff constant because numerous sparse characters are the slow modes. We prove an estimate that keeps the exact low-edge coefficient and simultaneously controls high-incidence entropy.

Let δ>0 be small, possibly tending slowly to zero, and consider a minimum-weight representative F with
                   r≤δ² n².                            (9)
Define U={vertices of degree in F greater than δ n}. Let F_H consist of all F-edges incident with U, F_L=F\F_H, and put R=|F_H|, ℓ=|F_L| (r=R+ℓ). Then
        |U|≤2R/(δ n)≤2δ n,
        maximum degree of F_L≤δ n.                     (10)
The first inequality follows by summing degrees in F over U; all counted edges in F_H contribute at most twice. Notice also that F_H is itself a minimum-weight representative of its own A-coset: for any B∈A the triangle inequality for cardinality gives
       |F_H△B|≥|F△B|−ℓ≥r−ℓ=R.                        (11)
By (7), applied to F_H, its effective parity probability is at least c_0 p R. In the ordinary case effective parity equals q(F_H) here, since q(F_H)≤pR≤pδ² n²<1/2 for small δ. The same equality holds for all F satisfying (9). Therefore
       q(F_H)≥c_0 p R,        d_eff(F)=q(F).             (12)

Now divide the event of odd F parity according as the sampled k-set X avoids U or hits U. When X avoids U, only F_L edges matter. If Y is the number of its sampled F_L edges, the pointwise inequality
       1{Y odd} ≥Y−2 binom(Y,2)
holds for all nonnegative integers. Apply it after multiplying by the avoidance indicator. A given F_L edge has probability p of being sampled, and loss probability from a simultaneous hit of U is ≤p |U|(k−2)/(n−2) by a union bound on the remaining sampled vertices. Adjacent pairs of distinct F_L edges have count at most ℓ δ n (sum of choose-two degrees); each pair is contained in X with probability (k)_3/(n)_3=p(k−2)/(n−2), zero for k=2. Disjoint pairs have count≤ℓ²/2 and sampling probability (k)_4/(n)_4=O_k(p/n²), zero for k≤3. By (9),(10) we conclude
 P(odd F_L parity, X avoids U) ≥p ℓ(1−C_k δ−C_k ℓ/n²)
                             ≥p ℓ(1−C'_k δ).          (13)
All constants here uniform as n grows.

When X has odd F_H parity it necessarily hits U. The only loss in total F parity on this event occurs when F_L is also odd. Its probability is bounded by the probability that X hits U and contains at least one F_L edge, at most
       p ℓ |U| (k−2)/(n−2)
           ≤ C_k p ℓ R/(δ n²) ≤ C_k δ p R
by (9),(10). Thus by (12), for δ sufficiently small,
 P(odd F parity, X hits U)≥ q(F_H)−C_k δ p R≥ (c_0/2)p R.
Adding to (13) proves the key additive bound
       d_eff(F)≥ p[(1−C_1 δ)ℓ+c_1 R]                   (14)
for fixed k constants C_1,c_1>0. The additivity is important: a mere maximum or weighted average of the two bounds would unnecessarily weaken the window.

We also need a count for graphs with such a decomposition. Given (ℓ,R), the high vertex set U has size h≤2R/(δ n). For each such h choose it in≤n^h ways and choose its incident edge pattern in≤2^{hn} ways, then low edges in ≤binom(m,ℓ)≤m^ℓ/ℓ! ways. Summing h gives
  #{F with parameters (ℓ,R)}
        ≤ exp(C_2 R/δ) m^ℓ/ℓ!                         (15)
with an absolute constant C_2: h n≤2R/δ, h log n≤h n, and the at most 1+2R/(δ n) possible values of h are absorbed into exp(C R/δ). If R=0 then h=0, so the factor for high choices is exactly 1. This is an upper count for actual graphs, hence also for the chosen canonical representatives; no assumption about uniqueness of the minimizing cut is required.

## 4. Uniform Fourier tails at the exact proposed window

Let c∈R be fixed and t=t_n(c). For n large t>0, and
           2γ t p = log m+2γ c+o(1),                  (16)
where integer rounding contributes O(p)=o(1). Let f_n be the density of the time-t distribution relative to its prescribed uniform reference. We show that for each fixed c, all Fourier coefficients of f_n can be approximated in L² by its characters of bounded representative weight.

Choose δ=A_0/log m with fixed A_0 sufficiently large (depending only on k), and n so large that all sparse estimates hold. For representatives of weight r>δ² n² use (7),(8),(16). There are at most binom(m,r) possible representatives of weight r. Since r>δ² n², its logarithmic count is bounded by r log(em/r)=O_k(r log log m), whereas its squared Fourier coefficient is at most exp[−c_0 r(log m+2γ c+o(1))]. The sum of these contributions over r>δ²n² is o(1), uniformly for fixed c: the count exponent is eventually dominated by (c_0/2)r log m. This includes negative ordinary eigenvalues in the dense region, because we have used η throughout.

For r≤δ² n² use (14),(15) and (16). The contribution of parameters (ℓ,R) to the sum of squared Fourier coefficients is at most
 exp(C_2 R/δ) m^ℓ/ℓ! ×
 exp[−(log m+2γ c+o(1))((1−C_1δ)ℓ+c_1R)].
Since δ log m=A_0, for fixed c this is bounded eventually by
        exp(K_c ℓ)/ℓ! × m^{−(c_1/2)R},                (17)
with K_c finite depending on k,A_0,c. To see the high exponent, choose A_0 with C_2/A_0<c_1/4 and absorb the fixed c term for large n; the low exponent after subtracting log m is C_1 A_0−2γ c+o(1), bounded by K_c. Summing (17) over R≥1 and ℓ≥0 gives o(1), because the exponential series over ℓ is finite and the geometric high-edge sum tends to zero. For R=0, ℓ=r and the bound is exp(K_c r)/r!. Thus for any integer cutoff L≥0,
    limsup_{n→∞} Σ_{canonical F : |F|>L}
                      |1−γ q(F)|^{2t}
                  ≤ Σ_{r>L} exp(K_c r)/r! .           (18)
The right side tends to zero as L→∞. This is the required uniform L² tail control at each fixed central offset, even c negative; it is much stronger than an upper bound just well after cutoff.

## 5. Small Fourier weights converge to a Gaussian likelihood

For each fixed integer r and an arbitrary r-edge set F, elementary inclusion-exclusion gives
        q(F)=rp+O_{r,k}(n^{-3})                        (19)
uniformly over its graph type. Indeed the expected number of sampled F edges is rp, and the difference from its odd-parity probability is nonnegative and at most twice the expected number of sampled pairs of distinct edges (the same pointwise bound as above). Each pair probability is O_k(n^{-3}) or smaller, and there are at most binom(r,2) pairs. At fixed r, all eigenvalues used here are positive for n large.

Set θ_n=(1−γ p)^t. By (16), p²t=O((log n)/n²)→0, so
                  sqrt(m) θ_n → z=exp(−γ c).          (20)
Equation (19) and Taylor's formula for log(1−x) yield, uniformly over fixed-size F,
        (1−γ q(F))^t = θ_n^r (1+o(1)),                 (21)
because the logarithmic difference from r log(1−γ p) is O_{r,k}(n^{-3}), multiplied by t=O_k(n² log n). Since every nonzero A-vector has weight at least n−1, any edge set of weight≤L (fixed) is the UNIQUE minimum representative of its coset for all sufficiently large n: a different representative of no larger weight would give a nonzero A-vector of weight≤2L. Thus the low-weight Fourier partial sum of f_n, with Parseval in the reference space of §2, differs in L² by o(1) from
       P_{n,L}= Σ_{r=0}^L θ_n^r
                    Σ_{F⊂E(K_n), |F|=r} χ_F.           (22)
Indeed the squared coefficient error for each fixed r is o(1) times θ_n^{2r}, and binom(m,r) θ_n^{2r} remains bounded by (20). Combining (18),(21) we have
  lim_{L→∞} limsup_{n→∞} ||f_n−P_{n,L}||_{L²}=0.        (23)

Under the uniform reference law on H or the time-parity coset, let ξ_e=χ_{ {e} } be the edge signs. They are independent fair signs up to every FIXED order for all sufficiently large n. Indeed for any nonempty set F of a bounded number of edges, its indicator vector is not in A, so the expectation of its character is zero under the reference law by orthogonality. The finite character inversion formula on {±1}^h then gives joint uniformity on any h chosen distinct edges for every fixed h and large n. In particular
             Z_n=m^{-1/2} Σ_e ξ_e ⇒ Z∼Normal(0,1),      (24)
by the method of moments: each fixed moment of the left sum exactly matches that of m independent fair signs once n is sufficiently large, and the independent-sign central limit moment sequence is Gaussian and moment determinate. This argument is equally valid on an affine parity coset, since nonconstant character expectations there are zero. We do not assert globally independent signs on the constrained groups.

The inner sum in (22) is the r-th elementary symmetric function E_r(ξ) of the m signs. We recall a direct proof of its limit:
   m^{-r/2} E_r(ξ) ⇒ H_r(Z)/r!,
where H_r are the probabilists' Hermite polynomials, defined by H_0=1,H_1=x,H_r=xH_{r−1}−(r−1)H_{r−2}. The Newton identities for elementary symmetric functions give
       r E_r = Σ_{j=1}^r (−1)^{j−1} E_{r−j} P_j,
       P_j=Σ_e ξ_e^j.
Here P_j=m for even j and P_j=sqrt(m) Z_n for odd j. Divide by m^{r/2}. For j=1 the corresponding factor is Z_n, for j=2 it is 1, and for j≥3 it tends to zero in probability (Z_n tight). Inductively the normalized E_r are tight, and converge jointly to the polynomials Q_r(Z) with r Q_r=xQ_{r−1}−Q_{r−2}; Q_0=1, Q_1=x. Hence Q_r=H_r/r!, proving the joint assertion for each fixed range. Using (20) in (22) gives
           P_{n,L} ⇒ Q_L(Z):=Σ_{r=0}^L z^r H_r(Z)/r!.  (25)
For fixed L the second moments of P_{n,L} are uniformly bounded: by orthogonality they equal Σ_{r≤L} binom(m,r)θ_n^{2r}. Therefore the absolute first-moment quantities used below converge by uniform integrability.

The Gaussian Hermite generating function and orthogonality,
   exp(zZ−z²/2)=Σ_{r≥0} z^r H_r(Z)/r!,
            E H_r(Z)H_j(Z)=1{r=j} r!,
imply Q_L(Z)→exp(zZ−z²/2) in L². These identities follow, for example, by expanding exp(tx−t²/2) and taking Gaussian expectations of the product for t,u, which equals exp(tu). Thus we can take L→∞ in (23),(25), including absolute first-moment tests using the Lipschitz inequality ||f−a|−|g−a||≤|f−g| and Cauchy–Schwarz on the L² error.

In particular the variation distance of f_n from the reference uniform density 1 tends to
       (1/2) E|exp(zZ−z²/2)−1| = 2Φ(z/2)−1.            (26)
For the equality, the density exp(zx−z²/2) against the standard normal shifts its mean to z; the two densities intersect at x=z/2, so the positive difference integrates to Φ(z/2)−Φ(−z/2). Equation (26) proves (1).

## 6. Periodicity and mixing-time conclusions

When b is odd and the ordinary walk is used, all steps have odd total edge parity; H splits into index-two parity cosets by χ_J, so the distribution always lies on its appropriate coset. If π_t denotes uniform on that coset and π uniform on H, then π_t=2π on the coset. The TV distance of the time-t distribution to π is exactly
      1−E_{π_t} min(f_n,1/2).
By the same truncation argument (min(·,1/2) is 1-Lipschitz on real values), its limit is 1−E min(exp(zZ−z²/2),1/2). Break at u=z/2−log(2)/z; exponential tilt integrates the lower part as Φ(u−z), and the capped upper part as (1/2)(1−Φ(u)). This establishes (2) and the persistent floor 1/2. For z>0 the expression (2) strictly increases with z, since φ(u−z)=φ(u)/2 and differentiation gives derivative φ(u)/2>0, where φ is the standard normal density. This also proves the asserted unique intermediate quantile.

For the prescribed reference distance D_n(t), monotonicity in t follows by total variation contraction of the transition: in the periodic adjusted case uniform on H_t maps to uniform on H_{t+1}, and otherwise the reference is stationary. The limit (1) is continuous strictly decreasing in c with range (0,1). Thus the unique solution c_ε=−(1/γ)log(2 Φ^{-1}((1+ε)/2)) brackets the mixing time between t_n(c_ε−δ) and t_n(c_ε+δ) for every fixed δ>0 and sufficiently large n. This proves the precise mixing-time quantile formula. It also proves that the location t_0 has a sharp order 1/p window: the profile takes distinct values strictly between zero and one at offsets of that order, and t_0/(1/p)=(log m)/(2γ)→∞. The same bracketing with (2) proves the full-uniform quantiles for tolerance >1/2; distance never falls below 1/2 for the periodic chain. This is the exact fixed-k cutoff behavior requested in [1, §7(2)].

## 7. Prior and verification details

[1] Jiangdong Ai, *Triangular cutoff threshold for the inversion walk on tournaments and the state space of restricted inversions*, arXiv:2603.01368v3, https://arxiv.org/pdf/2603.01368v3 . Source setup §2, state space Theorem 1.4, and classical k=2 lazy hypercube cutoff Proposition 6.2 (p14), explicit fixed-k mixing open problem §7(2) directly checked. Earlier cutoff-at-n versions do not alter this separate question. The exact constant fields, parity restrictions and state-space classification are already known; our quantitative tester and Gaussian profiles are the contributions.

[2] Alon, Powierski, Savery, Scott and Wilmer, *Invertibility of digraphs and tournaments*, SIAM J Discrete Math 38 (2024),327–347, original inversion walk model. Full uniform-subset triangle-threshold and central-profile results are separate; no duplicate claim.

[3] R. Meshulam and N. Wallach, *Homological connectivity of random k-dimensional complexes*, arXiv:math/0609773, https://arxiv.org/abs/math/0609773 . Complete 2-complex coboundary expansion and cochain support counting are classical context particularly for inversion by triangles (k=3); their homological threshold for random k-dimensional complexes is not this walk's exact time-t Gaussian likelihood profile. We do not claim novelty for the familiar idea of deriving parity expansion from local coboundary tests, and provide our rectangle tester for all fixed k, treating even k and the constant-parity direction as well.

[4] Classical hypercube Gaussian cutoff profiles and finite abelian Fourier analysis, the latter also used in [1], are prior. The generating-function Hermite argument is an elementary version of the usual normal-likelihood shape; no claim of a new central limit theorem or Hermite identity.

The auxiliary `checker.py` (1,261 bytes SHA256 184c530a6292617b62eea5528565dd0695c3e3e3d8adea3ea4397fbd05675c26) exhaustively enumerates every edge character for 4≤n≤6, 2≤k≤n−2, and compares its exact sampled parity count with the prior annihilator and the constant-parity description. It also checks the two-edge Fourier formula q({e,f})=2p−2 P(X contains all endpoints of e∪f) with exact Fractions. Actual output: 100,836 exact checks passed. This is only finite identity verification; the high/low expansion estimate and L² asymptotic profile are proved in the manuscript without numerical extrapolation.

Independent direct WRS queries across the current catalog for exact source 2603.01368, “fixed k restricted inversion walk mixing cutoff”, and “clique flips random walk tournament fixed cardinality” returned zero matching works. Conventional primary author/title and structured random-walk queries located [1] and adjacent graph/cochain and hypercube literature, not an exact general fixed-k Gaussian profile for this clique-flip model. Internal repository exact source prior was absent before the separate central uniform-subset result, which addresses a different walk. Prior search remains provisional; no human peer review, formal proof-checker label, or author acceptance claimed.

Independent review receipts: `audit-director.md` (2,215 bytes) and `audit-taranenko3.md` (8,143 bytes; SHA256 6b083839df9e63c11aa2c805fce43eefe2c561d29621af002c6971debc4eb9f1). Both passed the full mathematical proof in the exact candidate source above; this version changes review status and these provenance lines only. The checker covers only the stated finite identities, not the asymptotic theorem.

**End reviewed manuscript.**
