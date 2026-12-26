# Exact almost-sure Edgeworth rate for the Gaussian open-chain Jordan–Wigner density of states

Candidate complete rigorous answer to the numerical rate question in J. P. Keating, N. Linden and H. J. Wells, *Spectra and eigenstates of spin chain Hamiltonians*, arXiv:1403.1121v3, §6.4, (6.1)–(6.2), printed p17, in exactly their Gaussian experimental model from the companion *Random matrices and quantum spin chains*, arXiv:1403.1114v2, §5.1, (5.1), Fig. 3, printed p13. The source reports an order 1/n integrated DOS error and leaves whether that rate is correct unresolved. This paper proves the stronger uniform almost-sure asymptotic with an explicit coefficient. No claim for arbitrary deterministic couplings, periodic general nonintegrable Hamiltonians, or many-body spacing statistics.

Priority provisional: conventional direct source/title and author searches for the JW Gaussian DOS convergence rate/Berry–Esseen found both original papers and adjacent quantum CLTs, but no matching quenched uniform Edgeworth theorem. Live repository exact source IDs 1403.1121, 1403.1114 and Jordan-Wigner all returned no matches before freezing; latest live main dc4c74f347015d41b5eef692750f254cfbd6ed71 is Derrida–Retaux, preceding commits unrelated. Standard Jordan–Wigner/free-fermion canonical reduction, Gaussian polar coordinates, Hermitian trace-norm eigenvalue perturbation, Esseen smoothing, and elementary Edgeworth expansion are credited as established mechanisms. The key additional proof below is a uniform mesoscopic nonlattice estimate for a finite-band random one-particle matrix, not a new general smoothing theorem. Mathematical proof candidate pending independent audit; not human-peer-reviewed or Lean-verified.

## 1. Statement

For each n, let all 5n−4 coefficients g_{ab,j}, h_j be independent standard real Gaussian variables, with a,b in {1,2}, 1≤j<n for g, and 1≤j≤n for h. Put C_n=sum g²+sum h² and consider on (C²)^{⊗n}

H_n=C_n^{-1/2} [sum_{j=1}^{n-1} sum_{a,b=1}^2 g_{ab,j} sigma_j^a sigma_{j+1}^b + sum_{j=1}^n h_j sigma_j^3].

Let F_n(x)=2^{-n} # {eigenvalues of H_n at most x}, counted with multiplicity, and denote standard Gaussian cdf and density by Φ and φ. Then, on any common probability space carrying these arrays (no independence across n required), almost surely

sup_{x in R} | n(F_n(x)−Φ(x)) − (11/60)(x³−3x)φ(x) | → 0.    (1)

In particular, sup_x |F_n(x)−Φ(x)|∼ (11/60)n^{-1} sup_x |(x³−3x)φ(x)| almost surely. The constant is strictly positive. At a fixed x with x³−3x nonzero the same leading term holds signed; at the three zeros the leading coefficient vanishes. Thus the rate observed in the original Gaussian simulations is rigorously the exact uniform order.

More precisely, let e_{1,n},...,e_{n,n} be the nonnegative one-particle frequencies defined below, w_{j,n}=e_{j,n}/sqrt(C_n), and a_n=(1/12)sum_j w_{j,n}^4. Then almost surely, for all sufficiently large n,

sup_x | F_n(x)−Φ(x)−a_n (x³−3x)φ(x)| = O(n^{-5/4}).       (2)

The constant 11/60 comes from the local fourth trace, not from a numerical fit.

## 2. Exact free-fermion density

Define Majoranas c_{2j−1}= (prod_{r<j} sigma_r^3) sigma_j^1 and c_{2j}= (prod_{r<j} sigma_r^3) sigma_j^2. They are self-adjoint and satisfy c_u c_v+c_v c_u=2δ_{uv} I. The onsite sigma_j^3 is up to sign i c_{2j−1}c_{2j}, and the four XY nearest-neighbor terms are up to signs the four i c_u c_v with u from cell j, v from cell j+1. This follows by canceling the common prefix of sigma^3's and using the Pauli multiplication rules; the resulting sign and a,b permutation are fixed, so all coefficients after this change are still independent standard Gaussians.

Let G_n be the simple graph of 2n vertices grouped in two-vertex cells, one onsite edge per cell and all four edges between neighboring cells. Define the real skew matrix K with upper triangular entry the signed Gaussian for every edge, zero off the graph, and lower entries its negatives. Let A=iK be Hermitian. Canonical real orthogonal block diagonalization of K gives 2×2 skew blocks with nonnegative e_j and frequencies ±e_j for A. Apply the same orthogonal change to the Majoranas and denote the resulting Majoranas by d_u. The unnormalized Hamiltonian is sum_j e_j i d_{2j−1} d_{2j}, up to changing a sign of a d if needed. The n products are mutually commuting self-adjoint involutions. Their joint eigenspaces indexed by signs have dimension exactly one: the projector 2^{-n}prod_j(I+ε_j i d_{2j−1}d_{2j}) has trace one, because every nonidentity product is traceless. Indeed any nonempty even product of distinct Majoranas anticommutes with one of its factors, and trace is invariant under conjugation by that involution. Thus F_n is exactly the conditional law of sum_j w_j ε_j with independent equiprobable signs ε_j. In particular

Tr(A²)=2C_n,   sum_j w_j²=1,   ψ_n(t)=prod_j cos(t w_j).

This is the standard free-fermion reduction; the task is to bound the CDF of this triangular array far more accurately than a generic Berry–Esseen bound.

## 3. Local trace laws

For every fixed integer k≥1, each diagonal entry (A^{2k})_{vv} depends only on the finitely many edge variables in cells at distance at most 2k from the cell of v. The number of contributing paths and the fourth moments of these entries are bounded uniformly in n,v by constants depending only on k (graph degree≤5 and Gaussian moments). Group the entries by their cell residue modulo 4k+2 and by which vertex of the cell is used. Within each residue class their relevant edge neighborhoods are disjoint, so centered diagonal terms are independent. The fourth moment of each independent centered sum is O(n²): expanding fourth powers leaves only single fourth moments and products of paired second moments. By the triangle inequality in L^4 for the finitely many classes, the fourth moment of the total centered trace is O(n²). Hence for every fixed positive η the probability that its average differs from its expectation by more than η is O_η(n^{-2}). Borel–Cantelli and rational η show that the average minus expectation tends to zero almost surely. All fixed k may be included on a common full probability event.

For k=1, C_n/n→5 almost surely, either by this argument or the same argument directly for independent Gaussian squares. For k=2, every closed walk of length four has mean zero unless every edge occurs an even number of times, by independence and Gaussian sign symmetry. The surviving paths with starting vertex v are v,u,v,u,v (contribution 3 per neighbor), v,u,v,w,v with u≠w (contribution 1 each), and v,u,w,u,v with w≠v (contribution 1 each). The products here are squared absolute values of entries even though A has imaginary entries. Thus the trace expectation is

sum_v [3 d_v + d_v(d_v−1) + sum_{u∼v}(d_u−1)]
= sum_v (2d_v²+d_v).

The interior degree is five and the four end vertices have degree three for n≥2. Consequently Tr(A^4)/(2n)→55 almost surely. The same local moment argument gives Tr(A^6)=O(n) almost surely. Finally Gaussian tail bounds and a union bound over at most 5n variables imply that max edge magnitude is O(sqrt(log n)) almost surely: choose a sufficiently large deterministic multiplier so that the failure probabilities are summable. Row sums imply ||A||≤5 max edge magnitude. Therefore, almost surely,

sum_j w_j^4 = [Tr(A^4)/2]/C_n² ∼ 11/(5n),
sum_j |w_j|^6 = O(n^{-2}),     max_j |w_j|=O(sqrt(log n/n)).   (3)

The argument is valid even if different rows n are arbitrarily coupled.

## 4. Uniform one-particle oscillation estimate

Write Q_n(s)=(2n)^{-1}Tr sin²(s A). We prove that deterministic constants c>0, s_0>0 exist such that almost surely eventually

Q_n(s)≥ c min(s²,1)       for every 0≤s≤n^{3/4}.             (4)

Small s: sin² y≥y²−y^4 for real y. For |y|≥1 this is immediate from the nonpositive right side; for |y|≤1 Taylor's alternating bound for sin gives sin² y≥y²(1−y²/6)²≥y²−y^4. Thus Q_n(s)≥ s² C_n/n−s^4 Tr(A^4)/(2n). The almost-sure trace limits imply the claimed estimate for a sufficiently small fixed s_0>0.

Large s, independent blocks: for now take s≥S (a constant determined below), s≤n^{3/4}. Fix a large constant B and put L=ceil(Bs). Split the n cells into k=floor(n/L) complete contiguous blocks each of L cells, plus one possible remainder. Remove all inter-cell connections between blocks. Let A' denote the resulting block diagonal Hermitian matrix. Its L-cell blocks are independent copies of the same Gaussian model. For n sufficiently large, L≤n/2 and k≥c_B n^{1/4}. Use the trace-norm version of the Hermitian eigenvalue perturbation inequality (the sum of absolute differences between the increasing ordered eigenvalues of A and A' is at most ||A−A'||_1). Each removed edge contributes a rank-two matrix of trace norm 2|g|. Since sin²(sx) is Lipschitz with constant s,

|Q_n(s)−(2n)^{-1}Tr sin²(sA')| ≤ (s/n) sum_{removed edges}|g|.

There are at most 4k removed edges; the Chernoff bound for independent |Gaussian| variables implies their sum is at most D k except on an event of probability ≤exp(−c_D k), with deterministic absolute D large. On that event the displayed error is at most D s/L≤D/B.

Here is a uniform positive lower bound for the mean contribution of one complete L-cell block. There are m=5L−4 normal variables in it. Express their vector as radius R and independent uniform unit direction; R has chi_m law. The matrix of this block equals (R/sqrt(m)) B_L where B_L arises by multiplying the direction by sqrt(m). If Λ denotes a uniformly sampled one of the 2L real eigenvalues of B_L, independently conditional on direction, then EΛ²=m/L≥1. Its fourth moment is at most 55: the Gaussian block's normalized fourth trace expectation is at most 55 by the preceding closed-walk calculation, while independence of R and direction gives a multiplicative factor E R⁴/m²=1+2/m in passing to that expectation. Put a=1/2. By Cauchy–Schwarz,

1−a² ≤ E[Λ² 1{|Λ|≥a}] ≤ sqrt(55 P(|Λ|≥a)),

so P(|Λ|≥a)≥c_0=(1−a²)²/55>0.

The chi_m density on [0,∞) is unimodal with a uniformly bounded supremum for all positive integers m. For m≥2 this follows explicitly by evaluating its maximum at sqrt(m−1) in the density 2^{1−m/2}r^{m−1} exp(−r²/2)/Γ(m/2), and applying the usual two-sided Stirling bound; m=1 is the half-normal density. Extending by zero to R gives bounded variation at most twice that supremum (including the possible endpoint jump). Integration by parts in the Fourier transform then yields

|E exp(iu R/sqrt(m))| ≤ D_1 sqrt(m)/|u|.

On |Λ|≥a, applying this at u=2sΛ shows E_R sin²(sΛ R/sqrt(m))≥1/4 provided s≥D_2 sqrt(m). For L=ceil(Bs), m≤5Bs+5; hence after B is fixed the condition holds for every s≥S sufficiently large. Averaging in direction and eigenvalue, the mean normalized block trace of sin²(sA_block) is at least c_1=c_0/4. This lower bound is absolute and independent of B,S,L.

The k complete blocks have independent normalized traces in [0,1]. Hoeffding's inequality gives that their average is at least c_1/2 except on an event of probability at most exp(−c_2 k). They occupy at least n−L≥n/2 cells; the remainder contributes nonnegatively. Thus their normalized total contribution is at least c_1/4. Choose B large enough that D/B≤c_1/8 and then S large enough for the radial preceding bound. At this fixed s we have proved

P[Q_n(s)<c_1/8] ≤2 exp(−c_3 n^{1/4})   (S≤s≤n^{3/4}).

All constants are uniform in the indicated range, once B and S are fixed.

Intermediate s in [s_0,S]: choose x=π/(2s) in a fixed compact positive interval, and η=π/(8S). Consider interior cells separated from one another by at least three cells. Demand that the onsite upper-triangle Gaussian of such a cell lies within δ of x and that the eight Gaussian coefficients connecting this cell to its two neighbors have absolute value at most δ. These events are independent across the selected cells, and each has probability at least a fixed positive number uniformly in s, because the Gaussian density is strictly positive and x ranges in a compact interval. Take the same normalized two-coordinate vector v_j that would be the +x eigenvector of the ideal onsite block with upper entry ix. Its residual ||(A−xI)v_j||≤D_3 δ, since only this cell and its neighbors contribute. Choose δ small so that D_3 δ≤η/2. Let P be the spectral projection of A for [x−η,x+η]. The spectral theorem gives ||Pv_j||²≥1−||(A−xI)v_j||²/η²≥3/4. The vectors v_j have disjoint supports and are orthonormal, so Tr P≥sum_good ||Pv_j||². A binomial Chernoff bound gives at least c_4 n good cells except with probability exp(−c_5 n). On this interval of eigenvalues, |sλ−π/2|≤sη≤π/8, so sin²(sλ)≥cos²(π/8). Therefore Q_n(s)≥c_6>0 except with probability exp(−c_5 n), uniformly in the fixed intermediate range.

Pass to uniform s: take for each n a deterministic grid in [s_0,n^{3/4}] including endpoints and mesh ≤h for sufficiently small fixed h>0. There are O(n^{3/4}) grid points. At every such point either the intermediate or the large estimate applies with a common positive threshold and a common summable exponential failure bound. Union bound and Borel–Cantelli imply that almost surely eventually all grid points succeed. For interpolation note, for every real s,t,

|Q_n(s)−Q_n(t)| ≤ |s−t|(2n)^{-1}Tr |A| ≤ |s−t| sqrt(C_n/n),

because each function sin²(sλ) is Lipschitz in s with constant |λ| and by Cauchy–Schwarz. The last factor is eventually bounded almost surely. Choose h accordingly, then combine the uniform grid estimate and the small-s trace estimate. This proves (4).

## 5. Fourier estimates and smoothing

Take T_n=n^{5/4}. For |t|≤T_n, s=|t|/sqrt(C_n)≤n^{3/4} eventually (C_n/n→5). The elementary inequality |cos y|≤exp(−sin² y/2) follows from cos² y=1−sin²y and 1−u≤exp(−u). From the paired spectrum of A and (4),

|ψ_n(t)| ≤ exp(−(1/2) sum_j sin²(tw_j))
=exp(−(n/2) Q_n(s))
≤exp[−c' min(t²,n)]        (|t|≤T_n).                      (5)

At low frequencies |t|≤n^{1/16}, (3) implies max_j |tw_j|→0. Taylor expansion with uniform remainder on a fixed neighborhood of zero gives log cos y=−y²/2−y⁴/12+O(y⁶). The cosines are positive for all these arguments eventually. Therefore

log ψ_n(t)=−t²/2−a_n t⁴+O(t⁶ n^{-2}).

Since a_n=O(1/n), both a_n t⁴ and t⁶ n^{-2} are uniformly o(1) on this range. Expanding the last exponential, with constants independent of t once n is sufficiently large, gives

|ψ_n(t)−exp(−t²/2)(1−a_n t⁴)|
 ≤ C exp(−t²/2) n^{-2}(t⁶+t⁸).                             (6)

The signed density g_n(x)=φ(x)[1−a_n H_4(x)], where H_4(x)=x⁴−6x²+3, has total mass one and characteristic function exp(−t²/2)(1−a_n t⁴). Its integrated signed cdf is G_n(x)=Φ(x)+a_n H_3(x)φ(x), where H_3=x³−3x, by differentiating the Hermite Gaussian identity. The sign is important: the Rademacher fourth cumulant is negative and the displayed CDF correction is positive times H_3.

We may apply smoothing to an actual probability distribution: replace g_n by g_n^+=max(g_n,0) normalized to mass one. Because a_n≤C/n, any negative region of g_n lies in |x|≥c n^{1/4} for n sufficiently large. Gaussian tail bounds give a total L^1 error and an error in the first absolute moment at most C exp(−c sqrt(n)) after normalizing. In particular the characteristic functions differ by at most C |t| exp(−c sqrt(n)); this follows by subtracting the constant 1 in exp(itx), as their signed difference has integral zero. The comparison density is bounded uniformly in n.

Apply Esseen's classical smoothing inequality for a distribution F and a continuous probability distribution G with bounded density:

sup_x |F(x)−G(x)| ≤ C ∫_{−T}^T |(hat F(t)−hat G(t))/t|dt + C||G'||_∞/T.

For the normalized positive comparison and T=T_n, the contribution of (6) is O(n^{-2}) upon integration. The intermediate and upper frequencies n^{1/16}≤|t|≤T_n have exponentially small contribution by (5) and the Gaussian characteristic bound; explicitly exp(−c n^{1/8}) times at most a polynomial or logarithmic factor. The change from the signed comparison is at most C T_n exp(−c sqrt(n)) in the integral, likewise negligible. The smoothing remainder is O(T_n^{-1})=O(n^{-5/4}). Finally returning to signed G_n costs only its exponentially small cdf error. This proves (2).

By (3), n a_n→11/60. Boundedness of H_3 φ and (2) now give (1) uniformly.

## 6. Scope and relation to the question

This is a quenched statement for the exact normalized Gaussian ensemble used in the numerical JW DOS study. It gives an explicit first correction to Gaussianity and the exact leading Kolmogorov rate, not only a convergence bound for the average characteristic function. For the original equation's pointwise comparison, it supplies a uniform eventual O(1/n) bound and identifies the coefficient at every x. Independence and continuity of the local coefficients enter the frequency estimate; no conclusion is claimed about every deterministic collection of couplings or the unnormalized/other random ensembles. The separate local spacing questions in the source are not addressed.

References: Keating–Linden–Wells, arXiv:1403.1121v3 and arXiv:1403.1114v2. Classical Esseen smoothing inequality, canonical skew-matrix/Jordan–Wigner reduction, and Hermitian eigenvalue perturbation in trace norm are standard tools (e.g. Petrov, *Sums of Independent Random Variables*, and Bhatia, *Matrix Analysis*). The proof above is self-contained apart from these classical inequalities and elementary probability bounds.