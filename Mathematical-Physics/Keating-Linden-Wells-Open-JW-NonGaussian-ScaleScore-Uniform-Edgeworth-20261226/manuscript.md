# Non-Gaussian universality of the sharp quenched Jordan–Wigner DOS correction

**Post-audit status (December 26, 2026):** This mathematical proof passed two independent cold mathematical and source-scope checks, recorded in [formal-audit.md](formal-audit.md) and [independent-audit.md](independent-audit.md). The pre-publication source below is retained for reproducibility (SHA-256 before this status note: af9ffba21977e757856187bfa31817e2d08a3a4b76b0842b5f3eb095e20f0835). Historical candidate wording below is superseded only as to internal mathematical audit completion. Literature screening is documented; novelty remains provisional and no human peer review or first-priority claim is made.

Companion to the Gaussian resolution of the rate question in Keating–Linden–Wells, arXiv:1403.1121v3 §6.4 (6.2), using the open chain specified in arXiv:1403.1114v2 §5.1 (5.1). This is a broader theorem, not another count of the original question. It preserves the exact self-normalized Hamiltonian and replaces the Gaussian radial argument by scale-score integration by parts in the coefficient product measure. Candidate awaiting independent audit. Conventional exact-phrase searches for random-band eigenvalue oscillation and free-fermion DOS Edgeworth rate located related disorder DOS/Edgeworth work, but not this quenched theorem. No first-priority claim, and no claim for atomic laws or all finite-variance input.

## Theorem

Replace the independent standard normal coefficients of the original open chain by independent identically distributed real variables X with symmetric strictly positive C¹ density f on R, finite 24th moment, and finite scale Fisher score

I_f = E[(1+ X f'(X)/f(X))²] < ∞.

Write m_2=E X²>0 and m_4=E X⁴. Preserve the exact normalization C_n=sum all 5n−4 coefficients squared and the many-body eigenvalue cdf F_n. Let A_n be the 2n×2n Hermitian imaginary antisymmetric matrix obtained by the Majorana reduction and e_j its nonnegative frequencies, paired ±e_j. Define a_n=(1/12) sum_j e_j^4/C_n². Then almost surely, for arbitrary couplings of the rows across n,

sup_x |F_n(x)−Φ(x)−a_n H_3(x)φ(x)|=O(n^{-5/4}),
n a_n → m_4/(60 m_2²)+2/15.

In particular the normalized integrated DOS error has a nonzero sharp uniform order 1/n and the exact correction depends on the input law only through its kurtosis. Smooth full-support examples include Gaussian, smooth exponential-power densities with power >1, and sufficiently light polynomial tails with finite 24th moment. The Gaussian coefficient is 11/60.

The proof invokes the exact Majorana/Rademacher representation and elementary Esseen Fourier step of the Gaussian companion, which depend on no coefficient law. We prove all changes to its trace and oscillation estimates here.

## 1. Trace and maximum bounds

The Majorana graph has two vertices per cell, onsite edge, four edges between adjacent cells, degree five in the interior. Symmetry of X ensures that fixed sign changes from the Pauli-to-Majorana mapping preserve the independent product law. In the local closed walk moment argument, every diagonal entry of A^{2k} is a polynomial of bounded degree in finitely many neighboring edge variables, with a fourth moment bounded uniformly for k=1,2,3, because 8k≤24. Color cell indices by residue modulo 4k+2 and separate the two vertex types to make the corresponding neighborhoods disjoint within each class. Fourth centered moment of the trace is O(n²), by independence within classes and the L^4 triangle inequality between classes. Thus the average trace minus expectation tends almost surely to zero, from summable O_η(n^{-2}) deviation probabilities. No across-row independence is needed.

The length-four walks with nonzero expectation use each edge an even number of times; all terms using any edge an odd number of times vanish by symmetry. The doubled single-edge walk contributes m_4, while the distinct two-edge types each contribute m_2². For degrees d_v, the total expectation is sum_v [m_4 d_v+2m_2² d_v(d_v−1)]. Hence

C_n/n→5m_2,   Tr(A^4)/(2n)→5m_4+40m_2²,   Tr(A^6)=O(n)

almost surely. A union bound and Markov's inequality at magnitude n^{1/8} bound the probability of any larger coefficient by O(n^{-2}) from the 24th moment. Hence max edge magnitude≤n^{1/8} eventually almost surely, and row sums give ||A||≤5n^{1/8}. Consequently max |e_j|/sqrt(C_n)=O(n^{-3/8}), sum_j |e_j|^6/C_n³=O(n^{-2}), and

n a_n→(5m_4+40m_2²)/(12·25m_2²)=m_4/(60m_2²)+2/15.

## 2. A scale-score oscillation lemma

Let Z=(Z_1,...,Z_m) have iid density f, and let L(Z) be any real Lipschitz function on R^m positively homogeneous of degree one. Eigenvalues in increasing order of a Hermitian matrix linear in Z satisfy these hypotheses (Weyl perturbation and scaling for positive scalars). Let χ:R→[0,1] be smooth, zero near 0, equal to one outside a compact interval. Write u≠0.

Then for a constant depending only on χ and f, not on m or on the Lipschitz constant of L,

|E[χ(L(Z)) exp(iu L(Z))]|≤Cχ (sqrt(m I_f)+1)/|u|.      (A)

Proof. Write D=Z·∇, and S(Z)=sum_i[1+ Z_i f'(Z_i)/f(Z_i)]. The mean of each summand is zero. To check this, finite scale score implies ∫|x f'(x)|dx<∞, so integrate the derivative of x f(x) against a smooth cutoff equal to one on [−R,R], supported on [−2R,2R], with derivative O(1/R). Its integral by parts vanishes in the limit, since |x|/R is bounded on the tail and f has vanishing tail mass. By dominated convergence the limit is ∫(f+xf')=0. Independence now yields E S²=m I_f.

Define G(y)=χ(y)/y, extended by zero around zero. Both G and yG'(y) are bounded. Rademacher's theorem gives a.e. differentiability of L, and its homogeneity gives DL=L a.e. Integrate by parts in the product density, testing exp(iu L)G(L), and multiply by a smooth cutoff on the Euclidean norm of Z. This test is locally Lipschitz, so the usual weak derivative integration by parts applies (or smooth approximation on compact sets). For each fixed m remove the cutoff: its radial derivative under D is uniformly bounded and supported on the escaping tail, so the extra term tends to zero. The remaining terms are integrable because S is square integrable and G, yG', χ are bounded. The identity is

iu E[e^{iu L} χ(L)] = − E[e^{iu L} {G(L)S(Z)+ L G'(L)}].

Taking absolute values and Cauchy–Schwarz proves (A). In particular no spectral differentiability away from repeated eigenvalues is needed and no eigenvalue gap bound is used.

Apply this lemma to each of the 2L ordered eigenvalues λ_i(Z) of an L-cell block with m=5L−4. If Λ is a uniform one of these eigenvalues, independent conditional on the coefficient vector, then EΛ²=(m/L)m_2≥m_2 and EΛ⁴≤M=5m_4+40m_2². Choose a>0 with a²≤m_2/2. Cauchy–Schwarz yields P(|Λ|≥a)≥(m_2−a²)²/M=:c_0>0. Choose χ equal to one on |y|≥a and zero on |y|≤a/2. Then Eχ(Λ)≥c_0 and the averaged version of (A) yields

E sin²(s Λ) ≥ E[χ(Λ)sin²(sΛ)]
≥ (1/2)[c_0−Cχ(sqrt(m I_f)+1)/(2s)].

For s large relative to sqrt(m)+1, this is at least c_0/4. This replaces entirely the exact chi-radius argument of the Gaussian proof.

## 3. Uniform oscillation for the chain

Put Q_n(s)=(2n)^{-1}Tr sin²(sA). As in the Gaussian companion, Q_n(s)≥s² C_n/n−s⁴ Tr(A^4)/(2n) gives the almost-sure small-s lower bound for 0≤s≤s_0 with deterministic positive small s_0.

For large s≥S, s≤n^{3/4}, partition into complete blocks of L=ceil(Bs) cells and one remainder, and remove edges between blocks. The complete block count k=floor(n/L) is at least c_B n^{1/4} for all large n. The trace-norm eigenvalue perturbation bound gives an error of at most (s/n) sum_removed |X| between the original and block-cut normalized sin² traces, with at most 4k independent removed coefficients. The 24th moment of the centered sum of their absolute values is O(k^{12}): expand the even power, terms containing an index appearing only once vanish, so at most twelve distinct indices survive; individual moments are bounded by the 24th moment of the centered summand. Thus for some deterministic D>4 E|X|, the probability that that sum exceeds Dk is O(k^{-12}); the bound holds even when the number of removed edges is less than 4k. The trace error is at most D/B on this event's complement.

The complete blocks are independent, bounded normalized traces in [0,1], whose expectations by (A) are at least c_0/4 for s≥S sufficiently large after choosing B, since m≤5Bs+5 gives (sqrt(m)+1)/s→0. Hoeffding gives their average ≥c_0/8 except on probability exp(−c k). The complete blocks cover at least half the chain, so their contribution to the whole normalized trace is at least c_0/16. Choose B with D/B≤c_0/32 and then S as above; hence Q_n(s)≥c_0/32 except on probability O(k^{-12})+exp(−c k)=O(n^{-3}) uniformly in the large-s range.

For the intermediate interval [s_0,S], make exactly the same local onsite eigenvector test as in the Gaussian companion: target x=π/(2s), choose η=π/(8S), and each selected well-separated cell require its onsite coefficient within δ of x and all connecting coefficients within δ of zero. The density is continuous and strictly positive on compacts, so these independent events have probability uniformly bounded below. Their residual norms are at most Cδ; choose δ≤η/(2C). Orthogonality and the spectral projection onto [x−η,x+η] give Q≥c>0 except on exp(−cn) uniformly at fixed s in the intermediate range.

Take a deterministic fixed-mesh grid of size O(n^{3/4}) in [s_0,n^{3/4}]. The failure probability after union is O(n^{-9/4})+O(n^{3/4}e^{-c n^{1/4}}), summable. The Lipschitz estimate |Q_n(s)−Q_n(t)|≤|s−t| sqrt(C_n/n) and the almost-sure bound on C_n/n allow a sufficiently fine fixed mesh. Borel–Cantelli, grid interpolation, and the small-s estimate prove almost surely eventually

Q_n(s)≥c min(s²,1) for all 0≤s≤n^{3/4}.

## 4. Edgeworth smoothing

Exactly as in the Gaussian proof, the many-body characteristic function is ψ_n(t)=prod_j cos(t e_j/sqrt(C_n)). Take T_n=b n^{5/4} where b>0 is a sufficiently small deterministic constant (because C_n/n→5m_2, not necessarily 5). Then |t|/sqrt(C_n)≤n^{3/4} throughout the comparison range, and

|ψ_n(t)|≤exp(−c' min(t²,n)),  |t|≤T_n.

Also max e_j/sqrt(C_n)=O(n^{-3/8}), so for |t|≤n^{1/16}, the log-cos expansion is uniform, giving

|ψ_n(t)−exp(−t²/2)(1−a_n t⁴)|
 ≤ C n^{-2} exp(−t²/2)(t⁶+t⁸).

Use the approximate CDF Φ+a_n H_3 φ, replacing its signed density by normalized positive part if desired. The exponential tail cost and smoothing calculation are unchanged: the negative region is at |x|≥c n^{1/4}, so truncation changes characteristic functions by ≤C|t|exp(−c sqrt(n)), and its cdf by that exponential order. Esseen smoothing gives O(n^{-2}+T_n^{-1})=O(n^{-5/4}) uniformly. The coefficient limit in Section 1 proves the theorem.

The extension shows the role of smoothness is a scale-oscillation smoothing mechanism, rather than the exact Gaussian radial law. It still uses one-dimensional locality to balance cut size against independent block count; neither arbitrary sparse graphs nor singular/atomic input laws are asserted.