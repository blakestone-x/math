# All-time posterior Gumbel law and exact sign crossover for the bias-corrected Bayesian unit-star Laplacian

**Post-audit status (December 26, 2026):** Two independent cold mathematical/source reviews passed, [independent-audit.md](independent-audit.md) and [energy-audit.md](energy-audit.md). Frozen pre-status SHA-256 a7f8b1daaada81762eff0614ca2cfa296cdd1c2aec3a0084ac2340555ba7d24f. Internal audit complete; no external peer review or first-priority claim. See [priority review](priority-screen.md).

Candidate, 26 December 2026. Source David Aldous, *Spectral gap of Bayesian graph Laplacian*, https://www.stat.berkeley.edu/~aldous/Research/OP/gap_ion.html, asks posterior gap concentration and observation-time scale under all-pairs Poisson observations. For a flat prior the proper posterior is Gamma(count+1, rate t) (source display's normalization issue already discussed in earlier work). We study the same all-pairs star and Gamma pseudocount extension as the December 24 independently audited repository paper *Exact critical-window bias-corrected posterior spectral gap on unit stars*, https://github.com/blakestone-x/math/tree/main/Probability/Aldous-Bayesian-Laplacian-Corrected-Star-Critical-Window-20261224. That paper proves the exact leading critical-time profile and consistency threshold using Ding–Jiang 2010. Those are prior within this research program, not re-claimed. Campbell–Luh–O'Rourke arXiv:2610.09076v1 and the independently audited same-date fixed-law weak-fourth/log-squared threshold proofs are explicitly credited for the diagonal-extreme Schur mechanism. Here the diagonal has additional independent, time-varying compound-Poisson/Gamma fluctuations, with variance potentially much larger than the leaf Wigner term. We establish the all-time sharp law with actual variance and centering, including times where the old fixed-law transfer does not directly apply. A separate concise Schur argument handles arbitrarily small t. Conventional exact source/author-topic and posterior-star Gumbel searches retrieved Aldous source, prior Gaussian Laplacian extremes and existing repository leading-law papers, no exact all-time extension. Current repository gate checked before and after derivation. Research priority provisional; one follow-on in the same Bayesian-star and random-Laplacian programs, not a separate named conjecture count.

## 1. Exact statement

Consider the unit-rate star on n vertices, hub 0 and m=n−1 leaves, n→∞. Independently observe Poisson counts N_i(t) of mean t on spokes and identically zero counts on leaves, at deterministic time t=t_n>0, with no upper or lower rate restriction on this sequence. Given counts, independently assign every pair a posterior Gamma weight X_e of shape N_e(t)+α, rate t+b, with fixed α>0 and b≥0. Let g_t be the smallest positive eigenvalue (gap) of the Laplacian of X_e; the graph is complete and all weights strictly positive almost surely. Define corrected numerator and corrected estimator
 G_n=(t+b)g_t−α n,   g̃_t=G_n/t.
Set
 σ_n²=α m+2t,   v_n=α(m−1)/σ_n²,
 a_m=√(2log m),   b'_m=a_m−(loglog m+log(4π))/(2a_m).
Let G be standard Gumbel, P(G≤x)=exp(−e^{-x}).

**Theorem.** For every deterministic positive time sequence, arbitrarily fast tending to zero or infinity,
 a_m[(t−G_n)/σ_n−b'_m]−v_n ⇒ G.                               (1)
Equivalently the negative fluctuation about t−σ_n(b'_m+v_n/a_m) has scale σ_n/a_m and Gumbel sign. This is an unconditional (observation plus conditional posterior draw) law in the source model, not a quenched conditional-posterior assertion.

In particular for t=O(√(nlog n)), σ_n may be replaced by √(α m) and v_n by 1 at this precision. With b_m=b'_m+1/a_m, if
 t=√(α m)b_m+x√(α m)/a_m+o(√n/a_m),
then G_n/(√(α m)/a_m)⇒x−G, and
 P(g̃_t>0)→exp(−e^{-x}).                                      (2)
Thus the leading critical profile from the older paper resolves into an exact Gumbel-width positivity transition. For t~c n/log n, variation of σ_n from √(α m) shifts the extreme by an additional order-σ/a term; (1) retains that correction. No optimality of a graph estimator or actual posterior uncertainty conditional on a fixed observed dataset is claimed.

## 2. Exact leaf diagonal model and uniform moderate deviations

Rescale weights V_e=(t+b)X_e. All are unconditionally independent. Center leaf-pair weights ζ_ij=V_ij−α, i,j≥1, i≠j; their common law is Gamma(α,1)−α. Center spoke weights ξ_i=V_0i−(t+α). By additivity of the gamma shape and independent Poisson counts, ξ_i has the exact distribution
 ξ_i = Z_i + Σ_{j=1}^{N_i} E_{ij}−t,
 Z_i∼Gamma(α,1)−α, N_i∼Poi(t), E_ij iid Exp(1), all independent.
Thus Eζ=Eξ=0, Varζ=α, Varξ=α+2t. Exact cumulant generating functions on s<1:
 K_ζ(s)=−α log(1−s)−αs,
 K_ξ(s)=K_ζ(s)+t s²/(1−s).                                    (3)
In particular Eξ⁴=3(α+2t)²+6α+24t=O((1+t)²) uniformly in t; this follows the fourth centered cumulant from (3).

Let Lζ be the m×m centered leaf Laplacian with edge weights ζ,. Let
 M=(Lζ+diag(ξ_i))/σ_n = D−A,
 D_i=(Σ_{j≠i}ζ_ij+ξ_i)/σ_n,
 A_ij=ζ_ij/σ_n for i≠j, A_ii=0.
Every D_i has mean zero and variance one because α(m−1)+(α+2t)=σ_n².

For a fixed integer r≥1, the external row sum S=(Σ_{j=1}^{m−r} ζ_j+ξ)/σ_n has log mgf
 c_n(s)=(m−r+1)K_ζ(s/σ_n)+ t(s/σ_n)²/(1−s/σ_n).
For fixed C and |s|≤C a_m, Taylor of (3), including first two derivatives, gives uniformly over all t>0
 c_n(s)=s²/2+O(a_m³/σ_n+a_m²/σ_n²),
 c'_n(s)=s+O(a_m²/σ_n+a_m/σ_n²),
 c''_n(s)=1+O(a_m/σ_n+σ_n^-2).
Constants may depend on α,C,r. Indeed m+t≤C_ασ_n², the variance differs from σ_n² only by α(r−1), and |s|/σ_n≤C a_m/√(α m)=o(1).

Under exponential tilt parameter s=z of the normalized S, it can be decomposed into independent tilted ζ atoms (including Z_i), and independent centered compound-Poisson pieces each of original intensity ≤1, by splitting t into ⌈t⌉ such pieces (if 0<t≤1 one piece). The centered third absolute moments of each unnormalized tilted piece are bounded by a universal constant depending on α for all |z|/σ_n≤1/4: their exact mgfs (3) are uniformly bounded in a neighborhood of tilt parameter, which gives uniform absolute moment bounds using both exponential signs. The sum of normalized third centered absolute moments is O((m+t+1)/σ_n³)=O(1/σ_n). Tilt factorizes across the independent pieces. Berry–Esseen therefore bounds the standardized tilted distribution's Kolmogorov error by O(1/σ_n), uniformly, as variance→1.

For z∈[c a_m,C a_m] with fixed 0<c<C, exact tilt gives
 P(S>z)=e^{c_n(z)−z²} E_z[e^{-z(S−z)}1{S>z}].
The expectation is (1+o(1))/(z√(2π)) uniformly: the bounded-variation test has uniformly bounded variation, so replacing the tilted law by the Gaussian with tilt mean c'_n(z) and variance c''_n(z) costs O(1/σ_n)=o(1/z). In the Gaussian integral substitute y=z(S−z) and use dominated convergence against e^{-y}, since c'_n(z)−z=o(1), c''_n(z)→1, z→∞. The exponent c_n(z)−z²=−z²/2+o(1). Thus
 P(S>z)=(1+o(1))(1−Φ_normal(z)),                             (4)
uniformly in t and z in this range. Applying the same argument to −S yields the mirrored tails. No triangular-array heavy-tail generalization beyond these exact mgfs is asserted.

## 3. Diagonal Poisson law and high-high block

Let u_m(x)=b'_m+x/a_m. For fixed distinct r row labels and signs ε_i, remove the finitely many shared edges and write D_i=U_i+V_i, where the U_i are independently distributed as the S in §2, independent of internal shared edges, and V_i is the normalized internal ζ sum. With probability tending1, all |V_i|≤η_m a_m where η_m→0; however to handle relative rare probabilities we need stronger control.

On the event max_internal |ζ_ij|≤K log m, with fixed K chosen arbitrarily large depending on r, a_m max |V_i|≤C_r a_m log m/σ_n=o(1) deterministically. Conditional relative tails from (4) and Mills ratio are therefore uniform:
 P(ε_i U_i>u_m(x_i)−ε_iV_i | internal)
 =(1+o(1)) m^-1 e^{-x_i}.
The complement has probability O(m^{-K/2}) using E e^{|ζ|/2}<∞. Choose K>2r+4 so its contribution to a probability scaled by m^r vanishes. Hence
 m^r P(ε_i D_i>u_m(x_i) all i)→e^{-Σ_i x_i}.                  (5)
This gives joint independent PPP of the upper and reflected lower diagonal extremes by factorial moments on disjoint bins and upper rays. In particular a_m(max_i (−D_i)−b'_m)⇒G, and the reflected leading fixed order statistics converge jointly. For completeness, mixed factorial moments over disjoint signed bins reduce to (5) by finite differences; opposite signs cannot occupy the same label for n large, higher factorial moments give uniform integrability, and Poisson moments determine the joint convergence. Upper rays as well as compact bins control leading points (no escaping particles).

Fix β∈(1/√2,1); for either sign diagonal select H={i:±D_i>β a_m}. Conditional on ζ_ij, the remaining two diagonal sums are independent with r=2 external distribution. When |ζ_ij|≤K log m, (4) bounds each high probability by m^{-β²+o(1)} uniformly, since ζ_ij/σ_n=o(a_m). On the complement the second absolute moment tail Eζ²1{|ζ|>K log m}=O(m^{-K/4}) by exponential integrability. Taking K sufficiently large,
 E||A_HH||_F²≤(m²/σ_n²)[α m^{-2β²+o(1)}+O(m^{-K/4})]
              =O(m^{1−2β²+o(1)}).
Therefore a_m||A_HH||→0 in probability. This is valid even though H depends on the whole matrix, including ξ.

## 4. Uniform Gram and Schur estimates with time-dependent variance ratio

Write A=(√(α m)/σ_n) C, where C is symmetric zero-diagonal with iid centered ζ_ij/√(α m). The deterministic ratio ≤1. For every deterministic h_m=o(m), h_m≥1,
 ||A||=O_P(1),
 sup_{|S|,|T|≤h_m}||A_{S,T}||→0,
 sup_{|S|≤h_m}||(A²)_SS−v_n I_S||→0.                         (6)
These are the same elementary uniform sparse estimates used in the prior audited Campbell–Luh–O'Rourke Schur proof. We recall a justification to make clear no time-dependent atom theorem is assumed. For centered fixed cutoff K atom matrices, bilinear Hoeffding nets over exp(o(m)) supports give sparse cross norm→0. For fixed unit x on support S, outside-row dot products independent, subGaussian norm O(m^-1/2), variance equal cutoff atom variance/m; summed squared centered products obey Bernstein exp(−c_K m). Union bound over supports/one sphere net and negligible inside block give uniform Gram. Approximate the full C in operator norm as K→∞, by Bai–Yin norm theorem for centered residual fixed atom law (finite fourth moment, here all moments); limiting residual norm is 2 times residual standard deviation→0. The full centered cutoff and residual norms are tight, so Gram errors transfer via ||C²−C_K²||≤||C−C_K||(||C||+||C_K||). This yields Gram identity centered at I; scaling by √(αm)/σ_n gives deterministic coefficient αm/σ_n², differing from v_n by α/σ_n²≤1/m. All statements in (6) follow.

Now consider largest eigenvalue of −M (reflected minimum); this has the same representation with signs negated, O_P norm as in (6) and diagonal extreme law (5). For simplicity denote the sign-reversed diagonal and adjacency again by D,A. For H={D_i>βa_m}, set R=H^c. For each fixed η>0 the set B_η={|D_i|>η a_m} has size≤h_m=ceil(m/√log m) with probability tending1, using EΣD_i²=m and Markov. Thus H and B_η are small data-dependent sets on which (6) holds.

For λ∈[a_m−1,a_m+1], let B=λI_R−D_R+A_RR. It is uniformly positive definite with inverse norm O_P(1/a_m): diagonal entries λ−D_i≥(1−β)a_m−1 and ||A|| tight. Replacing its inverse by (λI_R−D_R)^−1 costs O_P(a_m^-2) in norm, also after sandwiches with A_HR (tight). By (6) and high-high small norm, A_HR A_RH=v_n I_H+o_P(1). The diagonal multiplier λ(λI_R−D_R)^−1−I_R has coefficients bounded by Cη on |D_i|≤η a_m, and by a constant depending β on all remaining rows of R, even D_i arbitrarily negative. Thus its sandwich with A_HR is bounded by Cη||A||²+C_β||A_{H,R∩B_η}||². First take n→∞ using sparse cross norm, then η→0. Uniformly in λ,
 D_H−A_HH+A_HR B^-1 A_RH
   =D_H+(v_n/λ)I_H+o_P(1/a_m).                              (7)
By Schur inertia, counts of eigenvalues of −M above λ squeezed between counts D_i>λ−v_n/λ±δ/a_m with probability tending1 for fixed δ>0, since −B negative and thresholds exceed βa_m. Choose λ=b'_m+(v_n+x)/a_m. As v_n∈[0,1], λ−v_n/λ=b'_m+x/a_m+o(1/a_m) uniformly; (5) and vanishing limiting mass in short intervals imply the necessary count transfer. Consequently
 a_m[-λ_min(M)−b'_m]−v_n ⇒ G.                                (8)
In particular the minimum eigenvalue is negative of order a_m with high probability, and lies in the reflected λ window. This argument proves sharp Gumbel for full leaf matrix despite the arbitrary triangular-array spoke law; it is not direct application of the fixed iid Laplacian theorem.

## 5. Compression to leaf contrasts loses o(σ_n/a_m)

The star acts on leaf contrasts S={x∈R^m:Σ x_i=0}, and we must compress M to S rather than simply drop its smallest eigenvalue. Let e=m^-1/2 (1,...,1). Let y be a unit minimum eigenvector of M, with eigenvalue λ≈−a_m from (8). Use the same signed high block H={−D_i>βa_m}; complement equation and positive inverse as in §4 give ||y_R||≤O_P(1/a_m) because ||A_RH|| tight. The key exact relation is
 M e= (ξ_1,...,ξ_m)/(σ_n√m),
since Lζ e=0. Its norm is O_P(1) uniformly in t by second moments. Moreover ||(Me)_H||→0 in probability: the fourth moment bound from (3) gives (1/m)Σ ξ_i⁴/σ_n⁴=O_P(1), because (1+t)/σ_n² bounded uniformly. Then by Cauchy–Schwarz
 ||(Me)_H||²=Σ_H ξ_i²/(mσ_n²)
 ≤√[(|H|/m)·(Σ_i ξ_i⁴/(mσ_n⁴))]=o_P(1),
using small |H|/m. This avoids any independence assumption between H and ξ.

Hence |<Me,y>|≤||(Me)_H||+||Me||·||y_R||=o_P(1). By symmetry and eigenvector equation, ρ=<e,y>=<Me,y>/λ=o_P(1/a_m). Project y to S, replacing it by (y−ρe)/√(1−ρ²), a valid unit vector with probability tending1. Its Rayleigh quotient exceeds λ by exactly
 ρ²(<e,Me>−λ)/(1−ρ²)=o_P(1/a_m),
because <e,Me>=O_P(1) and λ=O_P(a_m). Ordinary variational restriction gives reverse lower bound λ. Therefore λ_min(P_S M P_S|S)=λ_min(M)+o_P(1/a_m), proving that (8) persists on the contrast subspace. This precise compression is needed at Gumbel scale, not merely coarse Weyl interlacing.

## 6. Hub coupling at every observation time

Use the exact prior paper block decomposition on full n-vertex 1⊥=S⊕Rh, where h has hub coordinate √(m/n) and leaf coordinates −1/√(nm). On S dimension m−1, the corrected numerator matrix is
 B=[D_S, u;uᵀ,a],
 D_S=t I_S+σ_n P_S M P_S|S,
 a=nt+(n/m)Σ_i ξ_i,
 u=−√(n/m) P_S ξ.
Its minimum is G_n, and d_S=λ_min(D_S) obeys
 a_m[(t−d_S)/σ_n−b'_m]−v_n⇒G
by §§4–5. Moreover ||u||²=O_P(n(t+1)) and a=nt+O_P(√{n(t+1)}) by spoke variance, uniformly.

For t≥1, a/(nt)→1 in probability uniformly, since sqrt(n(t+1))/(nt)=O(n^-1/2). From previous displayed law d_S<t with probability tending1 (uniform for any time sequence). Therefore a−d_S≥nt/2 with probability tending1 for n large. The scalar Schur bound d_S−||u||²/(a−d_S)≤G_n≤d_S gives an O_P(1) error, negligible compared with σ_n/a_m→∞. The bound follows by Schur-complement positivity at d_S−δ for δ=||u||²/(a−d_S).

For 0<t≤1, the direct bound on ||u||²/gap is only order n/√(nlog n), which is exactly Gumbel-scale order; a refined independent subspace estimate is required. Let q_n=√(nlog n). From exact spoke mgf (3) with t≤1, max_i|ξ_i|=O_P(log n)=o_P(√n/a_m), by Chernoff at fixed ±1/2 and union bound. Remove the spoke-diagonal block P_S diag ξ P_S from D_S (leave u and a unchanged), perturbing B by o_P(σ_n/a_m). Write C0=tI_S+Lζ|S for the remaining block. Its minimum d₀ agrees with d_S up to same small error and satisfies d₀/q_n→−√(2α) in probability, by (8) or prior leading result.

Choose κ∈(0,√(2α)), and let E be the spectral subspace of C0 for eigenvalues≤−κ q_n. It contains the minimum eigenspace with probability tending1. E depends only on independent leaf ζ (t deterministic), not on spokes. Its dimension obeys E dim E=O(n/log n): for each such eigenvalue, corresponding leaf Lζ eigenvalue has magnitude≥κ q_n, so dim E ≤tr(Lζ²)/(κ² q_n²), and E tr(Lζ²)=2α m(m−1) by direct diagonal/offdiagonal variance sum. Conditional on E, u=−√(n/m)P_S ξ has centered isotropic covariance on S equal (n/m)(α+2t)I_S. Consequently E||P_E u||²≤C E dim E=O(n/log n)=o(n), hence ||P_Eu||²=o_P(n). All constants uniform over 0<t≤1.

Split the removed-diagonal B into E versus E⊥⊕Rh. The second block has minimum≥−κ q_n−O_P(√n), since diagonal C0|E⊥≥−κ q_n and a≥−O_P√n, and hub coupling norm within this block≤||u||=O_P√n. The gap between that block's minimum and d₀ is ≥c q_n with probability tending1. Cross block from E to the second block has norm exactly ||P_Eu||. The same Schur-complement bound for an arbitrary positive-gap second block gives
 d₀−||P_Eu||²/(c q_n) ≤λ_min(B without spoke diagonal)≤d₀
on probability→1 event. To see it, if δ=||cross||²/gap, at λ=d₀−δ first diagonal block≥δI and other block≥(gap+δ)I; Schur sandwich norm≤δ. Thus error o_P(n/q_n)=o_P(σ_n/a_m). Reinsert spoke-diagonal perturbation costing o_P(σ_n/a_m). This proves required small hub error for every t≤1, even t tending to zero arbitrarily fast. Together both regimes prove (1).

## 7. Critical positivity law and scope

For t=O(√(nlog n)), σ_n−√(αm)=O(t/√n)=O(√log n), so a_m(σ_n−√(αm))=O(log n)=o(√n/a_m). Also v_n−1=−(α+2t)/σ_n²=o(1). Thus in (1) centering σ_n(b'_m+v_n/a_m) can be replaced by √(αm)(b'_m+1/a_m) with o(√n/a_m) error, and width equivalently √(αm)/a_m. In the critical window stated in (2), plugging t and using continuous Gumbel law gives G_n/width⇒x−G. Since t>0, g̃_t>0 iff G_n>0, yielding (2). More generally (1) supplies the exact time-dependent marginal distribution in every time regime, with fluctuation scale σ_n/a_m, including t enormous where spoke variability dominates. It does not prove convergence jointly across observation times, which would require specifying a posterior coupling process; nor a conditional-quench law. The existing leading profile and consistency threshold, prior Ding–Jiang and Campbell–Luh–O'Rourke mechanisms, are explicitly credited. No new original-paper solution count, no external verification or novelty claim.
