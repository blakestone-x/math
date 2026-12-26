# Exact necessary and sufficient tail threshold for two-sided extreme eigenvalue universality of random Laplacians

**Post-audit status (December 26, 2026):** Two independent cold mathematical/source audits passed: [formal-audit.md](formal-audit.md), [probability-audit.md](probability-audit.md). Pre-status text SHA-256 44efce0bec3dd7dda6db10495d44240729a105cb3078682d08abc372c3d36db8. Historical candidate wording below refers to the internal pre-audit version; mathematical audit completion is documented. Novelty and external review remain outstanding. See [priority review](priority-screen.md).

Candidate 26 December 2026. Source Campbell–Luh–O'Rourke, *Universality for the extreme eigenvalues of Laplacian random matrices*, arXiv:2610.09076v1 §1.1 Theorems 1.4–1.6 and finite-fourth-moment conjecture (HTML line130). Their normalization is retained exactly. The preceding weak-fourth companion proves the source conjecture and more via Wigner norm convergence and Schur comparison. This manuscript strengthens that conclusion to an exact necessary and sufficient threshold for **two-sided** extreme laws, even for atom laws heavier than the ordinary Wigner Tracy–Widom weak-fourth threshold. It is the same source program, no separate named-problem count. We credit the source Gaussian and sub-Gaussian result, and the classical norm bound of Bandeira–van Handel, *Sharp nonasymptotic bounds on the norm of random matrices with independent entries*, Ann. Probab.44 (2016), 2479–2506, arXiv:1408.6185, especially Corollary3.6 and Remark3.13. No new general Wigner norm result, no assertion of necessity for only the upper extreme with arbitrarily asymmetric tails, no universality for n-dependent atom distributions. Direct current source and conventional specific prior search found no equivalent exact threshold; live repo source ID appears only as unresolved prior in Aldous star packet and preceding result is explicitly credited. LeftToSolve source search zero. Priority remains provisional and no external acceptance/first-proof claim.

## 1. Exact theorem

Let ξ be a fixed real random variable with mean zero and variance one. For each n, let A be the n×n symmetric matrix of iid upper off-diagonal ξ_ij/√n, A_ii=0. Let D be diagonal row sum and L=D−A. Write eigenvalues λ_1≥…≥λ_n and a_n=√(2 log n),
  b'_n=a_n−(loglog n+log(4π))/(2a_n), b_n=b'_n+1/a_n.
All convergence here is in distribution or probability, no coupling across n required.

The following are equivalent:
(i) lim_{x→∞} [x^4/(log x)^2] P(|ξ|>x)=0.                      (T)
(ii) For every fixed k, the k largest centered/scaled eigenvalues a_n(λ_i−b_n) and k reflected smallest a_n(−λ_{n+1−i}−b_n) converge jointly to the leading k points of two independent Poisson point processes on R with intensity e^{-x}dx; the full two reflected point processes also converge jointly vaguely.
(iii) Both a_n(λ_1−b_n) and a_n(−λ_n−b_n) converge marginally to the standard Gumbel law (no independence premise).
(iv) ||L||/a_n→1 in probability.

In particular the exact threshold for the two-sided source eigenvalue laws is (T), weaker than x^4 P(|ξ|>x)→0, and substantially weaker than Eξ⁴<∞. For example tail proportional to x^{-4} log x outside a compact interval satisfies (T) but violates ordinary Wigner weak fourth. The theorem does not characterize only the upper law if negative tails dominate. We include top and bottom order statistics explicitly, not merely vague convergence (which by itself can allow runaway particles).

Condition (T) is equivalent to
  n² P(|ξ|>c√n a_n)→0 for every constant c>0.                 (1)
Indeed (T) directly implies this since (√n a_n)^4=n²(2log n)^2 and log(c√n a_n)∼(log n)/2. Conversely convergence in (1) for any one fixed c>0 implies (T), by the monotone sequence x_n=c√n a_n with x_{n+1}/x_n→1, bracketing arbitrary x between consecutive x_n and using monotone tail probability plus asymptotically equivalent x^4/(log x)^2. We will use the equivalent failure along a subsequence for c=1.

## 2. Necessity already for coarse spectral norm location

Suppose (T) fails. By (1), on a subsequence n² p_n≥ε0>0, p_n=P(|ξ|>√n a_n). Define M_n=number of giant edges |A_ij|>a_n, i<j, so M_n is binomial with mean m_n=binom(n,2)p_n bounded below on that subsequence. For an individual edge i<j, let S_i=Σ_{k≠i,j}A_ik, S_j=Σ_{k≠i,j}A_jk. These two sums are independent of their shared edge and each other, centered and variance≤1. Call a giant edge good if |(S_i+S_j)/2|≤a_n/2. Conditional on that edge being giant, chance of being bad is at most 2/a_n² by Chebyshev (variance of average≤1/2). Let Z_n count good giant edges. Then E Z_n≥(1−2/a_n²)m_n, and E Z_n²≤E M_n²≤m_n+m_n². By Cauchy–Schwarz or Paley–Zygmund,
  P(Z_n>0)≥(1−2/a_n²)^2 m_n/(1+m_n),
bounded away from zero on the subsequence. This avoids conditioning on a selected extreme edge through its other incident edges.

On a good edge, use the unit vector (e_i−e_j)/√2. Its Rayleigh quotient for L is
  2 A_ij+(S_i+S_j)/2,
of absolute value >3a_n/2. Hence ||L||>3a_n/2 with probability bounded below on the subsequence, contradicting (iv). Thus (iv) implies (T). Clearly (ii) implies (iii), and (iii) implies (iv) since both signed extreme eigenvalues divided by a_n converge to1 in probability (b_n/a_n→1 and normalized centered variables tight) and ||L|| is their maximum. Independence is not assumed for necessity. It remains to prove (T) implies (ii).

## 3. Global cutoff at the larger eigenvalue scale and row moderate deviations

Under (T), choose deterministic δ_n↓0 sufficiently slowly that n²P(|ξ|>δ_n√n a_n)→0, by (1) and a diagonal argument over constants δ=1/j. Increase δ_n to max(δ_n,1/log n) if necessary, preserving convergence to zero (monotonicity of δ_n itself immaterial). Let R_n=δ_n√n a_n, ξ̃=ξ1{|ξ|≤R_n}, W=ξ̃/√n. On an event of probability1−o(1) all entries unchanged; all distributional conclusions can first be proved in this truncated model and then transferred. Uniform bound |W|≤δ_n a_n=o(a_n).

We record precise tilted estimates, with r any fixed nonnegative integer, S=Σ_{1}^{n−r} W independent copies. Condition (T) gives tail ≤C x^-4(log x)^2 for large x. Integration yields E|ξ|³ finite and missing first/second absolute moments O(R_n^-3 log² R_n) and O(R_n^-2 log² R_n), respectively. Since R_n≥√n a_n/log n=n^{1/2-o(1)}, this yields EW=n^{-2+o(1)} in absolute value, EW²=1/n+O(n^{-2+o(1)}), E|W|³=O(n^-3/2). For |t|≤C a_n with C fixed, exp(|t| sup|W|)≤exp(Cδ_n a_n²)=n^{o(1)}. Taylor of the one atom mgf and first two derivatives, with third-moment remainder multiplied by this factor, proves uniformly
 c_n(t)=(n−r)log E e^{tW}=t²/2+O(n^-1/2+o(1)),
 c'_n(t)=t+O(n^-1/2+o(1)), c''_n(t)=1+O(n^-1/2+o(1)).
The small mean need not be subtracted for preserving the entry equality event. Under tilt t=z, S has mean z+O(n^-1/2+o(1)), variance1+O(n^-1/2+o(1)), tilted centered third moments summing O(n^-1/2+o(1)) by the same exponential factor. Berry–Esseen gives Kolmogorov error n^-1/2+o(1). For z∈[c a_n,C a_n] with fixed c>0, exact tilt formula gives
 P(S>z)=exp(c_n(z)−z²) E_z[e^-z(S−z)1{S>z}].
The expectation is (1+o(1))/(z√(2π)) uniformly: compare bounded-variation test to Gaussian at tilt mean and variance (error o(1/z)), substitute v=z(S−z) in Gaussian density and dominated convergence against e^-v. Same for ≥. Thus uniform relative Gaussian tail asymptotics
  P(S>z)=(1+o(1))(1−Φ(z)),                                  (2)
and also for −S. In particular nP(S>b'_n+x/a_n)→e^-x, and tails at (β+o(1))a_n equal n^-β²+o(1), with uniform errors when β in a fixed compact subset of (0,∞). The enlarged global truncation still allows precise moderate deviations because δ_n→0. No finite fourth moment used.

## 4. Joint row-sum extremes and the high-high small block

Let u_n(x)=b'_n+x/a_n. Fix r distinct rows and any signs ε_i=±1, thresholds x_i. In the truncated model remove the shared internal edges. The independent outside sums U_i have n−r terms and are independent of all internal edges; row sums are U_i+V_i where V_i has r−1 terms. Uniformly |V_i|≤(r−1)δ_n a_n=o(a_n), and a_n max_i|V_i|→0 in L1 since E|W|=O(n^-1/2). Conditional on internal edges, apply (2) to z_i=u_n(x_i)−ε_iV_i. Mills ratio compared to tails at u_n(x_i) is
 (1+o(1)) ∏_i [u_n(x_i)/z_i] exp(Σ_i [u_n(x_i)ε_iV_i−V_i²/2]).
This tends1 in probability and is uniformly integrable: bound by a constant times exp(C_r a_n Σ_internal |W_ij|); each fixed power of this envelope has bounded expectation because for each atom,
 E[e^{C a_n|W|}−1]≤C a_n E|W| exp(Cδ_n a_n²)=n^-1/2+o(1).
There are finitely many independent edges. Hence
  n^r P(ε_i D̃_i>u_n(x_i) all i)→exp(−Σ_i x_i).              (3)
Same for weak inequalities. For disjoint compact intervals or upper rays in each upper/reflected lower process, expand membership by differences of signed exceedances, mixed factorial moments count distinct indices (opposite sign bins cannot both contain the same row for n large). By (3) limits are independent Poisson factorial moments of intensities ∫ e^-x dx on bins. Moment determinacy plus uniform integrability from bounded higher moments gives joint count convergence, then vague convergence and all leading fixed order statistics using upper-ray counts. Transfer distributionally to original D by whole-matrix equality probability1−o(1); no transfer of rescaled factorial moments by crude error. Thus joint independent diagonal extreme processes hold.

Choose β∈(1/√2,1), H={i:D_i>βa_n}, R=H^c. Conditional on shared truncated edge i,j with |W_ij|≤δ_n a_n, the remaining two row sums are independent and by (2) each upper tail at βa_n−W_ij is n^-β²+o(1) uniformly. Therefore E[W_ij² 1{i,j∈H̃}]≤n^-1−2β²+o(1). Summing yields E||Ã_H̃H̃||_F²≤n^{1−2β²+o(1)}; multiplying by a_n² still tends0. Transfer equality event to conclude
  a_n ||A_HH||→0 in probability.                             (4)

## 5. Ordinary dense part and giant matching, including dependence on H

Split original A=C+J by the second, smaller cutoff M_n=n^{1/2−ε}, with ε=1/16 fixed:
 C_ij=ξ_ij 1{|ξ_ij|≤M_n}/√n,  J_ij=ξ_ij1{|ξ_ij|>M_n}/√n, i≠j.
All diagonals zero. The giant-edge graph supp J is a matching with probability1−o(1): the probability any two edges share an endpoint is bounded by O(n³)P(|ξ|>M_n)^2, with tail O(n^-2+4ε+o(1)), hence n^-1+8ε+o(1)→0. On the global cutoff event of §3 every giant edge magnitude≤δ_n a_n. Since the adjacency J of a weighted matching decomposes into disjoint 2×2 blocks [[0,j],[j,0]], ||J||≤δ_n a_n there. Thus
  ||J||=o_P(a_n).                                            (5)

Furthermore H has no incident giant edge with probability1−o(1). Work in globally truncated array, condition on a shared edge i,j with M_n<|ξ̃_ij|≤R_n (if cutoff order not this, event empty; eventual R_n≫M_n). Either endpoint's high-row probability conditioned on this value is at most n^-β²+o(1) uniformly by (2), because |W_ij|≤δ_n a_n. Union bound over endpoints and edges gives probability of any such incidence at most O(n²)P(|ξ|>M_n)n^-β²+o(1)=n^{4ε−β²+o(1)}→0. Transfer to original. The same is true for high vertices in the reflected −D process, by sign reversal. No independence between chosen H and matrix is asserted. In particular on this high-probability event
  A_HR=C_HR, A_HH=C_HH.                                      (6)

We need uniform sparse restrictions of C, not of the full heavy A. For every deterministic m_n=o(n), m_n≥1,
 ||C||=O_P(1),
 sup_{|S|,|T|≤m_n}||C_{S,T}||→0,
 sup_{|S|≤m_n}||(C²)_{S,S}−I_S||→0                           (7)
in probability. We give full justification using the classical bounded-entry norm inequality of Bandeira–van Handel:
 E||X||≤C_0(max_i√Σ_j E X_ij² + b√log n)
for symmetric matrix with independent centered bounded upper-triangle entries |X_ij|≤b. This bound follows from their Corollary3.6 for symmetric scalar laws and ordinary symmetrization X−X' for centered laws (Jensen on X', row variances double, bound 2b). Any universal multiplicative constant suffices; no new sharp Wigner bound claimed. Equivalently use Corollary3.12 and Remark3.13 tail bound.

First center C. Its deterministic mean matrix has norm≤√n |E ξ1{|ξ|≤M_n}|≤√n O(M_n^-3 log² M_n)=n^-1+3ε+o(1)→0, since Eξ=0. Centered entries bounded2n^-ε, row variance≤1, so the above norm bound gives tight ||C||. For each fixed K, let C_K be centered fixed truncation ξ1{|ξ|≤K}/√n. When M_n≥K, centered C−C_K difference entries bounded2n^-ε and row variance≤Eξ²1{|ξ|>K}. Therefore
 limsup_n E||C−EC−C_K||≤C_0 √Eξ²1{|ξ|>K}→0 as K→∞.
This gives a two-limit norm-small approximation in probability, also incorporating ||EC||→0.

For completeness, the fixed bounded truncation C_K has the uniform sparse estimates with I replaced by σ_K²I, σ_K² its atom variance→1. For prescribed supports S,T of sizes≤m and unit vectors x,y supported there, bilinear yᵀC_K x is sum of independent centered bounded upper-triangle entries with coefficient squared sum≤2/n (unnormalized coefficient y_i x_j+y_j x_i). Hoeffding gives exp(−cn) tail at fixed positive threshold. Number of all supports size≤m=o(n) is exp(o(n)), and a 1/4 net on each support sphere has ≤9^m points; union bound over two supports and nets yields uniform restriction small via operator-net approximation. For each fixed S and x supported there, outside coordinates (C_K x)_i for i∉S independent because edge sets disjoint, centered subGaussian norm O(n^-1/2), variance σ_K²/n. Their centered squares obey moment bounds p!(C_K'/n)^p from subGaussian tail integration and Jensen, hence Bernstein gives exp(−cn) tail for sum of squared outside coordinates around σ_K²(n−|S|)/n. Union over supports and one 1/4-net, symmetric quadratic form net estimate, and negligible inside C_K,SS² by first restriction result give uniform Gram. Finally ||C²−C_K²||≤||C−C_K||(||C||+||C_K||), with tight norms and two-limit small error, plus σ_K²→1, prove (7). This step is independent of the giant matching and covers all data-dependent sets simultaneously; the only random matrix norm input is the classical bounded-entry inequality.

## 6. Sharp Schur complement despite possibly diverging heavy adjacency norm

By (5),(7), full ||A||=o_P(a_n), which need not be tight under (T). For every fixed ε0>0, B_ε0={i:|D_i|>ε0 a_n} has size≤m_n=ceil(n/√log n)=o(n) with probability1−o(1): EΣ D_i²=n−1, so Markov bound O(1/(ε0²√log n)). Same for H. Thus (7) applies to these random sets.

For λ∈[a_n−1,a_n+1], on R=H^c diagonal entries λ−D_i≥(1−β)a_n−1, of order a_n. Define B0(λ)=λ I_R−D_R and B(λ)=B0(λ)+A_RR. Uniformly in λ, B positive definite with inverse norm O_P(1/a_n), because ||A_RR||=o_P(a_n), and
 ||B^-1−B0^-1||≤||B^-1|| ||A_RR|| ||B0^-1||=o_P(1/a_n).
With probability tending1 high rows lack giant edges, so A_HR=C_HR of norm O_P(1). Therefore replacing B^-1 by B0^-1 in A_HR B^-1 A_RH costs o_P(1/a_n), uniformly, not requiring a tight full A norm.

Next (7),(6),(4) give
 ||A_HR A_RH−I_H||=||(C²)_HH−C_HH²−I_H||→0.
For the diagonal multiplier λ B0^-1−I_R with entries D_i/(λ−D_i), coefficients on |D_i|≤ε0 a_n have magnitudes ≤C ε0 for fixed ε0<1/4. On all other rows of R, coefficients bounded by a fixed C_β (even D_i arbitrarily negative). Thus uniformly in λ,
 ||C_HR (λ B0^-1−I_R) C_RH|| ≤ Cε0 ||C||²+C_β||C_{H,R∩B_ε0}||².
Second term tends0 by (7), first made arbitrarily small in probability by ε0↓0 after n→∞. Consequently λ A_HR B0^-1 A_RH→I_H. Combining all terms with (4) yields the effective high block
 E(λ)=D_H−A_HH+A_HR B^-1 A_RH
         =D_H+λ^-1 I_H+o_P(1/a_n),                           (8)
uniform in window. Exactly the classical centering correction +1/a_n survives even though ordinary adjacency edge universality can fail.

By Schur congruence inertia of L−λI equals that of E(λ)−λI and −B in direct sum. The latter strictly negative, so Weyl and (8) squeeze #eigenvalues(L)>λ between #D_i>λ−1/λ±η/a_n for every fixed η>0 with probability tending1, since those thresholds exceed β a_n. Set λ=b_n+x/a_n: λ−1/λ=b'_n+x/a_n+o(1/a_n), λ belongs to window eventually. Diagonal count convergence §4 and vanishing mass of boundary intervals after η↓0 imply eigenvalue and diagonal exceedance counts differ with probability→0 at any fixed list thresholds. This proves upper joint Poisson limit and leading order stats. Repeat for −A (all arguments valid with mirrored signs), and intersect comparison events; diagonal §4 already jointly independent, so both reflected eigenvalue processes and leading extrema converge jointly independent. This proves (T)⇒(ii) and all equivalences.

## 7. Scope

The threshold concerns fixed common atom laws, real symmetric Laplacian D−A, usual normalization and two-sided extremes. If only one extremal law requested, the opposite giant sign might be irrelevant and no corresponding necessity asserted. No exact law at the critical nonzero limit of x^4P/(log x)^2, no classification in heavier regimes beyond failure of coarse norm location, no eigenvector statement, no high-dimensional covariance/sparse inhomogeneous generalizations. The necessity argument is direct two-vertex Rayleigh, not borrowed ordinary Wigner threshold: Laplacian extreme scale diverges and allows larger adjacency entries on matching edges that avoid high-row vertices. Prior finite-fourth conjecture and preceding weak-fourth proof are strictly contained; this is one coherent program. Source credit and comprehensive priority remain provisional; independent audits pending.