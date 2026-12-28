# Random binary linear code weight distribution: an exact variance-escape phase and covariance of every subsequential weak limit

December 28, 2026. This independently audited precursor establishes exact variance escape and inter-shell covariance. The full weak distribution is now established in the [main CLT manuscript](README.md), not in this particular proof. It determines exactly the variance of every subsequential limit and the covariance of every finite vector of normalized shell counts, with a sharp second-moment uniform-integrability threshold and explicit non-Gaussian-to-unit-variance obstruction. It also constructs a probabilistically equivalent truncation with Gaussian moments through order four. Two independent mathematical/source reviews and director reconstruction passed; external review and novelty provisional.

## 1. Source, model and statement

Linial–Mosheiff, On the weight distribution of random binary linear codes, https://arxiv.org/abs/1806.08392 (2018 preprint, RSA 56 (2020), 5–36); direct HTML https://arxiv.org/html/1806.08392 lines 52–55 defines an iid uniform m-by-n parity-check matrix K and counts X_i=|{x: Kx=0, |x|=i}|. Their §6.2 lines 987–994 states the distribution of X is not yet understood and in particular asks about correlations of the PDF at different weights. Source assumes i=gamma n even, 0<gamma<1/2 and m=lambda n with 0<lambda<h(gamma), h the binary entropy in base two. Their theorem determines centered moments through order o(n/log n), with all sufficiently high normalized moments growing exponentially; this does not itself exclude weak Gaussian convergence since moments need not be uniformly integrable. Their §6.1 discusses odd weights, gamma>1/2 and uniform fixed-dimensional subspaces.

Alex Samorodnitsky, Weight distribution of random linear codes and Krawchouk polynomials, https://arxiv.org/abs/2205.02051 (2022, later RSA DOI10.1002/rsa.21214), extends these estimates to linear moment orders, and directly identifies Krawtchouk L^k norms as governing high moments. This is essential prior, not a new connection. Earlier exact finite moments of random linear/coset codes (Blinovsky–Erez–Litsyn, [DOI10.1007/s10623-009-9356-1](https://doi.org/10.1007/s10623-009-9356-1), 2010) and İbrahim Özen's *Fourth moments of the code-weights*, [DOI10.1080/00927872.2022.2143514](https://doi.org/10.1080/00927872.2022.2143514), 2023, are also prior; they do not give the stated central weak law. The present result instead identifies which second moment survives in a weak limit, and exact typical inter-shell covariances. The classical Krawtchouk squared-mode arcsine limit is also prior: M. Ledoux, Distributions of invariant ensembles from the classical orthogonal polynomials: the discrete case, Electron. J. Probab. 10 (2005), DOI10.1214/EJP.v10-282, especially §4 (https://perso.math.univ-toulouse.fr/ledoux/files/2022/12/EJP2005.pdf). Its direct recurrence proof and off-diagonal extension are included below.

Let m=m_n, m/n→λ∈(0,1), D=2^m, and take a fixed finite number of pairwise distinct integer weights i_{j,n} with i_{j,n}/n→γ_j∈(0,1), λ<h(γ_j). No parity restriction. Let N_i=binom(n,i), and use

 Z_{i,n}=(X_i-N_i/D)/sqrt[(N_i/D)(1-1/D)].

The exact mean is N_i/D and variance is (N_i/D)(1-1/D); different shells have exact covariance zero. This follows because x,y distinct nonzero binary vectors are linearly independent, making Kx,Ky independent uniform. The vector of Z is tight.

Define δ∈(0,1/2) by h(δ)=1-λ, a_j=√(γ_j(1-γ_j)), c=1-2δ, b_j=min(1,c/(2a_j)), θ_j=arccos b_j∈[0,π/2). Define

 v_j=1-2θ_j/π = (2/π)arcsin b_j.

For every weak subsequential scalar limit Z_i^*, E Z_i^*=0, Var(Z_i^*)=v_j, E (Z_i^*)³=0, and E (Z_i^*)⁴<=3v_j². The fraction of the unit finite-n variance escaping to rare events is EXACTLY 1-v_j in the following sense:

 lim_{L→∞} limsup_{n→∞} E[Z_{i,n}² 1_{|Z_{i,n}|>L}]
 =lim_{L→∞} liminf_{n→∞} E[Z_{i,n}² 1_{|Z_{i,n}|>L}]
 =1-v_j.

In particular squared normalized fluctuations are uniformly integrable iff

 λ >= λ_*(γ_j):=1-h(1/2-√(γ_j(1-γ_j))).

For 0<λ<λ_* (within λ<h(γ)), a standard N(0,1) weak limit is IMPOSSIBLE: all weak limits have strictly smaller variance, not merely failing higher-moment convergence. At equality there is no escaped second moment, despite possible higher moment divergence. For γ=1/2, λ_*=1, so all allowed λ<1 lie in the loss phase. The threshold expression depends continuously on γ and is symmetric under γ↔1-γ.

For the vector, pass if necessary to any further subsequence on which each integer difference i_{j,n}-i_{k,n} either is a fixed integer d_jk or diverges in absolute value. (Every original weak convergent subsequence has such a further subsequence, with the same weak limit.) Its weak limit has mean zero and exact covariance matrix V determined as follows:

* V_jj=v_j.
* For differences diverging in absolute value, V_jk=0.
* For fixed nonzero integer difference d, the proportions necessarily coincide, and using θ=θ_j=θ_k,
  V_jk=(1/π) ∫_{θ}^{π-θ} cos(d t) dt.
  In particular odd d gives zero; nonzero even d yields -2 sin(dθ)/(π d).
  In the no-loss region all these off-diagonal covariances vanish.

Every linear combination of the weak vector has centered third moment zero, variance equal to its V quadratic form, and fourth moment <=3 times that variance squared. For a finite linear combination with coefficients u_j fixed, its own total variance at finite n is sum u_j², and its escaped fraction (absolute, rather than relative) is sum u_j²-u^T V u. This is nonnegative because V arises as the limit of a truncated spectral Gram matrix bounded by I; it is also clear from the proof. Most notably neighboring same-parity shells may have nonzero limiting covariance even though their finite-n covariance is exactly zero. For example d=2 and 0<θ<π/2 gives a strictly negative covariance. This is a precise contribution to the source's inter-weight fluctuation question.

No claim that the weak limit exists uniquely or is Gaussian with variance v. The Gaussian fourth-moment identity is for the explicit truncation, not asserted as equality for the original weak limit. The full fixed-proportional weak distribution is resolved in the separate [main proof](README.md), which establishes all moments after the same truncation.

## 2. Exact dual representation

For x,z∈F_2^n use character χ_z(x)=(-1)^{z·x}. Under uniform U in F_2^n define

 f_i(U)=N_i^(-1/2) sum_{|x|=i} χ_x(U).

This is the normalized Krawtchouk polynomial in |U|, real and radial. By character orthogonality E f_i=0, inner products E f_i f_j=δ_ij, and normalized Fourier coefficients fhat_i(x)=N_i^(-1/2) 1_{|x|=i}. The indicator 1_{Kx=0}=D^-1 sum_{a∈F_2^m} (-1)^{a·Kx} gives without any rank-conditioning

 Z_{i,n}=(D-1)^(-1/2) sum_{a∈F_2^m\{0}} f_i(K^T a).

For each nonzero a, K^Ta is uniform; for any linearly independent list of r messages, their images are independent uniform. Dependence of larger lists is exactly their F_2 linear relation. We exploit this rather than treating dual words as independent.

## 3. Krawtchouk spectral measures and a shared cutoff

Let π_n(k)=2^-n binom(n,k), W~Bin(n,1/2). Put z=1-2|U|/n. Multiplication by z in the orthonormal basis f_i is the finite Jacobi operator J_n with positive off-diagonals

 J_n(i,i+1)=sqrt[(i+1)(n-i)]/n,

and zero diagonal. Indeed multiplication by (1/n) sum_{l=1}^n χ_{e_l} maps a weight-i character to weight i+1 or i-1; each output of weight i+1 has i+1 preimages and each weight i-1 has n-i+1. The normalized coefficients give the formula and its transpose.

For i_n/n→γ∈(0,1), each fixed path length r in J_n stays within r indices of i_n, so its edge factors converge to a=√γ(1-γ). The diagonal entry (J_n^r)(i_n,i_n) is a finite sum over nearest-neighbor closed walks and tends to (1/π) ∫_0^π (2a cos t)^r dt, the r-th moment of the arcsine law on [-2a,2a]. The operator norm <=1, since it is multiplication by z, and all spectral measures have compact support. Polynomial approximation proves weak convergence of

 μ_{i,n}=sum_k π_n(k) f_i(k)² δ_{1-2k/n}

to that arcsine law. In particular its largest point mass tends to zero: otherwise a subsequence of atoms of mass bounded below at points converging to some point would give an atom in the weak limit. This follows from Portmanteau for shrinking closed intervals around that point, then continuity of the limit. Finite many weights share ρ_n=max_{j,k} π_n(k) f_{i_j}(k)²→0.

For cross spectral measures

 μ_{i,l,n}=sum_k π_n(k) f_i(k) f_l(k) δ_{1-2k/n},

total variation ≤1 by Cauchy–Schwarz. Its r-th moment is (J_n^r)(i,l). If |i-l|→∞, each such moment is eventually zero. If l-i=d fixed, the same nearest-neighbor path count gives in the limit (1/π) ∫_0^π (2a cos t)^r cos(dt) dt (constant-infinite Jacobi convolution diagonalized by Fourier). This last identity also follows by expanding (a e^{it}+a e^{-it})^r and equating Fourier coefficient d. Thus the cross measure converges weakly to the corresponding signed push-forward of cos(dt)dt/π, or to zero in diverging-difference case. The integral of an indicator of a moving interval whose endpoints converge to fixed points is valid also for these signed measures: total variation on an interval B is at most [μ_i(B)μ_l(B)]^1/2, and the diagonal limits are atomless, so neighborhoods of the endpoints contribute arbitrarily little uniformly. This justifies all moving cutoff integrals below, including the turning point equality case.

Choose ε_n=max(√ρ_n,1/n), so ε_n→0, ρ_n/ε_n→0, log ε_n=o(n). Let k_n<n/2 be the least integer k with D P(W<=k)>=ε_n. Such k exists for large n and is positive because D P(W=0)=2^{m-n} is exponentially small. The elementary binomial entropy estimate log_2 P(W<=tn)=n(h(t)-1)+O(log n) uniformly for t in a compact subinterval of (0,1/2), derived from Stirling and the ratio of consecutive masses, implies k_n/n→δ. For k/n near δ, binomial mass ratios π_n(k-1)/π_n(k)=k/(n-k+1) are bounded above by some c0<1 and below by c1>0. Therefore D P(W<=k_n) lies between ε_n and C ε_n (using minimality and the bounded ratio), and D π_n(k_n)>=c ε_n (mass at upper end is >=(1-c0) cumulative mass). Let good band B_n={k_n<=|U|<=n-k_n}. Its complement probability t_n is O(ε_n/D), and its smallest point mass π_n(k_n) is at least c ε_n/D by unimodality and symmetry.

Define the centered truncations

 F_{i,n}(U)=f_i(U)1_{B_n}-E[f_i(U)1_{B_n}].

The subtracted mean |E f_i 1_B|=|E f_i 1_{B^c}|<=√t_n, since E f_i=0 and ||f_i||₂=1. On an event of probability at least 1-(D-1)t_n→1 all nonzero dual messages have images in B_n, by a union bound, no independence required. There the truncated variable

 Y_{i,n}=(D-1)^(-1/2) sum_{a≠0} F_{i,n}(K^Ta)

differs from Z by a deterministic constant of magnitude <=√(D t_n)→0. Thus Y_i-Z_i→0 in probability jointly for the finite collection. Also

 ||F_{i,n}||₂<=1,
 ||F_{i,n}||∞ <= sqrt(ρ_n/(min_{k∈B_n} π_n(k))) + √t_n = o(√D),
 sup_x |Fhat_{i,n}(x)| = o(D^-1/2).

For the latter, coefficient at x=0 vanishes by centering; for others, |Fhat-fhat_i|<=E |f_i|1_{B^c}<=√t_n=o(D^-1/2); and sup |fhat_i|=N_i^-1/2=o(D^-1/2) because h(γ)>λ, Stirling. These two simultaneous tiny bounds are the key. They hold also for every fixed finite linear combination F=Σ_j u_j F_i, with ||F||₂=O(1).

By independence of every two distinct messages, Cov(Y_i,Y_l)=E F_i F_l. Centering product correction vanishes, and the remaining expression is μ_{i,l,n}([-c_n,c_n]), c_n=1-2k_n/n→c. The signed spectral convergence above gives the stated V. In particular v is the central arcsine mass, and v=1 exactly when c>=2a, equivalently δ<=1/2-a, equivalently λ>=1-h(1/2-a). It is strictly positive since λ>0. Cross covariances for fixed d are exactly the indicated integral, including the signs of even d.

## 4. Fourth-moment lemma for linear images

The following elementary lemma is independent of Krawtchouk structure and is all the higher-moment machinery used. Let F real centered on uniform F_2^n, ||F||₂ bounded, with ||F||∞=o(√D), sup|Fhat|=o(D^-1/2). Put Y=(D-1)^(-1/2) Σ_{a≠0} F(K^Ta), where K is uniform m-by-n, D=2^m→∞. Then

 E Y=0, E Y²=E F²,
 E Y³→0, E Y⁴=3(E F²)²+o(1).

Proof: for any list of r independent nonzero messages, the images are mutually independent uniform. Number of ordered k-tuples spanning rank r, for fixed k, is O_k(D^r): select positions of a basis, each basis vector one of at most D choices, and express remaining vectors in at most 2^r ways. If a vector is not in span of others, its image is independent of all others, and a singleton centered factor kills the expectation. For k=3, rank1 means all same, total normalized contribution bounded by O(D^-1/2)||F||∞ ||F||₂²=o(1); rank2 with no independent singleton means distinct a,b,a+b, so expectation E F(X)F(Y)F(X+Y)=Σ_z Fhat(z)^3, magnitude <=sup|Fhat| ||F||₂²=o(D^-1/2). Its normalized count O(D^1/2) gives o(1). Rank3 gives zero.

For k=4 rank1 all same contributes O(D^-1)||F||∞²||F||₂²=o(1). Rank2 has exactly three possible distinct nonzero vectors in its span. The two-distinct case has multiplicities 2+2 (contribution) or 3+1 (zero). The exact 2+2 contribution is 3 (D-1)(D-2)/(D-1)² (E F²)²→3(E F²)²; this counts three partitions and an ordered assignment of distinct vectors to the two blocks. The three-distinct case has one repeated, so after relabeling it is E F(X)^2 F(Y)F(X+Y). Define convolution G(X)=E_Y F(Y)F(X+Y), whose Fourier coefficients are Fhat². By Cauchy,

 |E F² G| <= ||F²||₂ ||G||₂
 <= ||F||∞ ||F||₂ sup|Fhat| ||F||₂ = o(1).

Its normalized count O(1) is negligible. Rank3 no independent singleton is possible only when the single relation among four columns includes all four positions. This forces all distinct with a+b+c+d=0 (any repeated pair gives a relation of support two and independent singleton). Its expectation is E F(X)F(Y)F(Z)F(X+Y+Z)=Σ_z Fhat(z)^4. This is <=sup|Fhat|² ||F||₂²=o(D^-1), while the normalized count O(D) gives o(1). Rank4 independent gives zero. All classifications hold even for small m by omitting impossible ranks, and m→∞ here. This proves the lemma.

Apply it to each fixed linear combination u of the shared truncations, obtaining exact asymptotic variance u^T V u, centered third zero and fourth approaching 3(u^T V u)². Uniform boundedness of fourth moments gives uniform integrability of powers up to but not including four. It does NOT by itself give Gaussian convergence (higher balanced binary matroid diagrams may survive); the present proof does not assert such a result.

## 5. Consequences for actual weak limits and escaped variance

Let Z_u,n=Σ_j u_j Z_{i_j,n}, Y_u,n=Σ_j u_j Y_{i_j,n}. Then difference tends to zero in probability. Exact E Z_u,n=0, E Z_u,n²=||u||², and Y has bounded fourth moment with second moment tending to v_u=u^T V u. Tightness is immediate. Every weak limit along the prescribed offset subsequence is shared by Y, so first, second, and third moments converge for Y by its fourth-moment bound. This identifies E Z_u^*=0, E (Z_u^*)²=v_u, E (Z_u^*)³=0. Lower semicontinuity for fourth moment gives E (Z_u^*)⁴<=3v_u². Polarization identifies all covariances. If no fixed offset subsequence had been imposed, pass to one as stated; it preserves the original weak limit.

For exact variance escape, let f_L(x)=min(x²,L²), bounded uniformly continuous for fixed L. Then E f_L(Z_u,n)-E f_L(Y_u,n)→0. Also 0<=E Y_u,n²-E f_L(Y_u,n)<= E Y_u,n⁴/L²=O(L^-2). Hence the large-n liminf and limsup of E (Z_u,n²-L²)_+ are squeezed between ||u||²-v_u and ||u||²-v_u+O(L^-2). For the raw tail moment, subtracting the capped contribution costs at most L² P(|Z_u,n|>L). Since Z_u,n-Y_u,n→P0, limsup P(|Z_u,n|>L) <= limsup P(|Y_u,n|>=L/2)=O(L^-4). Thus both iterated limits of raw tails equal ||u||²-v_u. For the scalar full sequence, no subsequence restriction is needed. The finite number of small n variables have finite moments, so escape zero is equivalent to uniform integrability of Z_i,n² over all n. In the loss region the weak-limit variance v<1 rules out the standard normal regardless of the unknown weak distribution. In the no-loss region exact variance agreement is not a CLT proof.

## 6. Uniform fixed-dimension model

The iid matrix has full row rank with probability tending to one: the union bound for a≠0 satisfying K^Ta=0 is (D-1)2^-n→0. Conditional on full row rank its kernel is uniform over (n-m)-dimensional subspaces by GL(n,2) invariance. Hence all weak limits above transfer to that model. To confirm that the natural normalization and escaped variance statements transfer as well, write B=2^{n-m}, Q=2^n. Under uniform fixed dimension, membership probability for a nonzero x is p=(B-1)/(Q-1), while for any distinct nonzero x,y joint membership is p(B-2)/(Q-2). This follows from symmetry and counting ordered distinct nonzero elements of the random subspace. Thus covariance of membership indicators is -p(1-p)/(Q-2). For a shell X_i, mean=N_i p, variance=N_i p(1-p)(1-(N_i-1)/(Q-2)), and for different shells Cov(X_i,X_l)=-N_i N_l p(1-p)/(Q-2). Stirling yields N_i/Q=o(1) for every γ∈(0,1), including γ=1/2; p~1/D. The change of centers relative to iid standard deviation is O(√(N_i D)/Q)→0 (λ<1 and N_i≤Q). Natural standard deviations are asymptotic to iid ones. Thus vector total covariance tends to identity also in fixed dimension. For each fixed L, capped second moments transfer by vanishing TV conditioning and negligible deterministic renormalization; limiting raw tail probability bounds transfer likewise. Combining these with exact variance convergence proves the entire escape formula and threshold in this model too. No need to incorrectly transfer unbounded moments simply by TV.

## 7. Priority and limitations

Primary current unversioned source and actual §6.2 read directly. Samorodnitsky 2205.02051 current abstract/full article directly identifies the Krawtchouk moment relation and linear-order extension; this is credited. Older Ledoux 2005 squared-polynomial arcsine prior explicitly credited, with independent direct recurrence proof included. The general Gaussian weak limit is neither proved nor claimed. Related Hao–Huang–Livshyts–Tikhomirov minimum-distance law and Gokhan Mergen agentic-information-theory recent minimum-distance/expurgation prior concern extreme individual low-weight words, not the central-limit-scale shell counts here; our cutoff uses only the elementary first-moment bound, no new minimum-distance theorem. Public search 28 December for Linial Mosheiff weak limit, random-code Krawtchouk arcsine variance and uniform integrability, weight-count limiting distribution and inter-shell correlations found the sources above but no same escaped-variance theorem. Live WRS paper search 13,537 papers: exact 1806.08392 and 2205.02051 zero matches; Krawtchouk three unrelated, random linear code four unrelated. Live Diderot 326 papers exact both IDs plus Krawtchouk and random linear code all zero. Indexed AI Proof Watch search no exact hit. Live blakestone-x/math exact both IDs and author name query zero (28 December). This is provisional priority screening, not a proof of historical novelty.

The two small-sup conditions alone cannot justify all higher moments: e.g. normalized quadratic Boolean phases have flat Fourier coefficients yet can have balanced self-orthogonal binary matroid correlation. The proof above explicitly stops at four; a further CLT requires genuinely stronger structural estimates. No separate named solve counted for this precursor, no external submission or cryptographic/practical claim.
