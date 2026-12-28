# All random affine-code syndromes: full joint Gaussian shell-count limits and quenched empirical all-moment normality

December 28, 2026. Distinct affine extension of the [binary full CLT](README.md), [variance escape](Variance-Escape-Spectral-Covariance.md) and independently authored [q-ary zero-syndrome companion](All-Prime-Power-Alphabets.md). This manuscript gives arbitrary affine syndrome and empirical all-coset results. Two independent mathematical/source audits and director reconstruction passed. External review and novelty provisional; no extra named solve count.

## 1. The theorem and source scope

Fix any prime power q≥2. Let K be m-by-n iid-uniform matrix over F_q, m/n→λ∈(0,1), D=q^m. For deterministic syndrome b∈F_q^m and integer weight i>0, let

 X_i(b)=|{x∈F_q^n: Kx=b, |x|=i}|, N_i=binom(n,i)(q-1)^i.

For i/n→γ∈(0,1) suppose λ<h_q(γ), where h_q(t)=[-t log t-(1-t)log(1-t)+t log(q-1)]/log q, with continuous extension at 0,1. Define β_b=q-1 for b=0 and β_b=1 for b≠0. Use normalized centered variables

 Z_i(b)=(X_i(b)-N_i/D)/sqrt(β_b N_i/D).

Exact iid means E X_i(b)=N_i/D; exact finite variance is (q-1)N_i/D(1-1/D) for zero syndrome and (N_i/D)(1-(q-1)/D) for nonzero syndrome. Thus the displayed normalization is asymptotically the true standard deviation; one may use exact finite standard deviations instead. The cases q=2, q>2 are treated uniformly.

Set u=(q-1)/q, let [l,h]={t∈[0,1]: h_q(t)≥1-λ}. It is a nondegenerate interval containing u in its interior, with l∈(0,u), h∈(u,1]; h=1 occurs when h_q(1)≥1-λ. Put z_- =1-h/u, z_+=1-l/u. For γ∈(0,1) define

 a=√[γ(1-γ)/(q-1)], d0=γ(q-2)/(q-1),
 I_γ={θ∈[0,π]: z_-≤d0+2a cosθ≤z_+},
 v_γ=|I_γ|/π.

This is a closed interval, possibly empty or a point. The centered Gaussian N(0,v_γ) includes the degenerate δ_0 if v=0. Full variance v=1 iff both arcsine endpoints d0±2a lie in [z_-,z_+], equivalently
 λ≥1-min{h_q(u(1-d0-2a)),h_q(u(1-d0+2a))}.
 The formula may give no-loss thresholds outside the stipulated λ<h_q(γ), in which case that regime is not available. v=0 exactly when the two intervals overlap only trivially (empty or a single point). This zero-variance regime can occur for q>2 and sufficiently high γ, even though λ<h_q(γ) and the expected count is exponentially large.

For a fixed collection of shell sequences i_{j,n}/n→γ_j obeying these inequalities, assume every pairwise weight difference eventually fixed integer k or diverges in absolute value. General moving differences are treated by subsequences as in binary parent. Let V be the covariance matrix with V_jj=v_{γ_j}; a fixed difference k gives

 V_jl=π^-1 ∫_{I_γ} cos(kθ)dθ

(same γ necessarily), and diverging differences give zero. Duplicate shells are allowed, k=0 giving exact duplication. This is a PSD matrix as a limit of truncated Gram matrices.

**(A) Fixed arbitrary affine syndromes.** For any fixed finite number of deterministic syndrome sequences b_{s,n} (some zero, some nonzero), identify two nonzero syndromes if one is a nonzero scalar multiple of the other. Such classes' entire weight counts are identically equal, since x↦cx is a weight-preserving bijection between their fibers. Assume their projective equivalence pattern, and zero-vs-nonzero status, is eventually fixed (otherwise take subsequences). Then the array (Z_{i_j}(b_s)) converges weakly to the same Gaussian shell vector N(0,V) for each distinct syndrome class, with independent Gaussian vectors across distinct classes, including the zero class. This is true even for linearly dependent lists of ≥3 distinct projective syndromes. Finite correlations between distinct classes vanish asymptotically, but same-class neighboring shells can have nonzero limiting covariance despite finite raw covariance zero. For every fixed linear combination of the standardized array, the exact escaped second moment is finite-n limiting variance minus the Gaussian limit variance, with the two iterated limsup/liminf raw-tail limits as in the binary companion. This includes the v=0 phase. In particular each scalar has escaped fraction 1-v_γ and second-moment UI iff v_γ=1.

**(B) Quenched empirical law of all affine cosets.** For each realized K, form the empirical measure of the shell vector Z_{i_j}(b) over all nonzero syndromes b, each equally weighted (equivalently one representative per nonzero projective class, because each class has q-1 elements and identical count vectors). Then this random probability measure converges in probability, weakly, to deterministic N(0,V). More strongly it converges in probability against every continuous function of polynomial growth, and in every fixed finite-order Wasserstein metric. Thus conditional on a single typical sampled code with many actual cosets, the normal approximation describes the entire ensemble of its nonzero cosets, not merely a fixed syndrome averaged over codes. Every fixed mixed polynomial moment of this empirical measure converges in probability to the Gaussian value, even when the corresponding annealed raw moment for one random code and one syndrome diverges. This is not annealed moment convergence and not an assertion that every coset is typical. Including the zero syndrome in the empirical average with weight 1/D leaves these conclusions unchanged (proof below). The statements also hold when K is conditioned full row rank, for its uniform (n-m)-dimensional kernel and the actual cosets, with natural means and standard deviations asymptotic to those above.

Source: Vladimir Blinovsky, Uri Erez, Simon Litsyn, Weight distribution moments of random linear/coset codes, Designs Codes Cryptogr. 57 (2010) 127–138, DOI https://doi.org/10.1007/s10623-009-9356-1 (published online 2009). They derive exact third-order covariance, extended to random coset codes. The full text copy and abstract were directly read at https://www.academia.edu/24016991/Weight_distribution_moments_of_random_linear_coset_codes . Ibrahim Özen, Fourth moments of the code-weights, Comm. Algebra 51(4) (2023) 1761–1771, DOI https://doi.org/10.1080/00927872.2022.2143514 , direct full https://openaccess.marmara.edu.tr/server/api/core/bitstreams/29356379-6305-4a93-97b7-2b1d874edab9/content , gives exact finite fourth joint moments of the iid generator message-enumerator over F_q by line configurations. His §1.2–1.3 explicitly uses independent linear images and proportional line identifications. This prior and Linial–Mosheiff's fixed-density distribution question (arXiv1806.08392 §6.2), Samorodnitsky's linear-order moments (2205.02051), and Ledoux's Krawtchouk spectral arcsine (EJP 2005) are credited; no new claim for these classical mechanisms. Here the weak count CLT, variance escape, distinct-class joint independence, and quenched empirical all-moment law are the material extensions. We do not claim to resolve some different question about guesswork, decoding performance, security, code construction or the distribution of one uniformly chosen codeword.

## 2. Exact projective dual formula and moment normalization

Use a nontrivial additive character χ:F_q→C of modulus 1, with usual Fourier characters χ(x·z) on G=F_q^n and normalized uniform measure μ. For i>0 set

 f_i(z)=N_i^-1/2 Σ_{|x|=i} χ(x·z).

This is real radial: the nonzero symbol sum in each selected nonzero coordinate is -1 and in each selected zero coordinate q-1. In particular f_i(cz)=f_i(z) for c∈F_q^*. Fourier coefficient fhat_i(x)=N_i^-1/2 1_{|x|=i}, E f_i=0 and E f_i f_j=δ_ij by orthogonality (characters can conjugate in the Fourier definition; radial shell is invariant by negation). The exact expansion 1_{Kx=b}=D^-1 Σ_{a∈F_q^m} χ(a·(Kx-b)) yields

 Z_i(b)=D^-1/2 Σ_{a∈F_q^m\{0}} χ(-a·b) f_i(K^T a)/√β_b.

Let P_m be a deterministic section of projective nonzero lines of F_q^m, one representative a per line, size H=(D-1)/(q-1). Group scalar multiples. Then

 Z_i(b)=D^-1/2 Σ_{a∈P_m} c_a(b) f_i(K^T a),
 c_a(b)=w_a(b)/√β_b,
 w_a(b)=Σ_{s∈F_q^*} χ(-s a·b)
       =q-1 if a·b=0, and -1 otherwise.

These marks are real, uniformly bounded in q fixed and invariant to choice of projective representative. Different projective messages always independent in pairs, and every linearly independent list of representatives has joint independent uniform images. This is exactly the iid K model, no conditioning on actual distinctness of images.

Exact sums of unnormalized marks are easily computed over all messages and divided by q-1, then excluding a=0:

 Σ_{a∈P_m} w_a(0)^2=(q-1)(D-1),
 Σ_{a∈P_m} w_a(b)^2=D-(q-1) for b≠0,
 Σ_{a∈P_m} w_a(b)w_a(c)=-(q-1) when b,c represent distinct syndrome classes.

For the second formula, a·b uniform over F_q for uniform full a, where w has mean zero and second moment q-1. For the third, if both b,c nonzero and nonproportional, (a·b,a·c) independent uniform gives mean product zero; if one zero, the same holds because other mean zero. In all cases a=0 contributes (q-1)^2; subtract it before dividing by q-1. If same nonzero class marks coincide. It follows

 (1/D) Σ_{a∈P_m} c_a(b)c_a(c) → 1_{same class}.

Moreover exact Cov(Z_i(b),Z_j(c)) is δ_ij times that finite mark sum divided by D, since independent projective message images kill cross terms and E f_i f_j=δ_ij. This gives exact variance formula in §1 and finite cross covariance, not approximate. In particular true standard deviations are asymptotic to our chosen scale.

## 3. q-ary common spectral cutoff

For clarity recall the q-ary spectral derivation (the independently authored zero-syndrome note also includes it). Let W∼Bin(n,u), u=(q-1)/q, π_n(k)=q^-n binom(n,k)(q-1)^k. On G use z(x)=1-|x|/(nu)=(n(q-1))^-1 Σ_{l=1}^n Σ_{s≠0} χ(s x_l). Multiplication by z in normalized basis f_i is tridiagonal with

 J(i,i+1)=sqrt[(i+1)(n-i)/(q-1)]/n,
 J(i,i)=i(q-2)/[n(q-1)].

To verify: each weight i+1 character has i+1 preimages under addition of a single nonzero-coordinate character; each weight i-1 has (n-i+1)(q-1) preimages; each weight i character has i(q-2) preimages (a nonzero coordinate changes to a different nonzero symbol). Divide by n(q-1) and use shell normalization N_i. Thus for fixed i/n→γ, finite walk moments tend to the constant tridiagonal operator with diagonal d0 and adjacent off-diagonal a in §1. Its spectral measure at a coordinate is the law of d0+2a cosΘ, Θ uniform [0,π]. Between indices at fixed difference k it is the corresponding signed cosine(kΘ)-weighted push-forward. For indices whose differences diverge, all fixed path moments eventually zero. Polynomial approximation applies on the common compact z-support [-1/(q-1),1]; off-diagonal variation controlled by geometric mean diagonal masses as in binary parent. The diagonal limits atomless because 0<γ<1 implies a>0. Their largest atom mass tends to zero.

Let ρ_n=max_{j,k} π_n(k) f_{i_j}(k)²→0, and t_n=max(√ρ_n,1/n)→0. Keep the band B={k: D π_n(k)≥t_n}, an integer interval by binomial unimodality. Then its endpoint proportions converge to [l,h] of §1: the entropy estimate log_q π_n(k)=n(h_q(k/n)-1)+O(log n) uniform all k follows from elementary binomial coefficient entropy upper/lower bounds, and log t_n=o(n). This works if h=1, including equality at h_q(1), whether the endpoint itself is kept or omitted for a particular n. Since both possible nonempty excluded tails lie eventually at a fixed positive distance in proportion from the unique mode u (λ>0), the ratios of successive masses toward the outside are bounded above by κ<1 independent of n; this holds all the way to the endpoints, including k=n. Each excluded mass is <t_n/D, and summing the geometric tails gives P(W∉B)=O(t_n/D). Kept atoms by construction have mass≥t_n/D. This atom cutoff avoids problems with the uppermost q-ary tail when h=1.

Set F_i=f_i 1_{|x|∈B}-E(f_i 1_{|x|∈B}). Then E F_i=0, ||F_i||₂≤1,
 ||F_i||∞≤√(D ρ_n/t_n)+O(√(t_n/D))=o(√D),
 sup_x |Fhat_i(x)|≤N_i^-1/2+O(√(t_n/D))=o(D^-1/2).
 At x=0 the latter coefficient vanishes; others follow by Cauchy–Schwarz over the excluded band. The entropy inequality λ<h_q(γ) gives N_i^-1/2=o(D^-1/2). These bounds hold uniformly for all bounded finite linear combinations of the finitely many F_i.

Pair Gram expectations E F_i F_j→V_ij by the signed spectral measures and moving-band indicator; their limiting endpoint continuity follows from atomless diagonal limits and local variation bound. For any such linear combination F with ||F||₂ bounded below by a positive constant, the radial law P_F(dx)=F(x)^2 μ(dx)/||F||₂² has no asymptotic mass near z=0, and mass outside some |z|≤c_*<1 tends to zero, uniformly among bounded coefficients having a fixed positive norm lower bound. The first follows from diagonal atomlessness and the Cauchy bound F²≤CΣ f_i² plus negligible subtracted means; the second from band's lower weight l>0, upper weight h≤1, so z≤1-l/u<1, and z≥-1/(q-1)>-1 if q>2; if q=2 the upper weight h<1 also bounds that end away from -1. Outside the band the constant mean has negligible norm contribution. No assumption about nonzero v_γ is needed; degenerate combinations handled separately.

Define truncated Y_i(b) by replacing f_i with F_i in the projective sum of §2. A single event E_n of probability 1-o(1) has every nonzero projective image in the band, by union bound H P(W∉B)=O(t_n). On this event

 sup_{b∈F_q^m, j} |Z_{i_j}(b)-Y_{i_j}(b)| ≤ C_q √(D P(W∉B))=o(1),

using |c_a(b)| bounded, at most D projective labels, and |E f_i 1_B|≤√P(out). This deterministic uniform error on E_n is important for quenched empirical moments. In particular fixed-syndrome joint weak laws transfer automatically.

## 4. Weighted, heterogeneous radial moment lemma

Fix finitely many syndrome sequences and weights and fixed real test coefficients u_{sj}. For each projective message a write

 G_a(x)=Σ_{s,j} u_{sj} c_a(b_s) F_{i_j}(x).

The scalar combination of Y vectors is T_n=D^-1/2 Σ_{a∈P_m} G_a(K^T a). Each G_a is real, radial, centered, uniformly bounded in L² and its direct/Fourier sup obeys the simultaneous small bounds of §3 uniformly in a. Although G_a may vary with a, its coefficient vector ranges over a finite set independent of n: each mark takes two values (and zero-vs-nonzero β fixed per index), and u fixed. Thus all bounds below are uniform over this finite set of functions, with no hidden concentration in mark distribution. Let L_a²=E G_a², and assume along a subsequence the finite-type L² norms converge (always possible, and here Gram convergence already gives it). We show

 E T_n^k→ Gaussian k-th moment with variance σ² whenever (1/D) Σ_a L_a²→σ².

For σ²=0, pair independence gives Var(T_n)→0, while the moment proof also gives all moments. For general σ², consider any ordered k tuple of projective representatives, rank r over F_q. Number of such tuples for each linear relation pattern is O_{q,k}(D^r); finite patterns up to a choice of basis because q,k fixed. For fixed tuple, each factor at position j is G_{a_j}; equal labels give equal functions. Apply the mixed matroid lemma in binary full note §3 over F_q: choose I minimizing r(I)-|I|/2, J complement contraction, r_I,r_J. The restriction I has two disjoint bases and the dual contraction J has two disjoint bases by Edmonds matroid partition. Explicitly |I\H|≥2(r_I-r(H)) for every H⊂I implies dual restriction partitions into two independent sets, whose complements contain disjoint primal bases; |A|≤2 r_contr(A) for every A⊂J implies primal contraction partitions into two independent sets and its dual has disjoint bases.

Conditional on I images, the remaining contracted images are uniform on the corresponding affine row-space over G; Fourier expansion gives sum over dual row space with translation phases of modulus one. This remains true for any additive character over F_q: vanishing averages over a uniform vector are exactly the linear relation equations for Fourier characters because χ is nontrivial and field multiplication by any nonzero coefficient is bijective. Apply Cauchy to two disjoint dual coordinate bases with counting measure and Parseval, obtaining product of each selected factor's L² norm, remaining factors bounded by maximum Fourier sup. The I factor expectation bounded analogously by two primal basis charts with normalized measure and maximum direct sup on leftovers. Thus with A=max_a ||G_a||∞=o(√D), B'=max_{a,x}|Ghat_a(x)|=o(D^-1/2),

 |E pattern| ≤ C_{q,k} A^s (B')^t,
 s=|I|-2r_I≥0, t=2r_J-|J|≥0.

After scaling D^{r-k/2}, powers give (A/√D)^s (B'√D)^t, so all s+t>0 patterns contribute o(1). Exactly as in the binary proof, the only remaining patterns have k=2r, and partition into two disjoint primal bases. There is no requirement of identical factors for this estimate, since each basis is a bijection and Cauchy uses products of separate norms, bounded uniformly.

For balanced patterns, let x_1,...,x_r be first basis images uniform independent, and y=T x the second for invertible T over F_q. If any factor's L² norm→0 then Cauchy over the two bases bounds the pattern by the product of those norms, hence o(1) immediately. Otherwise on the finite-type subsequence all occurring norms are bounded below and their radial squared measures obey §3.

If T is not monomial (permutation times diagonal scalars), the Hellinger argument from binary full proof generalizes as follows. For the first basis factors G_{a_j}, take independent radial laws with densities G²/||G||₂², yielding product P. For second basis factors, push their independent product back by T, yielding Q. The absolute pattern expectation is precisely Hellinger affinity between P,Q times the product of all 2r L² norms. We show the affinity tends to zero uniformly for all finite possible factor types.

For independent not-necessarily-identical radial X_j, conditional on Hamming weights, each X_j has uniform support of prescribed size and independent uniform nonzero symbols at that support. Define φ(v)=(q-1)^-1 Σ_{s≠0}χ(sv), real 1 at zero and -1/(q-1) at nonzero, so z(X)=n^-1Σ_l φ(X_l). For a row with nonzero coefficients C_j, conditional mean of z(Σ C_j X_j) is ∏_{j:C_j≠0} z(X_j), by character factorization (multiplication by nonzero C_j just permutes the nonzero field elements). Its conditional variance O_r(1/n) holds uniformly: the joint occupancy indicators at any two distinct coordinates of a vector sampled with given weight differ in TV O(1/n) from independent draws of the same marginals, by the elementary two-draw without-replacement probabilities; conditional on indicators, nonzero symbols at distinct coordinates are independent uniform. Hence the pair of coordinates' full value distribution differs in TV O(1/n), and the product across r input vectors differs by O_r(1/n). Applying bounded φ to the two sums gives covariance O_r(1/n), and averaging n diagonal and n(n-1) off-diagonal terms gives the claimed bound. Consequently under P the y biases concentrate at products over each support row of T; under Q the x biases concentrate at products over each support row of S=T^-1.

Treat support matrices |S|_0, |T|_0, both 0/1, with ordinary integer matrix product B=|S|_0 |T|_0. Since ST=I in F_q, each diagonal entry of B is at least one; no other exact parity assertion needed. If B=I then every row of |S|_0 has exactly one nonzero (all rows of |T|_0 have positive integer sum), hence S monomial by invertibility, contradicting T nonmonomial. Thus some row i contains the diagonal baseline one plus at least one extra factor. Combine the two approximate product relations: for all x biases between η and c_* in absolute value, that row forces |z_i-∏ z_k^{B_ik}| arbitrarily small, but the product has magnitude ≤|z_i| c_*, so the difference is ≥η(1-c_*). Choose forward/backward tolerances sufficiently small (telescoping a product on [-1,1] gives at most the number of changed factors times the tolerance). Event of forward relations plus that bias band has P-probability approaching 1 up to r times the mass near zero (which can be made arbitrarily small, uniformly by §3), and Q-probability→0 since Q backward relations hold. Splitting Hellinger on this event and its complement proves affinity→0. This extends to heterogeneous radial laws exactly as needed, with bounded finite types. All balanced nonmonomial patterns are negligible.

A monomial T means precisely each position in second basis proportional to one in first. Since global message labels are projective representatives, this means the representatives are identical, hence factor functions identical. Thus the only surviving diagrams are true pair partitions of positions with r independent distinct projective representatives. Their contribution for k=2r, divided by D^r, is (2r-1)!! times

 D^-r Σ_{(a_1,...,a_r) independent projective} ∏_{j=1}^r L_{a_j}².

Dropping the independence constraint changes this by O(1/D) because tuples of rank<r are O(D^{r-1}) and norms bounded, so the expression tends to (σ²)^r. Odd k has no pairing. Therefore all moments of T_n tend to those of N(0,σ²) (including degenerate zero). Gaussian moment determinacy and tightness prove CLT. All fixed joint moments follow by polarization of moments of linear combinations; no growing-order assertion. This proof is uniform in the deterministic syndromes because only finite coefficient types and finite relation patterns occur.

## 5. Joint affine CLT and variance escape

By §2 exact mark orthogonality and §3 Gram convergence,

 (1/D) Σ_a L_a²
 = Σ_{s,j,t,l} u_{sj}u_{tl} E(F_{i_j}F_{i_l}) [(1/D)Σ_a c_a(b_s)c_a(b_t)]
 → Σ_{s,t same class} Σ_{j,l} u_{sj}u_{tl} V_jl.

Thus Cramér–Wold and §4 prove joint Gaussian for all truncated Y with block covariance in §1; the single good event transfers weak convergence to Z. Pairwise independent projective images give exact finite variance of actual combination by same formula with untruncated E f_i f_j=δ_ij for distinct shells (or 1 for identical), and finite mark covariance stated in §2. Along fixed equivalence and offset pattern the limiting total variance is the corresponding identity within each distinct shell/class. For duplicates combine coefficients first. To obtain exact escaped variance, for each fixed L the capped function min(x²,L²) has asymptotically same expectations for actual combination and truncated by probabilistic closeness. Truncated variables have bounded fourth moments and second moment tending to σ², so cap removal costs O(L^-2). Raw tail vs cap excess differs by L² P(|Z|>L), whose limsup is O(L^-2) using closeness and truncated fourth moments. Thus both iterated tails equal exact limiting original variance minus σ². For each scalar exact limiting original variance=1; all second-moment UI and degenerate-limit statements follow. This transfers the binary companion argument with no assertion of original higher moment convergence.

## 6. Quenched empirical law over all cosets, all moments

Let H=(D-1)/(q-1), choose representatives P_m for nonzero syndrome classes (can be the same set notation), and write Y(b), Z(b) for the full shell vectors. Distribution under iid K is invariant under invertible row transformations. Such transformations act transitively on nonzero syndrome classes and on ordered pairs of distinct classes (choose independent representatives, extend to a basis). Hence for any real polynomial p on the fixed-dimensional shell-vector space, all E p(Y(b)) coincide, and for any pair of distinct nonzero classes all E[p(Y(b))p(Y(c))] coincide. By §4–5, all moments of a one-class truncation converge to those of N(0,V), and all joint moments for two distinct classes converge to those of two independent copies. Therefore empirical average

 M_{p,n}=H^-1 Σ_{b∈P_m} p(Y(b))

has expectation tending to Gaussian integral I_p, and variance

 (1/H) Var(p(Y(b))) + (1-1/H) Cov(p(Y(b)),p(Y(c))) →0.

The first variance is bounded by convergence of polynomial moments, and the second goes to zero by independence of Gaussian limits with all fixed moments. This establishes L² convergence of every truncated empirical polynomial moment.

Now on the single good event E_n from §3, sup_b ||Z(b)-Y(b)||≤δ_n→0 deterministic. For degree d polynomial use mean value bound |p(x)-p(y)|≤C ||x-y||(1+||x||^{d-1}+||y||^{d-1}); on E_n bound x=Z by ||Y||+δ_n. Empirical truncated averages of sufficiently high even powers of ||Y|| are bounded in probability by the just-proved L² convergence. Thus empirical actual polynomial averages differ from truncated ones by o_P(1), regardless of how large actual values may be on the rare complement E_n^c. This proves convergence in probability of every fixed empirical polynomial moment to I_p.

For weak convergence of random probability measures, one elementary way is the subsequence principle: from any subsequence extract further subsequence along which all countably many monomial moment convergences and total second-moment bound hold almost surely (diagonal extraction using convergence in probability). For those sample realizations, empirical measures are tight by second moments, any weak limit has the Gaussian moments by higher even-moment bounds (uniform integrability of every lower order), and the Gaussian multivariate law is determined by those moments via Cramér–Wold and one-dimensional Gaussian moment determinacy. Thus all samplewise weak limits coincide and empirical laws converge almost surely along the further subsequence. This is weak convergence in probability of the original sequence. Same argument with high moments gives convergence against every continuous polynomial-growth function and W_p for every finite p≥1 (weak convergence plus convergence of p-th norm moments; for noninteger p derive by higher even moment control). This proves quenched empirical normality including all fixed moments, not merely annealed one-syndrome CLT.

Including b=0 with weight 1/D changes nothing: for truncated zero-syndrome vector, all fixed polynomial moments of arbitrary even order bounded by §4, so p(Y(0))/D→0 in probability; on E_n uniform difference gives same for actual Z(0). Weighting each nonzero syndrome individually is precisely uniform projective class averaging. This proves inclusion of the zero class under its own displayed normalization; using the common nonzero normalization for all b likewise changes only the negligible zero contribution.

As a direct check at second order, with common nonzero normalization Z'_i(b)=(X_i(b)-N_i/D)/√(N_i/D), exact dual Fourier orthogonality gives

 (1/D) Σ_{b∈F_q^m} Z'_i(b) Z'_j(b)
  = (1/D) Σ_{a∈F_q^m\{0}} f_i(K^T a) f_j(K^T a),

because the two character frequencies pair a and -a and the radial f_j is unchanged. Group by q-1 proportional messages. On E_n this equals its uncentered band-truncated counterpart. Pair independence of projective images implies variance of that counterpart is bounded by C_q D^-1 ||f_i 1_B||∞² ||f_j 1_B||₂²=o(1); its mean tends to V_ij. Thus empirical covariance also has an independent direct Parseval proof. Empirical first mean under common normalization is identically zero because every x has exactly one syndrome, consistent with the Gaussian limit.

## 7. Full rank conditioning and actual uniform random affine cosets

No step above needs full row rank. Failure probability ≤(D-1)q^-n=o(1) by the first-moment union bound over nonzero dependence a of rows. Consequently conditioning on full rank changes law of K and any derived random object by TV o(1), so fixed-syndrome weak laws and empirical convergence in probability transfer. Under that condition the kernel is uniform dimension n-m and each nonzero syndrome b has the uniform nonzero coset, by GL(n,q) invariance and the uniform isomorphism between quotient and syndrome space. For multiple b, their linear incidence is preserved; the theorem's asymptotic class independence is stronger than restricting to independent lists.

For exact mean/standard-deviation normalization in conditioned model, let Q=q^n, R=q^{n-m}. For nonzero input x, P(Kx=b) equals (R-1)/(Q-1) if b=0, R/(Q-1) otherwise, by counting the fiber of any surjective map. Its difference from 1/D is O(1/Q); the normalized mean change is O(√(N_i D)/Q)→0, since N_i≤Q and D/Q→0. For distinct proportional inputs x,y in the same shell, joint membership with same b equals the marginal if b=0, zero if b≠0 and y!=x, as above. For independent x,y the probability both have same b is (R-1)(R-q)/[(Q-1)(Q-q)] if b=0 and R(R-1)/[(Q-1)(Q-q)] if b≠0. This counts ordered independent pairs in actual fibers and uses uniform GL(n,q) invariance. The independent pair covariance magnitude is O(D^-2/R), uniformly both cases, by comparison with marginal squared; their aggregate divided by N_i/D is O(N_i/(D R))=O(N_i/Q)=o(1). The last equality holds since π_n(i)≤C_q/√n for fixed q. Proportional groups give leading β_b N_i/D exactly asymptotically; thus conditioned natural standard deviation also matches normalization. For different shells proportional inputs impossible, and for arbitrary syndrome pair the independent-pair joint count differs from product fiber sizes by O(R) (at most q-1 proportional y per x), yielding same negligible normalized covariance; proportional groups for same shell give the same limiting identity across distinct syndrome classes. Hence actual escaped variance statements also transfer: bounded cap expectations transfer by TV and negligible affine renormalization, and exact total finite-n variances/covariances converge to those already computed. Do not infer unbounded moment transfer merely from TV.

## 8. Priority and exclusions

Direct earlier binary source 1806.08392 and Samorodnitsky 2205.02051, both fixed proportional binary counts, source §6.2 checked. Blinovsky–Erez–Litsyn 2010 (full copy above) third covariance includes coset cases; Özen 2023 explicit finite q-ary fourth moments; classical MacWilliams character orthogonality and Krawtchouk spectral arcsine credited. The q-ary Sidelnikov generalization (Bull. Austral. Math. Soc. 101 (2020), 157–162; primary https://www.cambridge.org/core/services/aop-cambridge-core/content/view/1DD9056A6B640AE9975C1EB618CA2B96/S0004972719000637a.pdf/on_the_generalisation_of_sidelnikovs_theorem_to_qary_linear_codes.pdf ) concerns the distribution of the weight of a uniformly chosen word WITHIN a code, not random fluctuations of a fixed weight-class count across codes or cosets. Tavakoli arXiv2607.00205v2 (July2026) Guesswork Under Linear Constraints concerns guesswork rank/exponents and concentration of logarithmic weight counts, not centered shell fluctuations; no claim about its other assertions. Existing min-weight laws and uniform coset bounds are distinct. Direct current searches random affine/coset code shell count CLT, syndrome weight enumerator weak limit, q-ary weight distribution centered Gaussian yielded these adjacent sources, no exact joint fluctuation or quenched empirical theorem. Live WRS 13,537 paper search 'coset codes' seven unrelated quantum/linear extension titles, 'Blinovsky Erez Litsyn' and exact 10.1007/s10623-009-9356-1 zero; Diderot 326 works coset codes and Blinovsky zero, coset only unrelated strong geodetic hypercube. Live blakestone-x/math exact Blinovsky DOI/name, Özen DOI and Tavakoli ID all zero. Same-day direct binary exact IDs/registry gates in parent. Priority provisional.

No full stochastic process indexed by exponentially many syndromes asserted (empirical law only); no uniform maximum over all cosets, no rare-event LD, no simultaneous growing field q, no endpoint γ=0,1, no λ=h_q(γ), no original annealed all-moment convergence. Fixed collection and fixed polynomial/Wasserstein orders. Two independent internal reviews reconstructed the marked projective normalization, heterogeneous all-moment proof, independent Gaussian blocks, common truncation event, GL-invariant empirical law, Wasserstein transfer and full-rank covariance. No peer-review or practical decoding claim.
