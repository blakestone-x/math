# Full weak central limit law for the random binary linear code weight distribution

December 28, 2026. **Full internally audited answer to the fixed-proportional normalized weak-distribution question and finite-shell correlation question of Linial–Mosheiff §6.2.** Two independent mathematical/source reviews and director reconstruction passed. External review and novelty provisional. It upgrades the separately audited [variance and fourth-moment companion](Variance-Escape-Spectral-Covariance.md) with an all-fixed-moment proof for the probability-equivalent truncation. All original moments need not converge; indeed escaped variance is often positive and higher moments can diverge. [Five-page manuscript](Code-Weight-CLT.pdf) and [LaTeX source](Code-Weight-CLT.tex).

## 1. Exact result and source

Let K_n be an m_n by n matrix of independent uniform bits, with m_n/n→λ∈(0,1), D_n=2^{m_n}, and C=ker K. For any sequence of positive integer weights i_n with i_n/n→γ∈(0,1), λ<h(γ), where h is binary entropy in base two, define X_i=|{x∈C: |x|=i}|, N_i=binom(n,i), and

 Z_i=(X_i-N_i/D)/sqrt[(N_i/D)(1-1/D)].

Mean and variance are exact for iid K. Let δ∈(0,1/2) solve h(δ)=1-λ. Put a=√(γ(1-γ)), c=1-2δ, θ=arccos(min(1,c/(2a)))∈[0,π/2), and v=1-2θ/π. Then

 **Z_i converges in distribution to N(0,v)**,

where

 v=(2/π) arcsin(min{1,(1-2δ)/(2√(γ(1-γ)))}).

In particular v=1 iff λ≥1-h(1/2-√(γ(1-γ))), and otherwise v∈(0,1). Thus even though each Z_i has variance exactly one, its weak limit need not have variance one. The exact escaped-second-moment fraction is 1-v by the companion, and a sharp loss/no-loss transition occurs. The theorem includes both sides of weight half and both parities, including γ=1/2, for which the loss phase is all λ<1.

For a fixed finite collection i_{j,n}/n→γ_j with λ<h(γ_j), suppose each pair is eventually at fixed integer difference d_jk, or has difference tending to infinity in absolute value. (For arbitrary moving offsets the following describes every appropriate subsequential limit; if the resulting covariance converges globally, the joint CLT also holds globally.) Then vector Z converges weakly to centered Gaussian with covariance V given by:

- V_jj=v_j;
- V_jk=0 for diverging absolute offset;
- for fixed difference d (necessarily same γ), V_jk=π^-1 ∫_{θ}^{π-θ} cos(dt) dt. This is v if d=0, zero for odd d, and -2 sin(dθ)/(πd) for nonzero even d.

For distinct shells finite-n covariance in the iid model is exactly zero, but nearby same-parity shells have nonzero limiting covariance in the loss phase (e.g. d=2 always strictly negative when θ>0). Thus the CLT includes a genuine limiting correlation that would be missed by covariance calculations before truncation. The variance/covariance of every weak limit and exact escaped variance were proved in the companion independently of the CLT. The same weak CLT holds for a uniform subspace of deterministic dimension n-m with its own exact means and variance normalizations: full row rank of K has probability tending to one, GL(n,2) invariance gives the conditional uniform law, and the normalization change is negligible as detailed in the companion. No parity condition required.

Primary source Nati Linial and Jonathan Mosheiff, On the weight distribution of random binary linear codes, arXiv:1806.08392 (2018), Random Structures & Algorithms 56(1) (2020), 5–36; actual unversioned https://arxiv.org/html/1806.08392 §6.2 lines 987–994. Their model is iid uniform parity checks, weight γn even, 0<γ<1/2 and 0<λ<h(γ). They identify the normalized moment phase and leave the distribution open, explicitly noting that divergence of sufficiently high normalized moments prevents usual moment convergence. They also ask about correlations of nearby weight counts. The theorem answers the weak-distribution question in their entire fixed proportional parameter range (indeed slightly more). The source does not require a pure unit-variance Gaussian prediction; our result explains why using raw moments is misleading. No assertion about all moving large-deviation endpoints, full random-measure CLT in infinite-dimensional topology, higher moments of original variables or other code ensembles.

Alex Samorodnitsky, Weight distribution of random linear codes and Krawchouk polynomials, https://arxiv.org/abs/2205.02051 (2022; RSA DOI10.1002/rsa.21214), extends the Linial–Mosheiff moment estimates to linear order and explicitly connects their higher moments to Krawtchouk polynomial norms. This connection is prior. Earlier exact finite moments of random linear/coset codes (Blinovsky–Erez–Litsyn, [DOI10.1007/s10623-009-9356-1](https://doi.org/10.1007/s10623-009-9356-1), 2010) and İbrahim Özen's *Fourth moments of the code-weights*, [DOI10.1080/00927872.2022.2143514](https://doi.org/10.1080/00927872.2022.2143514), 2023, are also prior; they do not give the stated central weak law. Classical squared-mode Krawtchouk arcsine limit prior is Ledoux, EJP 10 (2005), DOI10.1214/EJP.v10-282. The new mechanism proposed here is the simultaneous direct and Fourier cutoff plus mixed matroid bounds and radial product Hellinger decorrelation; this permits a genuine all-fixed-moment CLT after throwing away negligible-probability rare dual words. The variance shrinkage and covariance formula use the classical mode arcsine measure.

## 2. Preliminaries: exact representation and truncation

We recall and use the proved preliminaries of the companion, including the following exact identities and constructive bounds. Under uniform U∈G=F_2^n (normalized measure), set

 f_i(U)=N_i^-1/2 Σ_{|x|=i} (-1)^{x·U}.

Then f_i is radial (depends only on weight), E f_i=0, E f_i f_l=δ_il, and normalized Fourier coefficients are fhat_i(x)=N_i^-1/2 1_{|x|=i}. Exact parity-character orthogonality gives

 Z_i=(D-1)^-1/2 Σ_{a∈F_2^m\{0}} f_i(K^T a).

For any independent list a_1,...,a_r, the images K^T a_j are mutually independent uniform G. All dependencies are exactly their binary linear relations, even if the realized images happen to be equal.

Multiplication by z(U)=1-2|U|/n is the tridiagonal Jacobi operator in the f_i basis with positive off-diagonal sqrt[(i+1)(n-i)]/n, diagonal zero. Finite walk moments give the spectral measures E[f_i² 1_{z∈·}] weakly converging to arcsine of 2a cos Θ for Θ uniform [0,π]. Off-diagonal measures E[f_i f_l 1_{z∈·}] converge to cosine(dΘ)-weighted push-forward when i-l=d fixed, to zero when |i-l|→∞. To see both, powers of the tridiagonal operator count finite nearest-neighbor walks with edge factors tending to a, and polynomial approximation on [-1,1] applies; signed measures have total variation≤1 and their local variation is bounded by geometric mean of diagonal masses. Thus fixed moving cutoff endpoints are justified by atomless diagonal limits, including the turning points. Every diagonal measure has largest point mass tending to zero. Let ρ_n be the maximum of these largest atoms over the finitely many i_j, so ρ_n→0.

Choose ε_n=max(√ρ_n,1/n). For W~Bin(n,1/2), let k_n be least integer with D P(W≤k_n)≥ε_n. Then k_n/n→δ by Stirling, and binomial mass ratios near k_n are uniformly bounded away from 0 and 1, so D P(W≤k_n)=O(ε_n), D π_n(k_n)≥c' ε_n. Here π_n(w)=2^-n binom(n,w), and c'>0 is a constant unrelated to the earlier c. Put B_n={k_n≤|U|≤n-k_n}, and

 F_i=f_i 1_{B_n}-E[f_i 1_{B_n}],    Y_i=(D-1)^-1/2 Σ_{a≠0} F_i(K^T a).

By union bound with no independence assumption, probability a dual nonzero message falls outside B_n is at most (D-1)P(U∉B_n)=O(ε_n)→0. Since E f_i=0, the centering correction is of absolute size at most √P(U∉B_n), so Z_i-Y_i→0 in probability jointly.

For fixed linear combination F=Σ_j u_j F_i, its norm ||F||₂ is bounded; it is real, centered, radial and has simultaneous sup bounds

 A_n:=||F||∞=o(√D),  B_n':=sup_x |Fhat(x)|=o(D^-1/2).

Indeed on the band f_i²≤ρ_n/π_n(k_n)≤C D ρ_n/ε_n=o(D), and the subtracted mean is negligible. For nonzero Fourier coefficient the difference from fhat_i is bounded by E|f_i|1_out≤√P(out)=o(D^-1/2), whereas fhat_i sup=N_i^-1/2=o(D^-1/2) by λ<h(γ_i). At zero the centered coefficient vanishes. We reserve B_n for the band and B_n' for Fourier sup.

The truncated covariance E F_i F_l→V_il by the off-diagonal spectral convergence. Thus ||F||₂²→σ²=u^T V u. If σ²=0, the corresponding Y combination converges to 0 in L² by pairwise independence, and no further argument is needed. Assume σ²>0. Under the radial probability measure

 P_n(dx)= F(x)²/||F||₂² μ_n(dx)

with μ_n uniform on G, z(x) has laws with no asymptotic mass near 0 or near ±1, in the precise sense

 lim_{η↓0} limsup_n P_n(|z|≤η)=0, and there is c_*<1 with P_n(|z|>c_*)→0.

For the first, bound F² by a fixed constant times Σ f_i² on that central set plus squares of the negligible centers. The diagonal spectral limits are atomless at 0. For the second, B_n implies |z|≤1-2k_n/n→c=1-2δ<1; outside the band F is only the tiny sum of subtracted means, so its contribution is o(1) divided by the positive limiting L² norm. These two properties, not a pointwise Krawtchouk asymptotic, will kill all balanced nonpair diagrams.

## 3. Mixed rank-pattern estimate: all imbalanced diagrams disappear

We give the all-fixed-order moment proof abstractly. Let F be real centered on G=F_2^n with A=||F||∞, B=sup|Fhat|, L=||F||₂=O(1). Assume A=o(√D), B=o(D^-1/2) and the radial condition of §2 when L stays bounded below. Fourier coefficients use normalized measure; Parseval is Σ_z |Fhat(z)|²=L² without normalizing the coefficient sum. This convention is crucial.

Consider an ordered k-tuple of nonzero messages a_1,...,a_k∈F_2^m of rank r, k fixed. Represent them as columns of a rank-r binary matrix M after choosing a basis for their span. The distribution of the k images is uniform on the tensor power of the binary row space U of M, equivalently the k linear forms of r independent uniform G variables. Denote E=E_M ∏_{j=1}^k F(image_j). There are finitely many relation-space patterns for fixed k; number of rank-r message tuples for any pattern is O_k(D^r), since choose r basis positions and at most D^r labels, and other columns are binary linear combinations. After normalization (D-1)^(-k/2), their contribution in absolute value is bounded by O_k(D^{r-k/2}|E|). We show that it tends to zero except genuine pairings.

Choose I⊂[k] minimizing r(I)-|I|/2, r(I) the column rank. Let J=complement, r_I=r(I), r_J=r-r_I (contraction rank).

The restriction to I has two disjoint bases. Indeed for all H⊂I, minimality gives |I\H|≥2(r_I-r(H)). Equivalently for A=I\H, |A|≤2 r^*(A), where r^*(A)=|A|+r(I\A)-r_I is the rank function of the dual restriction. By the classical matroid partition theorem, the dual ground set can be partitioned into two independent sets; each complement contains a primal basis, these complements disjoint. Empty ranks use empty bases. This derives the two-base packing statement rather than assuming all patterns have it.

The contraction to J has rank function r_contr(T)=r(I∪T)-r_I, for T⊂J. Minimality yields |T|≤2 r_contr(T), hence by the same theorem its ground set partitions into two independent sets. Their disjoint complements contain two bases of the dual contraction, of rank |J|-r_J. The only external matroid result is Edmonds, Minimum partition of a matroid into independent subsets, J. Res. NBS 69B (1965), 67–72, Theorem 1: partition into k independent sets iff |A|≤k r(A) for all A. Primary publication direct PDF https://upload.wikimedia.org/wikipedia/commons/2/2d/Minimum_partition_of_a_matroid_into_independent_subsets_%28IA_jresv69Bn1-2p67%29.pdf ; the general result also credited to Horn's earlier partition theorem for vectors, and two-base packing to Tutte–Nash-Williams. No new matroid union principle.

Condition now on all I images. They depend on r_I independent uniform G vectors. Conditional on these, J images are uniform on an affine coset of the tensor power of the binary row space of the contracted matrix (choose a vector-space basis extending a basis of the span of I; leftover r_J independent uniforms). That contracted matrix has the projected J columns, some possibly loops; rank r_J. For ANY affine translate, Fourier expansion of ∏_{j∈J} F(y_j) followed by averaging the r_J uniform variables gives

 |E[∏_{j∈J} F(y_j) | I images]| <= Σ_{z∈U_J^⊥ tensor G} ∏_{j∈J} |Fhat(z_j)|.

Here U_J is binary row space of the contracted matrix and U_J^⊥ is its orthogonal relation space. To check the matroid identification, a coordinate set of size |J|-r_J projects U_J^⊥ isomorphically onto all those coordinates iff its complement is an independent spanning coordinate set of U_J. Thus coordinate-projection matroid of U_J^⊥ is the dual contraction matroid. Tensor with G preserves each projection bijection onto G^{|J|-r_J}. Translation contributes only unit-modulus phases. This bound is uniform in actual I images including all feasible values, no mixing law needed.

Choose the two disjoint coordinate bases of that dual contraction. Apply Cauchy–Schwarz to the summation over their joint free variables; product of squared Fourier coefficients over each basis sums to L^{2(|J|-r_J)} exactly since that basis coordinate map is bijective and counting measure is used. Bound remaining factors by B. The J estimate is

 ≤ L^{2(|J|-r_J)} B^{2r_J-|J|}.

Likewise the direct marginal law of the I images is uniform on its binary row space tensor G, and each primal basis is a bijective chart with independent uniform G variables. Use two disjoint primal bases and Cauchy–Schwarz with normalized measure, bound leftovers by A, to obtain

 E ∏_{i∈I} |F(image_i)| ≤ L^{2r_I} A^{|I|-2r_I}.

Therefore for every pattern

 |E| ≤ L^{2r_I+2(|J|-r_J)} A^{s} B^{t},

 s=|I|-2r_I≥0, t=2r_J-|J|≥0.

The exponents satisfy (t-s)/2=r-k/2. Hence

 D^{r-k/2}|E| ≤ O_k(1) (A/√D)^s (B√D)^t.

If s+t>0 this vanishes. Rank zero impossible for all nonzero messages but empty restrictions/contractions covered by the same bounds. No estimate relies on centering of removed factors; thus all imbalanced patterns, not only those without coloops, are covered.

If s=t=0, necessarily r=k/2 and min_H(r(H)-|H|/2)=0. Conversely in this balanced case, all H satisfy |H|≤2r(H), so by matroid partition [k] splits into two independent sets, each of size exactly r because k=2r. They are disjoint bases and cover all positions. It remains to analyze only these balanced patterns. Note that merely using the two sup bounds cannot kill these patterns (quadratic phase counterexamples); the radial argument in §4 is essential.

## 4. Balanced nonpairs vanish by radial Hellinger decorrelation

For a balanced pattern with k=2r, order the first basis as x=(x_1,...,x_r), independent uniform G variables. The second basis consists of the r components of y=T x, T invertible over F_2. A permutation T corresponds exactly to the genuine pair partition: every message appears twice, with r distinct independent labels. We prove for every other T that

 E_{x∼μ_n^r} ∏_{j=1}^r |F(x_j) F((Tx)_j)| = o(1).

For this section ||F||₂²→σ²>0. Let P=P_n^⊗r on x-space, with density ∏ F(x_j)²/L^{2r} w.r.t. μ_n^r. Let Q=T^{-1}_*P, density ∏ F((Tx)_j)²/L^{2r} because T preserves uniform measure. Then the left side equals L^{2r} times Hellinger affinity H(P,Q)=∫√(dP dQ). We will show H→0 via asymptotically disjoint high-probability events. This uses only the radial structure and no unproved oscillatory estimate.

For any independent radial G-valued random variables X_1,...,X_r, conditional on their Hamming weights the sign vectors σ_{j,l}=(-1)^{(X_j)_l}, 1≤l≤n, are independent uniform permutations of fixed lists of signs. Write z_j=n^-1 Σ_l σ_{j,l}∈[-1,1]. For any fixed subset S⊂[r], the bias of XOR of these vectors is b_S=n^-1 Σ_l ∏_{j∈S} σ_{j,l}. Its conditional mean is ∏_{j∈S} z_j. Its conditional variance is O_r(1/n) uniformly in the weights: each summand squared≤1, and at distinct l,l' the product expectation is ∏_{j∈S} (n z_j²-1)/(n-1). Each factor differs from z_j² by at most 1/(n-1), all factors have absolute value≤1, so the off-diagonal covariance is bounded by r/(n-1). Thus Chebyshev and finitely many rows imply

 max_j |z(y_j)-∏_{k:T_{jk}=1} z(x_k)| →0 in P-probability.

Under Q, y is distributed as independent radial P variables, x=S y with S=T^{-1} in F_2. The same argument gives

 max_i |z(x_i)-∏_{j:S_{ij}=1} z(y_j)| →0 in Q-probability.

These are exact concentration statements uniform in the varying radial law.

Now regard the 0/1 entries of S,T as ordinary nonnegative integers and put A_int=S T with ordinary integer multiplication (not modulo 2). It reduces modulo 2 to I_r, so diagonal entries odd ≥1 and off-diagonal entries even ≥0. If T is not a permutation, A_int≠I_r. Proof: if A_int=I, each row sum of S must be at most one since every row of T has positive integer row sum (invertible). Invertibility of S gives each row sum at least one, so S is a permutation and thus T permutation. Therefore there is a row i of A_int with total sum≥3 (diagonal baseline one, extra even total at least two).

Fix c_*∈(c,1) as in §2, and small η>0. Consider x with η≤|z(x_i)|≤c_* for all i, satisfying both forward and backward product identities to errors each ≤s (where s chosen sufficiently small for these fixed bounds). Compose them using telescoping products of numbers of absolute value≤1. Then

 |z(x_i)-∏_{k=1}^r z(x_k)^{A_int(i,k)}| ≤ (1+r)s

for each i. For the row with extra factors, the right product has absolute value at most |z(x_i)| c_*², regardless of signs, since it contains the baseline factor z_i and other factors of total degree at least two. Hence its difference from z_i has magnitude at least η(1-c_*²). Choose s<η(1-c_*²)/(2(1+r)); both approximate relations cannot hold simultaneously on this bias band.

Let E_n be the event that all x biases lie on that band and forward relations hold within s. Under P, liminf P(E_n)≥1-r limsup P_n(|z|<η), since the upper band failure and forward-relation failure vanish. Under Q, E_n implies backward error>s, so Q(E_n)→0. The Hellinger bound by splitting on E_n,

 H(P,Q)≤√(P(E_n)Q(E_n))+√(P(E_n^c)Q(E_n^c)),

gives limsup H≤√(r limsup P_n(|z|<η)). Let η↓0 and use §2. Thus H→0, proving all balanced nonpair contributions are negligible after multiplication by D^{r-k/2}=1. If r=1 there is no nonpermutation T, so the argument is consistent. This proof also explains why the untruncated quadratic Fourier phase counterexample to a general two-sup theorem is irrelevant: radial squared density with macroscopic bias nonzero is indispensable.

## 5. All moments of the truncation and the full CLT

Set Y=(D-1)^-1/2 Σ_{a≠0} F(K^T a). For every fixed k expand its k-th moment into ordered message tuples. By §3 and §4 all nonpair patterns contribute o(1), since only finitely many relation patterns occur for fixed k and our bounds are independent of actual messages. For odd k there are no pairings. For k=2r, genuine pair diagrams correspond to partitions of the k positions into r unordered pairs, number (2r-1)!!. For each such partition order its blocks canonically and choose r independent nonzero vectors in F_2^m, number ∏_{j=0}^{r-1}(D-2^j)=D^r(1+o(1)). Each image list is independent uniform and gives expectation L^{2r}. There is no overcounting because these r independent vectors are distinct and the pair classes are exactly equalities of messages.

Consequently E Y^{2r}→(2r-1)!! σ^{2r}, E Y^{2r+1}→0, and E Y²→σ². This includes all fixed positive integer orders, no growing-order assertion. By the ordinary method of moments (Gaussian moment determinacy, tightness from bounded second moment), Y converges weakly to N(0,σ²). If σ²=0, pairwise independence gives L² convergence directly. For every fixed linear combination of the finite vector truncations we thus obtain the Gaussian limit with corresponding variance u^T V u. Cramér–Wold proves Y vector ⇒ N(0,V), including singular covariance. Since Z-Y→0 in probability jointly, Slutsky proves the full theorem for actual normalized counts. The actual high moments may diverge or escape; the all-moment argument applies only to Y. The separate companion computes exactly which second moments of Z escape, and already has the uniform fixed-dimension transfer. No assertion of original all-order moment convergence is made.

## 6. Novelty and checks

Current primary source §6.2 and later Samorodnitsky 2205.02051 direct article checked before the companion. Renewed search on 28 December 2026 for random linear code central limit theorem Krawtchouk weight distribution Gaussian, normalized weight distribution weak limit arcsine, Linial–Mosheiff weak limit and nearby-shell correlations found the named moment papers and other coding-theoretic thresholds, no exact full law. Direct live WRS searches (latest 13,646 works) returned exact both IDs zero, Krawtchouk three unrelated, random linear code four unrelated. Direct live Diderot 326 works both exact IDs and both phrases zero. Indexed AI Proof Watch no same-source hit. Live blakestone-x/math queries both IDs and author phrase zero. Related modern Hao–Huang–Livshyts–Tikhomirov minimum distance results and recent Gokhan Mergen minimum-distance point process/expurgation address rare low-weight words, not normalized count of exponentially many words at fixed shell. Classic arcsine spectral limit Ledoux and classical matroid partition Edmonds/Horn are explicitly credited. Independent priority review also checked Mosheiff’s current publication list and recent discrepancy/threshold work, no matching full weak-law theorem located. Search may miss recent independent proofs; no absolute priority assertion.

Important independent audit checkpoints: (i) exact MacWilliams sum for iid parity-check, normalization and full-rank transfer; (ii) shared cutoff selection from binomial mass ratio and atomless spectral measure, both sup norms including zero Fourier coefficient; (iii) matroid minimizer restriction and contraction dual base packing via dual rank; (iv) affine fiber Fourier with correct counting vs normalized conventions, dual coordinate-basis bijections; (v) Hellinger radial XOR concentration conditional weights, integer S T product not binary product, and no mass near zero/cutoff excludes ±1; (vi) all fixed-order relation counts, no extrapolation to growing moment order; (vii) degenerate linear combinations. Two independent internal reviews reconstructed each of these checkpoints, including the exact affine Fourier sum, dual base count, radial Hellinger typical-set argument and fixed-rank transfer. One reviewer independently derived an alternative balanced diagram route. No experimental or cryptographic claims.


## All prime-power alphabets

[General finite-field companion](All-Prime-Power-Alphabets.md) proves the full joint Gaussian weak law for every fixed prime-power q in the interior proportional-weight and rate regime, with exact projective normalization and asymmetric entropy-band covariance. In nonbinary codes a new total-loss phase appears: the normalized variable with unit finite variance can converge in probability to zero even when its mean shell count grows exponentially. Earlier q-ary finite moment results and fixed-code single-word normal approximations explicitly credited. No growing alphabet, endpoint rate or affine syndrome claim in this companion.


## Affine cosets and single-code empirical law

[Affine-syndrome companion](Affine-Cosets-Quenched-Empirical-Law.md) gives the exact marked projective CLT for arbitrary finite deterministic syndrome lists over any fixed finite field, including dependent nonproportional lists. Distinct projective syndrome classes yield independent Gaussian blocks. For one typical sampled code, the empirical distribution of shell counts across all its actual cosets converges to the same deterministic Gaussian, in probability against every continuous polynomial-growth function and every fixed finite Wasserstein order. The common truncation event transfers all empirical moments, despite divergence of some annealed raw moments. Prior finite coset joint moments and fixed-code single-word law credited. This is not simultaneous Gaussian process convergence across exponentially many labels or an individual worst-case coset bound.


## Rate and mean boundaries, mixed Poisson–Gaussian law

[All-rate companion](All-Rate-Mean-Boundaries-Poisson-Gaussian.md) extends every fixed interior shell proportion to all rates between zero and one and arbitrary slow divergent means, including the entropy equality. Finite-mean projective counts have joint independent Poisson limits, and the Gaussian-normalized diverging-mean shells are asymptotically independent of these rare counts. The conditional annihilator argument supplies the new mixed independence. Prior marked low-weight point process and minimum-distance results explicitly credited; not a first low-tail Poisson law or affine boundary extension.


## Cumulative Hamming balls and weighted radial profiles

[Cumulative binary companion](Cumulative-Hamming-Ball-Laws.md) gives exact fixed-proportional Hamming-ball/tail phase laws via geometric superposition of the shell CLT. A Poisson-kernel-weighted arcsine integral gives the abundant-tail variance; at or beyond half-radius the broad lower ball under iid parity checks has complete variance escape, whereas exact rank conditioning changes upper-complement normalization. Extends to joint anchored ℓ² radial profiles and arbitrarily slowly divergent expected counts. Prior Mergen lower-tail bounded and moderate-mean process, and Doron et al. relative discrepancy credited; no new first low-count claim or uniform all-centers process theorem.
