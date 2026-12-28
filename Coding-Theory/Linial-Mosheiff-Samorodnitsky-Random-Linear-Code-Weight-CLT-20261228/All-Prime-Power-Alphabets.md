# Random linear code shell counts over every fixed finite field: full Gaussian law and three variance phases

December 28, 2026. Two independent internal mathematical/source reviews and director reconstruction passed. External review and novelty provisional. Companion to the probability lane's full binary theorem, not separate named resolution of the binary source. The projective grouping, asymmetric q-ary spectral measure, entropy-band endpoints, and total variance escape regime are specific to this extension. The same-program binary matroid partition and radial Hellinger mechanism is explicitly credited and generalized, with separate independent route also noted.

## 1. Statement

Fix a prime power q≥2, m=m_n with m/n→λ∈(0,1), and let K be an m×n matrix of independent uniform F_q entries. Write D=q^m and C=ker K. For a weight i=i_n with i/n→γ∈(0,1), define

H_q(t)=−t log_q t−(1−t)log_q(1−t)+t log_q(q−1),
N_i=binom(n,i)(q−1)^i,
X_i=|{x∈C:wt(x)=i}|.

Assume λ<H_q(γ) (exponentially diverging mean). Then exact mean E X_i=N_i/D and variance Var X_i=(q−1)(N_i/D)(1−1/D). Normalize

Z_i=(X_i−N_i/D)/sqrt[(q−1)(N_i/D)(1−1/D)].

Let p=(q−1)/q, and let [δ_−,δ_+] be the interval {t∈[0,1]:H_q(t)≥1−λ}. The function H_q strictly increases to maximum1 at p then strictly decreases, so δ_−∈(0,p), δ_+∈(p,1] (the endpoint 1 is included iff H_q(1)≥1−λ). For a given γ set

b_γ=γ(q−2)/(q−1), a_γ=√(γ(1−γ)/(q−1)),
w_0=((q−1)−(q−2)γ)/q, R=2√((q−1)γ(1−γ))/q,
w(t)=w_0−R cos t, 0≤t≤π.

Write w_−=w(0), w_+=w(π) and I_γ={t∈[0,π]:δ_−≤w(t)≤δ_+}, a possibly empty interval or singleton. Then

                    Z_i ⇒ N(0,v_γ),   v_γ=|I_γ|/π.

Here N(0,0) means point mass at zero. Every finite-n variable has variance one; its exact escaped variance is

lim_{L→∞} limsup_n E[Z_i² 1_{|Z_i|>L}]
=lim_{L→∞} liminf_n E[Z_i² 1_{|Z_i|>L}]=1−v_γ.

For finitely many i_{j,n}/n→γ_j satisfying the same entropy condition, assume each pair's difference is eventually fixed integer d_jk or diverges in absolute value. Then Z vector ⇒ centered Gaussian with covariance V, diagonal v_{γ_j}; off-diagonal 0 for diverging differences and

V_jk=(1/π)∫_{I_γ} cos(d_jk t)dt

for fixed d (then γ_j=γ_k=γ). The formula includes identical weights d=0. If offsets oscillate, it describes all further subsequential limits; if resulting covariance converges globally, so does Gaussian law. Distinct shells are exactly uncorrelated at finite n in iid model. At nonbinary q, neighboring even/odd shell covariances may both occur because cutoff interval need not symmetric under t↦π−t. For pairwise distinct shells, any fixed linear combination has total variance Σu_j² and exact escaped variance Σu_j²−u^T V u; without distinctness replace finite total variance by exact duplicate covariance, along fixed-offset subsequence.

### Exact three-phase diagram

w_±∈[0,1], since numerator (q−1)−(q−2)γ±2√((q−1)γ(1−γ))=(√((q−1)(1−γ))±√γ)^2; maximum plus numerator≤q by Cauchy. The arc w∈[w_−,w_+] has strictly positive length and w_−<p for γ∈(0,1). Hence:

* No loss, v=1, iff λ≥max{1−H_q(w_−),1−H_q(w_+)}. Indeed entire arc must lie in entropy interval, equivalently both endpoints satisfy bound by concavity. Equality gives v=1. This may be outside allowed λ range for some γ.
* Total loss, v=0, iff w_+<p and λ≤1−H_q(w_+). Equivalently, for q>2, γ>4(q−1)/q² and λ≤1−H_q(w_+). To derive equivalence w_+<p square the positive inequality 2√((q−1)γ(1−γ))<(q−2)γ. Since δ_+>p>w_−, the only possible disjointness up to endpoints is δ_−≥w_+. At equality arc intersection is a single point of zero arcsine mass. For q>2 and γ sufficiently close to1, this is a genuinely nonempty region within λ<H_q(γ): w_+→1/q<p and H_q(1/q)<1, while H_q(γ)→log_q(q−1)>0. Thus actual normalized fluctuation converges in probability to zero despite unit finite variance.
* Partial loss, 0<v<1, precisely the remaining region. Its variance above is explicit.

For q=2, w(t)=1/2−√γ(1−γ) cos t; entropy cutoff symmetric, and this recovers exact prior same-program binary arcsine formula, with no total-loss interior. In particular the q-ary total-loss phase is genuinely new behavior beyond binary. No claims for growing alphabet, endpoint sequences γ→0 or1, finite expected counts at entropy threshold, or affine syndromes (another worker owns them).

## 2. Exact projective character expansion

Choose any nontrivial additive character χ on F_q, for example primitive-p character of field trace, and use χ(x·u) on G=F_q^n. It gives all characters as x ranges G (nondegenerate trace pairing). Under uniform μ on G define

f_i(U)=N_i^−1/2 Σ_{wt(x)=i} χ(x·U).

Character sum is real (closed under negation), radial in Hamming weight (coordinatewise nonzero scaling/permutation preserve shell), and scalar invariant f_i(cU)=f_i(U) for every c≠0. Orthogonality gives E f_i=0, E f_i f_l=1_{i=l}, normalized Fourier coefficients N_i^−1/2 on shell i, zero elsewhere. Fourier convention hat f(x)=E_U f(U) conjugate χ(x·U); Parseval Σ|hat f|²=E|f|².

Projective lines in F_q^n of nonzero weight i number N_i/(q−1); each contributes q−1 words simultaneously to kernel. One representative per line belongs with probability 1/D, and distinct lines have linearly independent representatives, hence independent kernel indicators. Therefore exact mean, variance and cross covariance stated.

Parity-check character identity is 1_{Kx=0}=D^−1 Σ_{a∈F_q^m}χ(a·Kx). The centered sum after grouping scalar multiples is

Z_i=P^−1/2 Σ_{[a]∈PG(m−1,q)} f_i(Kᵗ a),       P=(D−1)/(q−1),

where choose any fixed representative a per projective line. Indeed X_i−N_i/D=(√N_i/D) Σ_{a≠0} f_i(Kᵗ a)=(q−1)√N_i/D Σ_[a] f_i(...), giving the displayed normalization. Representatives from any independent list of lines map to independent uniform G. Dependences for larger tuples exactly their F_q relation pattern. No full-rank conditioning needed.

## 3. q-ary Jacobi spectral limit

Let W=wt(U)∼Bin(n,p) and z(U)=1−q W/[n(q−1)]. The variable z is the average of all weight-one characters, since Σ_{c≠0}χ(cu)=q−1 if u=0, −1 otherwise. Multiplication by z on orthonormal shell basis f_0,...,f_n has Jacobi entries

J(i,i)= i(q−2)/[n(q−1)],
J(i,i+1)=√((i+1)(n−i)/(q−1))/n.

To verify, multiply shell character sum by sum of n(q−1) weight-one characters. For output weight i+1 there are i+1 inverse decompositions; for weight i−1 there are (n−i+1)(q−1); for weight i same-coordinate nonzero-to-different-nonzero contributes i(q−2). Divide by n(q−1) and shell normalizers, yielding off-diagonal formula and transpose. In particular J symmetric real, norm≤1 because multiplication by z range [−1/(q−1),1].

For i_n/n→γ, each fixed power diagonal entry J^k(i,i) is a sum of paths staying within k indices, with step factors tending to a_γ and holding factors b_γ. Thus asymptotic diagonal moments equal (1/π)∫_0^π(b_γ+2a_γ cos t)^k dt by Fourier expansion for constant bilateral Jacobi matrix. Polynomial approximation on compact support gives μ_i,n=E[f_i(U)² δ_z] converging to this arcsine law, which is atomless (γ interior gives a>0). Largest point mass tends to zero by tight compact support and Portmanteau for shrinking intervals. For finitely many shells choose ρ_n=max largest point masses→0.

Cross signed measures μ_il,n=E[f_i f_l δ_z] have TV≤1; moments J^k(i,l). Growing offset eventually all fixed power entries zero, giving weak zero signed measure. Fixed offset d gives weights cos(dt) under same pushforward of b+2a cos t, from corresponding Fourier coefficient. Indicator cutoffs with moving endpoints valid because variation on any interval B is ≤sqrt(μ_i(B)μ_l(B)), and diagonal limits atomless. Transforming z affine to W/n gives w(t) exactly as in statement (positive off-diagonal z yields minus sign in w, important for odd d).

Classical Krawtchouk arcsine limit is old (Ledoux); elementary recurrence handles general q and off-diagonal offset without pointwise asymptotics.

## 4. Shared asymmetric entropy-band truncation

Let ε_n=max(√ρ_n,1/n), so ε→0, ρ/ε→0, log ε=o(n). With π_n(k)=P(W=k), define band directly by atom exposure:

B_n={U: D π_n(wt(U))≥ε_n}.

This is nonempty for large n because mode mass order n^-1/2 and D exponential. It is a contiguous integer interval [l_n,u_n] by unimodality. We verify l_n/n→δ_−, u_n/n→δ_+ including endpoint equality. Uniform Stirling bound log_q π_n(k)=n(H_q(k/n)−1)+O(log(n+1)) holds for all 0≤k≤n (endpoints via binomial coefficient entropy bounds). Thus strict interior of {H_q>1−λ} eventually included and strict outside {H_q<1−λ} excluded, uniformly on compact subintervals separated from boundary. Interval unimodality then implies endpoint convergence; if δ_+=1, every fixed weight fraction near but below1 is eventually included, ensuring u_n/n→1 even when Dπ_n(n) oscillates across ε threshold. No need high endpoint in strict interior.

Discarded mass τ_n=P(U∉B_n)=O(ε_n/D). Indeed l_n/n→δ_−<p, so left-tail backward ratio π(k−1)/π(k)=k/[(n−k+1)(q−1)] ≤constant<1 throughout k<l_n. Last discarded atom π(l_n−1)<ε/D, giving geometric sum. If u_n<n, forward ratio π(k+1)/π(k)=(n−k)(q−1)/(k+1)≤constant<1 at k>u_n since δ_+>p; first discarded atom <ε/D and geometric sum. If u_n=n, right discarded mass zero. This argument still holds when u_n/n→1 or near boundary because forward ratio only decreases.

Define

F_i=f_i 1_{B_n}−E[f_i 1_{B_n}],    Y_i=P^−1/2 Σ_[a] F_i(Kᵗa).

F_i radial scalar invariant and centered. Union bound over P lines shows probability all dual representatives good ≥1−P τ_n→1; on this event Z_i−Y_i is deterministic center shift bounded √P √τ_n→0 using E f_i=0 and L² unit. Joint equivalence for finite collection.

On band |f_i|²≤ρ_n/min_k retained π_n(k)≤Dρ_n/ε_n=o(D); mean subtraction small, so physical sup o(√D). At zero Fourier coefficient exact zero. Else |Fhat_i−fhat_i|≤E|f_i|1_out≤√τ_n=o(D^−1/2), while N_i^−1/2=o(D^−1/2) by λ<H_q(γ_i). Thus Fourier sup o(D^−1/2). L²≤1.

Exact covariance Y_i,Y_l=E F_i F_l (distinct projective messages independent). Center correction negligible; spectral cross band integrals converge by §3, giving exactly V stated. In particular V positive semidefinite by covariance convergence, and ≤ initial duplicate-adjusted covariance as spectral truncation Gram. For any fixed linear combination F=Σ u_i F_i, L² norm→σ²=u^T V u and both sup bounds persist.

If σ²=0, corresponding Y→0 in L² immediately. Otherwise under radial probability law ν_n(dx)=F(x)²/||F||₂² μ(dx), bias z has no asymptotic mass near0 and is asymptotically bounded in absolute value by c_*<1. First follows bounding F²≤constant Σ f_i² on region |z|≤η plus negligible center, then atomless diagonal arcsine. Second follows δ_->0 and, if q=2, δ_+<1: band z upper<1, lower≥−1/(q−1)>−1 for q>2 (binary lower cutoff >−1). Outside band only tiny centering constant. Thus lim_{η↓0}limsup_n ν_n(|z|≤η)=0 and ν_n(|z|>c_*)→0 for some c_*<1. This property will eliminate balanced diagrams.

## 5. All fixed moment bounds over F_q (matroid reduction)

We reproduce the binary manuscript's exact field-independent argument to make extension self-contained. F real, centered, A=||F||∞=o(√D), B=sup|hat F|=o(D^−1/2), L=||F||₂=O(1). For fixed k expand k-th moment of Y=P^−1/2 Σ projective a F(Kᵗa). Consider tuple of fixed chosen representative columns rank r. Number of each relation pattern O_{k,q}(D^r): choose r independent basis positions, ≤D^r choices, remaining coefficients in F_q^r finitely many. Fixed q crucial. Contribution bounded by O_{k,q}(D^{r−k/2}|E_M∏F|) because P comparable to D. Need eliminate all except pairs.

Choose I minimizing r(I)−|I|/2 among subsets of columns, J complement, r_I=r(I), r_J=r−r_I. For H⊂I, minimality implies |I\H|≥2(r_I−r(H)), equivalently |A0|≤2r_dual(A0) for A0=I\H. By Edmonds matroid partition theorem (partition into two independent sets iff |A0|≤2rank(A0) for every subset), the dual restriction partitions into two independent sets, whose disjoint complements each contain a primal basis. Thus I has two disjoint primal bases. For quotient contraction J, any T⊂J satisfies |T|≤2r_contr(T), by minimality of I, so J partitions into two independent sets, disjoint complements each contain a dual basis. Thus dual contraction has two disjoint bases. Empty cases included. This classical matroid theorem is prior Edmonds 1965, Horn for vector case, Tutte–Nash-Williams packing.

Condition on all I images, equivalent to r_I independent uniform basis variables. J images then lie uniformly on affine translate of contraction row space tensor G, using basis of whole span extending I. Fourier expansion in characters χ, average over r_J free basis variables, leaves sum over contraction orthogonal relation space; phases from affine shift of modulus1. Nondegeneracy over F_q indeed gives exact relation equation: if coefficient Σ m_j z_j nonzero in G, uniform character expectation0 (field trace nondegenerate). On the dual space, each coordinate basis bijectively parametrizes its |J|−r_J free G coordinates (complement primal basis). Therefore Cauchy on two disjoint dual bases, Parseval under counting coefficient measure, remaining factors by B, gives uniform bound

|E[∏_{j∈J} F(image_j)|I images]|≤L^{2(|J|−r_J)} B^{2r_J−|J|}.

Likewise primal I expectation absolute product bounded by L^{2r_I} A^{|I|−2r_I} using two disjoint primal bases, normalized uniform measure. Thus with s=|I|−2r_I≥0, t=2r_J−|J|≥0, (t−s)/2=r−k/2,

D^{r−k/2}|E_M∏F|≤O(1)(A/√D)^s(B√D)^t.

This is o(1) unless s=t=0. In latter case k=2r and no subset has excessive density |H|>2rank(H), so Edmonds partition theorem splits all positions into two independent sets, each exactly rank r, i.e. two disjoint bases covering tuple. No assumption two sup conditions alone settle balanced diagrams.

## 6. Balanced nonmonomial transformation: q-ary radial Hellinger

In balanced case write first independent basis images x_1,...,x_r uniform G, second y=T x where T invertible over F_q. A monomial T (one nonzero in every row/column) means projectively identical pairs of messages. Since same fixed representative is taken for same line, actual coefficient on a duplicated line is 1, but scalar invariance of F would suffice. Suppose T not monomial.

Under ν_n density F²/L², let P_n=ν_n^⊗r be law of x and Q_n=T^−1_*P_n law of x such that y=T x iid ν_n. Them both absolutely continuous wrt common uniform G^r. Invertible T preserves uniform measure. The absolute balanced integrand equals

E_uniform ∏_{i=1}^r |F(x_i)F(y_i)| = L^{2r} H(P_n,Q_n),

Hellinger affinity H(P,Q)=∫sqrt(dP dQ). Prove H→0 via product-bias identities and incompatible ordinary support product. This generalizes probability author's binary argument, not new independent origin of the mechanism.

Elementary concentration lemma: independent radial G vectors X_i with arbitrary weight distributions, conditional on each exact weight w_i, have uniform support subsets and independent uniform nonzero field symbols per selected coordinate. Let z_i=1−q w_i/[n(q−1)]. A single coordinate has E χ(c X_i,l)=z_i for every c≠0. Let b(s)=1 if s=0 and −1/(q−1) if s≠0, equivalently (q−1)^−1 Σ_{c≠0}χ(cs). Then for any fixed nontrivial linear combination Y=Σ t_i X_i,

E[z(Y)|weights]=∏_{i:t_i≠0} z_i,

because each character factors by independence and nonzero coefficients preserve the one-coordinate law. Conditional variance O_r(1/n), uniformly over weights: for two distinct coordinates of one radial row, support indicators are draws without replacement from fixed occupancy count, so their two-coordinate joint TV distance from independent draws with same marginal is ≤C/(n−1), including all weights (direct probabilities w(w−1)/(n(n−1)), w(n−w)/(n(n−1)), etc.). Conditional symbols at selected coordinates are iid uniform nonzero, so TV bound also holds for actual field-symbol pair. Across independent rows, tensor-product coupling/TV bound ≤C r/(n−1). Thus covariance of two bounded score variables b(Y_l), b(Y_l') is O_r(1/n), and diagonal contributions also O(1/n) after averaging n. Chebyshev proves z(Y) differs from product of input biases by o_P(1), uniformly conditional and unconditional. This proof handles all prime powers no characteristic restriction.

Under P_n forward approximate identities z(y_i)=∏_{j:T_ij≠0} z(x_j)+o_P(1), jointly. Under Q_n backward identities z(x_i)=∏_{j:S_ij≠0} z(y_j)+o_Q(1), S=T^-1. Define ordinary 0/1 support matrices U=1_{S≠0}, V0=1_{T≠0}; their ordinary integer product W0=U V0. Since ST=I over field, each diagonal W0_ii≥1; each offdiagonal ≥0. If W0=I, each row of U has at most one nonzero entry because each row sum of V0≥1 and product row sum1. Invertibility ensures each row exactly1 and occupied columns distinct, so S monomial, T monomial, contradiction. Therefore some row of W0 has total sum≥2 (not necessarily ≥3 as in binary; no use of parity). All its factors include z(x_i) once and at least one extra factor.

Fix η>0, c_*<1 as §4. On event η≤|z(x_i)|≤c_* all i, forward+backward identities both within s would yield by telescoping products of numbers ≤1 in abs

|z(x_i)−∏_j z(x_j)^{W0_ij}|≤(1+r)s.

But for row with extra factor, product magnitude≤|z(x_i)| c_*, so difference≥η(1−c_*). Choose s<η(1−c_*)/[2(1+r)]. Thus both identities cannot hold on band. Let E_n be band event plus forward identities error≤s. Under P_n, liminf P(E_n)≥1−r limsup ν_n(|z|≤η) (upper fail o(1)); under Q_n, E_n forces backward error>s so Q(E_n)→0. Hellinger split on E_n gives H≤sqrt(P(E_n)Q(E_n))+sqrt(P(E_n^c)Q(E_n^c)), hence limsup H≤sqrt(r limsup ν_n(|z|≤η)). Let η↓0 using atomlessness. All nonmonomial balanced patterns contribute o(1).

An independent alternative I derived prior to reading author's binary Hellinger proof also works: approximate cutoff F_i in L² by fixed polynomial(z)f_i via spectral convergence and thus finitely many nearby untruncated modes by Jacobi, telescope using two independent bases. Such pure-shell expectation Fourier-overlap = |A∩B|/sqrt(|A||B|), where product uniform shell sets relate by invertible nonmonomial transform. A nontrivial ≥2-summand output has maximum exact weight atom o(1): given XOR/sum of earlier uniform shell vectors typical interior support (pairwise covariance O(1/n) above), overlap H with last support hypergeometric, and cancellations conditional H binomial(H,1/(q−1)); q>2 conditional binomial gives O(n^-1/2), q=2 exact hypergeometric. Thus Hellinger vanishes. This optional corroboration is not needed for proof.

## 7. Gaussian moments, escape, fixed-dimension model

Only monomial balanced patterns survive, corresponding exactly to pair partitions of positions into r distinct independent projective labels. Count for k=2r: (2r−1)!! pair partitions, each with ordered independent projective labels count

∏_{j=0}^{r−1} (D−q^j)/(q−1) = P^r(1+o(1)).

At each choice, exclude lines in span of preceding j independent labels (number (q^j−1)/(q−1)); thus count exact. Assignment order fixed per partition. No overcount because independent lines distinct and each appears twice. Images of basis independent uniform, each pair contribution E F²=L²; scalar invariance covers coefficients if different reps. Hence normalized moments of Y converge odd→0, even k=2r→(2r−1)!! σ^{2r}. If σ²=0 immediate L², or same bounded diagram proof unnecessary. Gaussian moment determinacy + tightness gives scalar law, Cramér–Wold all linear combinations yields V Gaussian, Slutsky probability equivalence applies to actual Z.

For variance escape also need fourth moment bound for zero-variance linear combinations; direct moment classification still valid: imbalanced patterns vanish as above regardless L lower bound, for balanced patterns Cauchy ≤L^k→0 even without Hellinger. Thus all cases bounded fourth and E Y²→σ². For fixed threshold T, capped φ_T(x)=min(x²,T²) is bounded uniformly continuous so Eφ_T(Z)−Eφ_T(Y)→0. Also E Y²−Eφ_T(Y)≤O(T^-2) via fourth moment. Raw tail correction costs T²P(|Z|>T), whose limsup ≤T² limsup P(|Y|≥T/2)=O(T^-2) as difference→0 in probability. Together with exact total variance of Z (1 scalar, sum squares distinct vector) this gives both double limits as stated, UI of squares iff loss zero. For all finite n each variable finite, no issue extending asymptotic UI to whole sequence.

Uniform fixed-dimension model: P(K not full row rank)≤P_uniform dual nonzero zero ≤(D−1)q^-n→0 by union bound. Conditional on full row rank, kernel uniform (n−m)-dim subspace by GL(n,q) invariance. Let Q=q^n, Bdim=q^(n−m). Membership probability for any nonzero line p0=(Bdim−1)/(Q−1), joint independent-line probability p0 (Bdim−q)/(Q−q) by counting ordered independent vector pairs. Thus covariance between distinct line indicators =−(q−1)p0(1−p0)/(Q−q). Words count has mean N_i p0, variance

(q−1)N_i p0(1−p0)[1−(N_i−(q−1))/(Q−q)],

cross covariance distinct shells =−(q−1)N_i N_l p0(1−p0)/(Q−q). Here N_i/Q=o(1) for every fixed interior γ (indeed maximal binomial atom O(n^-1/2)), p0~1/D, so normalization asymptotic same, center difference divided iid sd O_q(sqrt(N_i D)/Q)→0, vector covariance tends identity for distinct weights. Weak law transfers by TV conditioning and deterministic center/scale. Capped moment and tail probability transfers use bounded variables at fixed T plus normalization convergence/tightness, combined with exact variance limit. Thus escaped variance formula transfers without incorrectly transferring unbounded moments by TV.

## 8. Source and priority

Linial–Mosheiff 2018 arXiv:1806.08392 https://arxiv.org/html/1806.08392 §6.2 lines987–994 asks binary normalized weight-count distribution and inter-shell correlations; actual theorem over even i, γ<1/2, λ<h(γ). Samorodnitsky 2022 arXiv:2205.02051 https://arxiv.org/abs/2205.02051 and published DOI10.1002/rsa.21214 gives binary linear-order moment/Krawtchouk norm connection. Same-program [binary full CLT](README.md), independently internally audited, proves binary weak law and matroid/radial Hellinger method. We generalize it, not duplicate binary count. Ledoux 2005 EJP DOI10.1214/EJP.v10-282 classical discrete squared orthogonal-mode arcsine prior; standard MacWilliams Fourier and Edmonds/Horn matroid partition prior.

Mandatory q-ary moments prior: Blinovsky–Erez–Litsyn, Weight distribution moments of random linear/coset codes, DCC57 (2010) 127–138, DOI10.1007/s10623-009-9356-1, gives first three weight-distribution joint moments via dependence classes; Ibrahim Özen, Fourth moments of the code-weights, DOI10.1080/00927872.2022.2143514, gives fourth joint moments via mutual positions of four lines (author institution direct https://avesis.marmara.edu.tr/yayin/3dc7c637-f432-462a-a66d-32db1796c61f/fourth-moments-of-the-code-weights). No novelty for finite low-order moment derivation or projective grouping. Independent reviewer directly accessed Özen's full institutional PDF, [fourth joint moments](https://openaccess.marmara.edu.tr/server/api/core/bitstreams/29356379-6305-4a93-97b7-2b1d874edab9/content#page=2), confirming projective-line dependence and mandatory prior. Earlier moment prior explicitly credited. Distinguish Shi–Rioul–Solé, Asymptotic Normality of Q-Ary Linear Codes, IEEE Communications Letters 23(11) 2019, direct author PDF https://perso.telecom-paristech.fr/rioul/publis/201908shirioulsole.pdf Theorem1: normal approximation to Hamming weight of a single uniformly sampled word in a fixed long code with large dual distance, inspired by Sidelnikov/Delsarte. This is not outer randomness over codes at fixed shell and no overlap of CLT target. Other random-code minimum-distance laws concern extremes, not exponentially populated normalized shell counts. Fresh conventional q-ary random code weight-count CLT/variance/arcsine queries returned these and binary moment papers, no exact same shell fluctuation theorem. Prior binary direct WRS/Diderot exact IDs screened; indexed q-ary WRS no exact. Priority provisional; no exhaustive or external claim. Mathematical model only; no applied, external submission or peer-review claims.