# Finite-site extensions of the heavy-tail Szász local limit: exact stationary profile and matrix Wiener inverse

Independently internally audited; same source program, not a separate named conjecture count. Dependency: single-site candidate Szasz-LocallyPerturbed-HeavyTail-Walk-Conjecture2-Exact-Uniform-LocalCentralLimit-StationaryProfile-RankOne-Wiener-Inversion-Review-20261228.md (12790 bytes). This gives homogeneous Fourier estimates and scalar weighted Wiener argument, both repeated where relevant.

## Context and scope

Szász, Random Walks and Lorentz Processes, Entropy 26 (2024), 908, DOI 10.3390/e26110908, §5.2 Definition 9 and Conjecture 2; arXiv:2501.01378v1 §5.2 Definition 12 and Conjecture 12. The exact source model has a single exceptional row. The companion extends the corrected LLT to arbitrary fixed finite exceptional sets and arbitrary finitely supported replacement jump laws, assuming the modified chain is irreducible and aperiodic. (Aperiodicity in fact follows from the unchanged positive 2- and 3-step loops outside the finite exceptional set.) No growing exceptional sets, extended perturbation or deterministic Lorentz result is claimed. Paulin–Szász 2010 global FCLT prior and Oraby–Telcs 2026 recurrence prior fully credited in the parent. The recurrence of the present chain also follows directly from its finite trace. Classical finite-rank resolvent, killed Green identities and Wiener inversion are prior methods, not new machinery. Exact source-ID repository query and indexed article/registry searches, including WRS 2501.01378, found no exact LLT prior, but priority remains provisional.

## Theorem

Let P be symmetric homogeneous walk on Z², p(±m e_i)=C/m³ (m≥1, i=1,2), C=(4ζ(3))^−1. Fix nonempty finite S={s_1,...,s_r}⊂Z². Modify rows at s_i to finitely supported displacement laws q_i and call the resulting irreducible chain Q. Write b_n=√(n log n), g(v)=(2πC)^−1 exp(−|v|²/(2C)), n≥2. With normalized Haar measure on Fourier torus and characteristic functions φ, ψ_i of p,q_i, define
h_i(y)=∫ e^{−ik·(y−s_i)}(ψ_i(k)−φ(k))/(1−φ(k)) dk/(2π)²,
M_ij=δ_ij−h_i(s_j).
Then M is invertible. With w=1ᵀM^−1 as a row vector (1 is the all-ones column), set
π(y)=1+Σ_i w_i h_i(y).
This is strictly positive, bounded, bounded away from zero, Q-invariant, and π(y)→1 at infinity. Its restriction to S is π(s_j)=w_j. The exact uniform local limit holds:
sup_{x,y∈Z²}|b_n² Q^n(x,y)−π(y)g((y−x)/b_n)|→0.

## 1. Homogeneous estimates and rank-r Duhamel

The parent Fourier proof gives d(k)=1−φ(k)=C|k|²log(1/|k|)+O(|k|²) uniformly near zero; |φ|<1 elsewhere, and
sup_z |b_n² p_n(z)−g(z/b_n)|→0,   sup_z p_l(z)≤K/[(1+l)log(2+l)].
The first implies recurrence (Σ_n p_n(0)=∞).
Write H_{i,l}(y)=((q_i−p)*p_l)(y−s_i). As in the parent, |ψ_i−φ|≤O(√d) near zero, so ||H_{i,l}||∞≤K(1+l)^−3/2, and Fourier summation gives Σ_l H_{i,l}(y)=h_i(y) uniformly, with h_i→0 by Riemann–Lebesgue. The same telescope using symmetry of p gives (Id−P)h_i(y)=q_i(y−s_i)−p(y−s_i). Since Q differs only on S,
Q^n(x,y)=p_n(y−x)+Σ_{l=0}^{n−1}Σ_i Q^{n−1−l}(x,s_i)H_{i,l}(y).
Let D(z)=Id−Σ_{l≥0}z^{l+1}H_l, H_l matrix (H_l)_{ij}=H_{i,l}(s_j). This is continuous on closed unit disk and analytic inside, with D(1)=M. Denote by U_P(z),U_Q(z) the r×r matrix of discounted transition probabilities between sites in S. Then U_Q(z)D(z)=U_P(z).

## 2. Recurrence, positive invariant occupation profile and uniform lower bound

Q is recurrent: after exiting S the unmodified recurrent P hits S almost surely; by irreducibility, the finite trace on S (successive strictly positive return times to S, including transitions that stay in S) is irreducible and stochastic. Thus every site in S is visited infinitely often, and every state is recurrent by irreducibility. Both chains are aperiodic by unchanged 2-step and 3-step loops at some site outside S. Let ν be a positive invariant probability of the trace of Q. For τ=S first positive visit after time 0, define
m(y)=Σ_i ν_i E_{s_i} Σ_{j=0}^{τ−1}1{X_j=y}.
Then m(s_i)=ν_i and m is Q-invariant: shifting j by one subtracts initial law ν and adds terminal trace law ν. The exchange uses nonnegative occupation sums, and finiteness below.

For z,y outside S let G_S(z,y) be the homogeneous expected visits to y before hitting S (including time zero). For outside y the occupation law is a finite sum
m(y)=Σ_i ν_i Σ_{z∉S}q_i(z−s_i)G_S(z,y).
For each fixed z outside S, G_S(z,z)<∞ because some finite path hits S before returning to z with positive probability. Also G_S(z,y)=G_S(y,z) by killed path reversal, so G_S(z,y)≤G_S(z,z) by first hitting z and strong Markov property. Since each q_i is finitely supported, m is bounded.

We prove m bounded away from zero using a recurrent potential argument. Fix t=s_1 and define
a(v)=∫ (1−cos(k·v))/(1−φ(k)) dk/(2π)² .
This is finite and nonnegative. For each fixed displacement z, a(y−t)−a(y−z)→0 as |y|→∞: rewrite the difference as real part of the Fourier transform of (1−e^{ik·(z−t)})/d(k), an L¹ function near zero (magnitude O(1/(|k|log(1/|k|)))) and bounded away from zero frequency. Moreover a(v) is unbounded: for v=ne_1, Cesàro averages over n of (1−cos(nk_1)) converge to 1 for almost every k, and Fatou with ∫1/d=∞ shows the averages of a(ne_1) diverge.

For z,y≠t, the one-point killed Green kernel has exact formula
G_{ {t} }(z,y)=a(z−t)+a(y−t)−a(y−z).
To justify, for 0<r<1 write U_r(v)=Σ_j r^j p_j(v). The usual first hit decomposition gives discounted killed kernel U_r(y−z)−U_r(z−t)U_r(y−t)/U_r(0). Let r↑1; U_r(0)→∞ and a_r(v)=U_r(0)−U_r(v)→a(v) by dominated Fourier convergence. Indeed denominator 1−rφ near zero is ≥r d, away from zero uniformly bounded for r close to 1; numerator 1−cos(k·v) locally O(|k|²). The discounted killed kernel increases by monotone convergence, and expanding the algebra gives the displayed identity.

Since S contains t, strong Markov decomposition at first hitting S (including boundary value zero for hit t) yields for z,y∉S
G_S(z,y)=G_{ {t} }(z,y)−E_z G_{ {t} }(X_{τS},y).
Here the homogeneous walk hits S a.s. by recurrence; τS is first hit from outside. The finite-difference limit gives
G_S(z,y)→a(z−t)−E_z a(X_{τS}−t)
as |y|→∞, always nonnegative. Choose a fixed z outside S with a(z−t)>max_{s∈S}a(s−t); such z exists by unboundedness. Irreducibility of Q gives a finite positive-probability path from a site of S to z, and its suffix starting at the last S site s_i visits no S before z. Let its probability be c>0. Since at outside sites Q=P, strong Markov property on this fixed path gives m(y)≥ν_i c G_S(z,y) for every outside y (occupation from arrival at z onward prior τ). This provides a strictly positive lower bound for all sufficiently distant y. For every fixed y, m(y)>0 by invariance and irreducibility (iterate from m(s_i)>0); the finitely many remaining y therefore also have positive lower bound.

## 3. D(z) invertible on the closed disk

For either chain let F(z) be the r×r matrix of discounted first positive hits of S, with entries Σ_{n≥1} z^n Pr_{s_i}(τS=n,X_n=s_j). Since the trace is irreducible and stochastic, its boundary series converge absolutely, F(1) is stochastic irreducible, and inside disk ||F(z)||∞≤|z|<1 (matrix max row sum norm). The matrix renewal relation gives U=(Id−F)^−1. Hence inside disk D=U_Q^−1U_P=(Id−F_Q)(Id−F_P)^−1 and is invertible. For |z|=1,z≠1, Id−F(z) is also invertible: if F(z)v=v for nonzero complex column v, take coordinatewise modulus and maximize. Irreducibility of F(1) forces constant positive modulus across every site and equality in each triangle inequality. In particular z^n v_j=v_i for every first-return transition i→j of positive probability and duration n. Multiply around any concatenation of such transitions returning to i: z^N=1 for every possible return time N to s_i of the original chain, because every such path decomposes into successive S hits. Aperiodicity means the gcd of these N is 1, so z=1, contradiction. Taking radial limits proves invertibility of D on the punctured circle.

At z=1 use the invariant m from §2. Suppose row u∈C^r satisfies u M=0. Define H(y)=Σ_i u_i h_i(y). Then H(s_j)=u_j, and H tends to zero at infinity. It is a signed (or complex) Q-invariant density:
(Id−P)H=Σ_i u_i(q_i(·−s_i)−p(·−s_i)),
which is exactly the extra incoming density of Q over P because H(s_i)=u_i. All incoming sums converge absolutely: H bounded, P convolution, and finitely many changed rows. Define the time reversal R(y,x)=m(x)Q(x,y)/m(y). It is stochastic by invariance, irreducible, and recurrent since R^n(y,y)=Q^n(y,y) by telescoping along paths. Then f=H/m is a bounded R-harmonic function (m bounded away from zero), tending to 0 at infinity. A bounded harmonic function of an irreducible recurrent chain is constant: stop its martingale at hitting any prescribed site, use almost-sure finite hitting and dominated convergence. Apply separately to real/imaginary parts; hence f=0 and u_j=0. Thus M invertible.

## 4. Matrix Wiener inverse and uniformity

Each entry of D has absolutely summable coefficients decaying O((1+j)^−3/2). The matrix on the circle has nonzero determinant, so ordinary scalar Wiener's lemma on det D and finite adjugate yield absolute summability of the inverse matrix coefficients c_j. They have no negative powers by analyticity and continuity up to the circle. Their sum over j≥0 is M^−1. For any submultiplicative matrix norm, the weighted convolution argument in the parent applies without commutativity: for s=3/2, ||r*t||_w≤2^s(||r||_w||t||_1+||r||_1||t||_w), where weighted supremum uses (1+j)^s. Truncate c to c^J, put e=Id−D*c^J with ||e||_1<2^−s, and use c=c^J*Σ_{k≥0}e^{*k}; here Id denotes the identity matrix coefficient at zero. The order is correct since D*c^J=Id−e, so c^J*Σ e^k is a right inverse and D already has a two-sided inverse. The same induction as in scalar case gives ||e^{*k}||_w≤k (2^s)^{k−1}||e||_1^{k−1}||e||_w and weighted convergence. Thus ||c_j||≤K(1+j)^−3/2.

For each initial x take the row U_{P,x}(z)=(Σ_n z^n p_n(s_i−x))_i and similarly U_{Q,x}. Duhamel implies U_{Q,x}D=U_{P,x}. Invert and compare coefficients. For fixed convolution lag j, the finite s_i displacement and b_{n−j}/b_n→1 give uniform x,
b_n² p_{n−j}(s_i−x)=g(x/b_n)+o(1).
For j≤n/2 these scaled kernels are uniformly bounded; j>n/2 contributes at most K n^−3/2 Σ_{l≤n/2}[(1+l)log(2+l)]^−1=o(b_n^−2) before scaling. Therefore
sup_x ||b_n² (Q^n(x,s_i))_i−g(x/b_n)1ᵀM^−1||→0,
and sup_{x,i}Q^n(x,s_i)=O(1/[(1+n)log(2+n)]).

Insert this into original Duhamel, splitting at l≤n/2, controlling its finite-l limit uniformly, using Σ_l||H_l||∞<∞ and bounding remaining terms by O(n^−3/2 loglog n) before scaling. This gives uniformly in x,y
b_n² Q^n(x,y)=g((y−x)/b_n)+g(x/b_n)Σ_i w_i h_i(y)+o(1).
The bounded function Σ_i w_i h_i(y) vanishes at infinity. Gaussian evenness and uniform continuity permit replacing g(x/b_n) by g((y−x)/b_n) in this second term, splitting into |y|≤R and its complement. This proves the theorem.

Finally π(s_j)=1+(w( Id−M))_j=w_j by w M=1ᵀ. The telescoping identity of §1 yields invariance of π. LLT at fixed x,y shows nonnegativity, π(y)→1, and irreducibility then gives strict positivity on all sites. Consequently π bounded and bounded away from zero. It is also the unique invariant density with limit 1: two such densities have difference H vanishing at infinity, and H/m is bounded harmonic for the recurrent reversed chain, hence identically zero. No need to identify the excursion normalization constant for this uniqueness argument.

## Audit priorities

Check recurrence and matrix first-return phases at |z|=1, absence of decaying signed invariant mode at z=1 (via m uniform lower), exact one-point killed Green identity and potential finite differences, orientation of matrix inverse, and all-site uniform convolution. No multiple-site monotonicity of prefactor is asserted.
