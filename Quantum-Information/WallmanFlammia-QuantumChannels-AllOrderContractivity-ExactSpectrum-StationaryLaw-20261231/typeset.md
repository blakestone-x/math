# Two-copy contractivity controls all tensor powers of random quantum channels

## Exact spectrum radius, unitary two-designs, and stationary state laws

## Abstract

The tensor contractivity question from Wallman and Flammia's randomized benchmarking paper is extended from two copies to every tensor order. For an arbitrary probability distribution of independent identically distributed, finite-dimensional completely positive trace-preserving channels, let S_r be the average r-fold tensor of the restriction to traceless matrices. We prove that the spectral radius of S_r is at most that of S_2 for every r≥2 and that the one-copy radius is at most its square root. Consequently two-copy contractivity is equivalent to contractivity of every tensor power of order at least two; indeed the largest modulus after removing the scalar eigenvalue from the full r-copy twirl is exactly max(ρ(S_1),ρ(S_2)) for every r≥2. For the conjugates of any fixed nonunitary quantum channel, a unitary two-design suffices for all orders, even though it need not be a design of those higher orders. The exact nontrivial spectral radius for every order r≥2 is max(|f|,u), where f is the depolarizing parameter and u the channel unitarity. The proof exploits the bounded Hilbert–Schmidt norm of arbitrary products of quantum channels, together with their mean-square action on traceless matrices. It also gives a common-noise contraction, uniqueness and exponential Wasserstein convergence of a stationary probability law of the random states, explicit stationary covariance for two-designs, and an approximate-design criterion. The previously established finite exact-design two-copy theorem is credited; the all-orders and arbitrary-channel-law conclusions are the new scope.

## 1. Source and exact objects

J. J. Wallman and S. T. Flammia, *Randomized Benchmarking with Confidence*, New Journal of Physics 16 (2014), 103032, DOI 10.1088/1367-2630/16/10/103032, arXiv:1404.6025v4, https://arxiv.org/pdf/1404.6025v4 . Section VII, Definition 15, defines n-contractivity as having at most one eigenvalue of absolute value one for the full group average of the conjugated n-fold tensor of a channel. Immediately before Proposition 16 the paper asks whether every nonunitary quantum channel is 2-contractive with respect to any unitary 2-design. Its Proposition 16 handles unital channels, and its Theorem 17 uses 2-contractivity to derive an asymptotic randomized-benchmarking variance formula.

The finite exact-design two-copy conjecture is already proved in the public trureturing formal result *Wallman–Flammia unrestricted two-contractivity*, https://www.trureturing.org/research/wf1404/ ; its direct released theorem states the complex full two-copy assertion, including algebraic multiplicities and arbitrary nonunital channels, for finite exact-design subgroups. Its scope assessment explicitly leaves higher tensors n≥3, compact infinite averages, approximate designs, and gate-dependent noise outside that theorem. We credit this prior two-copy result, not claim its first solution. Our results address the higher-order question, and the relevant extensions under precisely stated probabilistic hypotheses.

Let d≥2 and M_d be the complex d-by-d matrices with the Hilbert–Schmidt norm ||X||_2=(Tr X†X)^1/2. A quantum channel is a complex-linear completely positive trace-preserving map Λ:M_d→M_d (CPTP). The real space of Hermitian traceless matrices has dimension D=d²−1; write V for its complexification, the full complex trace-zero subspace. Choose a Hermitian Hilbert–Schmidt orthonormal basis F_0=I/√d,F_1,…,F_D with F_a traceless for a≥1. In this basis every CPTP channel has real matrix
$$\Lambda=\begin{pmatrix}1&0\\ \alpha&A\end{pmatrix}, \tag{1}$$
where the block A acts on V, expressed in the complexification of the real orthonormal traceless basis. This block is sometimes called the unital block even when Λ itself is not unital; it is the restriction to the trace-zero subspace, not a new CPTP map.

Let ν be any Borel probability distribution of CPTP maps on M_d, and let Λ_1,Λ_2,… be independent channels of that law. The channel space is compact in finite dimensions (for example via normalized Choi matrices), so its entries and all moments below are bounded. Define
$$T_r=\mathbb{E}_\nu[\Lambda^{\otimes r}],\qquad S_r=\mathbb{E}_\nu[A^{\otimes r}],\quad r\ge1, \tag{2}$$
with T_r acting on the full complex space M_d^{\otimes r}=M_{d^r}. Here the same sampled channel is used in each of the r tensor factors at one step; independent draws are made at successive time steps. This shared draw is important and not the independent-copy average (EΛ)^{\otimes r}. If ν is the law of conjugates of a fixed Λ by uniform gates in a finite group G, T_r is the Wallman–Flammia group twirl (up to the immaterial choice of inverse convention).

We denote the spectral radius of an operator B by ρ(B). A tensor average T_r is called r-contractive here in the source's sense: exactly one eigenvalue of modulus one, counted with algebraic multiplicity (the map is trace preserving, so 1 is always an eigenvalue). No assertion about a full-rank fixed point or strict positivity of all outputs is included.

**Theorem A (all-order principle for arbitrary channel laws).** In the above setting,
$$\rho(S_r)\le\rho(S_2)\quad(r\ge2),\qquad \rho(S_1)\le\sqrt{\rho(S_2)}. \tag{3}$$
For every r≥2 the largest absolute value of the eigenvalues of T_r after removing one copy of the scalar eigenvalue 1 is
$$\max\{\rho(S_1),\rho(S_2)\}. \tag{4}$$
In particular, T_2 is 2-contractive if and only if ρ(S_2)<1, and if and only if T_r is r-contractive for every r≥2. Equivalently contractivity of any one order r≥2 implies that of every such order. No design assumption is needed.

**Theorem B (exact two-design rates for all tensor orders).** Let Λ be a fixed CPTP map and U a random unitary distributed according to any probability exact unitary two-design, not necessarily a group or a finite ensemble. Let $\Lambda_U=\mathcal{U}^\dagger\Lambda\mathcal{U}$, where $\mathcal{U}(X)=UXU^\dagger$. Take ν to be the law of Λ_U. Define the usual depolarizing parameter f and unitarity u by
$$f=\frac{\operatorname{Tr}A}{D},\qquad u=\frac{\operatorname{Tr}(A^\dagger A)}{D}. \tag{5}$$
Then S_1=fI_V and ρ(S_2)=u. For every r≥2 the exact largest modulus after removing the scalar eigenvalue 1 from T_r is
$$\max\{|f|,u\}.$$
Consequently, for every r≥2, T_r is r-contractive if and only if Λ is nonunitary. If it is nonunitary this number is strictly less than one. More quantitatively, for all r≥2 and every integer m≥1,
$$\|S_r^m\|_{2\to2}\le d^{(r-2)/2} D\,u^m. \tag{6}$$
Contractivity at arbitrary order does not require a design of that order. A two-design for the same conjugated channel law suffices.

The basic unitarity facts (5), including 0≤u≤1 with equality u=1 if and only if Λ is unitary, are prior, see J. Wallman, C. Granade, R. Harper, S. T. Flammia, *Estimating the Coherence of Noise*, New Journal of Physics 17 (2015), 113020, arXiv:1503.07865v4, https://arxiv.org/pdf/1503.07865v4 , Theorem 1 and Propositions 7,9. We give an elementary verification of the needed strictness.

## 2. Uniform norm control of products of channels

Every CPTP map Γ contracts the trace norm on all complex matrices, not merely on Hermitian matrices. For completeness, its Hilbert–Schmidt adjoint is a unital completely positive map. Using Kraus operators K_j for Γ, trace preservation gives ∑_j K_j†K_j=I, so the map Wv=∑_j K_j v⊗e_j is an isometry and
$$\Gamma^\dagger(Y)=W^\dagger(Y\otimes I)W.$$
Thus ||Γ†(Y)||_∞≤||Y||_∞ for every complex Y. By operator-norm/trace-norm duality under the Hilbert–Schmidt pairing,
$$\|\Gamma(X)\|_1\le\|X\|_1.$$
The composition of finitely many CPTP channels is CPTP, and finite-dimensional matrix norms satisfy ||X||_2≤||X||_1≤√d||X||_2. Therefore for any sequence of channels Γ_1,…,Γ_m, the full product and its trace-zero restriction both satisfy
$$\|\Gamma_m\cdots\Gamma_1\|_{2\to2}\le\sqrt d,\qquad
\|A_m\cdots A_1\|_{2\to2}\le\sqrt d. \tag{7}$$
This bound is independent of the length m. It does not assert Hilbert–Schmidt contraction of each nonunital channel with constant 1, which can fail. The bound is valid on V with the full complex operator norm.

## 3. Why two-copy contractivity implies every higher order

Set $P_m=A_m\cdots A_1$, using independent identically distributed draws. Tensor products respect multiplication and independence of the draws gives
$$\mathbb{E}[P_m^{\otimes r}]=S_r^m. \tag{8}$$
In the chosen Hermitian basis all A_i and P_m have real entries. Set
$$\omega=\sum_{a=1}^D e_a\otimes e_a\in V^{\otimes2},$$
where e_a are the orthonormal coordinate basis vectors, so ||ω||²=D. Its pairing with the tensor square of any real operator P is
$$\langle\omega,P^{\otimes2}\omega\rangle=\sum_{a,b}P_{ab}^2=\|P\|_F^2. \tag{9}$$
The equality is justified by the real matrix entries; on a complex coordinate system one would use the corresponding conjugate tensor. Equations (8)–(9) imply
$$\mathbb{E}\|P_m\|_F^2=\langle\omega,S_2^m\omega\rangle\le D\|S_2^m\|_{2\to2}. \tag{10}$$
For r≥2, use (7), multiplicativity of the Euclidean operator norm under tensor products, and Jensen's norm inequality for the average in (8):
$$\begin{aligned}
\|S_r^m\|_{2\to2}
&\le\mathbb{E}\|P_m\|_{2\to2}^{\,r}\\
&\le d^{(r-2)/2}\mathbb{E}\|P_m\|_{2\to2}^2\\
&\le d^{(r-2)/2}\mathbb{E}\|P_m\|_F^2
\le d^{(r-2)/2}D\|S_2^m\|_{2\to2}.
\end{aligned} \tag{11}$$
Similarly for r=1, Cauchy–Schwarz gives
$$\|S_1^m\|_{2\to2}\le \big(D\|S_2^m\|_{2\to2}\big)^{1/2}. \tag{12}$$
Taking mth roots and using the usual finite-dimensional spectral-radius formula proves (3). Every S_r has spectral radius at most one independently of (3): by (7)–(8), ||S_r^m||≤d^{r/2} for every m.

We now pass from the trace-zero sectors to the full tensor averages. Decompose M_d^{\otimes r} as the direct sum of 2^r sectors specifying in each tensor factor either K F_0 (here K=C) or V. A sector indexed by J⊂{1,…,r} has V on factors in J and the trace coordinate elsewhere. Under any given Λ^{\otimes r}, formula (1) maps that sector into the sum of sectors indexed by supersets of J, since V is invariant and F_0 may acquire a V component. Order sectors by |J|; the matrix is block triangular. Its diagonal block on J with |J|=s is A^{\otimes s}, up to the fixed tensor-coordinate identification, because each of the other factors has scalar diagonal entry 1. Averaging preserves the triangular structure, and the diagonal blocks of T_r are thus S_s, each occurring binom(r,s) times, where S_0=[1]. Its characteristic polynomial is the product of the characteristic polynomials of these blocks, preserving algebraic multiplicities. In particular the scalar block contributes exactly one copy of the root 1.

For r≥2 both S_1 and S_2 occur, and all remaining sectors have spectral radius at most ρ(S_2) by (3). This proves (4). If ρ(S_2)<1 then (3) forces all nontrivial diagonal blocks strictly inside the unit circle; if ρ(S_2)=1 then its occurrence contributes at least one further peripheral root. This proves all the equivalences in Theorem A.

## 4. Exact two-designs: the spectral radius is precisely max(|f|,u)

A probability exact unitary two-design here means that its degree-(s,s) balanced unitary matrix moments for s=1,2 match Haar probability on U(d). This is the usual probability-ensemble version of a two-design, and the degree-one identity also follows from degree two by contraction using U†U=I.

In the traceless Hermitian basis the conjugation $\mathcal{U}$ acts by a real orthogonal matrix R_U on V. Its entries are degree-(1,1) polynomials in the entries of U and their conjugates, and the traceless block of Λ_U is $A_U=R_U^\dagger A R_U$. Because U(d) acts irreducibly on the complex traceless matrices by conjugation, its Haar conjugation average of any operator B on V is (Tr B/D)I. The irreducibility follows, for example, because a complex subspace invariant under all unitary conjugations is invariant under commutators with all Hermitian matrices (differentiate one-parameter unitary subgroups), hence with all complex matrices, so is a Lie ideal of sl_d(C), which is simple for d≥2. Schur's lemma then gives the scalar Haar average and taking trace fixes it.

The entries of R_U† B R_U have degree-(2,2) in U. The exact two-design therefore implements this averaging identity for every B on V. In particular,
$$\mathbb{E} A_U=fI,\qquad
\mathbb{E} A_U^\dagger A_U=uI,\qquad
\mathbb{E} A_U A_U^\dagger=uI. \tag{13}$$
The last two use orthogonality of R_U and cyclic trace. They do not require Λ to be unital.

For independent conjugates, condition on the previous draws in the product P_m. Then
$$\mathbb{E}[\|P_m v\|_2^2\mid P_{m-1}]
=\langle P_{m-1}v,\ (\mathbb{E} A_U^\dagger A_U)P_{m-1}v\rangle
=u\|P_{m-1}v\|_2^2$$
for every v∈V. Thus
$$\mathbb{E}\|P_m v\|_2^2=u^m\|v\|_2^2,\qquad
\mathbb{E}\|P_m\|_F^2=D u^m. \tag{14}$$
The first equality is valid for full complex v as well. Substitution into the argument of (11) yields (6); hence ρ(S_2)≤u. Conversely observe, using real matrices in the Hermitian basis, that (A_U⊗A_U)ω is the vectorization of A_U A_U^T. The third equality in (13) gives
$$S_2\omega=u\omega. \tag{15}$$
Thus ρ(S_2)=u, including u=0. Since S_1=fI, formula (4) is now the claimed exact spectral radius. Cauchy–Schwarz applied to the trace in (5) shows |f|≤√u.

### 4.1. Strictness of unitarity for every nonunitary CPTP map

This is an established property of channel unitarity (Wallman–Granade–Harper–Flammia, Proposition 7); the following elementary calculation also verifies it with our normalization. Define the normalized Choi matrix
$$J(\Lambda)=d^{-1}\sum_{i,j=1}^d E_{ij}\otimes \Lambda(E_{ij}).$$
It is positive semidefinite with trace one. In the matrix-unit Hilbert–Schmidt basis of M_d,
$$\|\Lambda\|_F^2=\sum_{i,j}\|\Lambda(E_{ij})\|_2^2=d^2\operatorname{Tr}(J(\Lambda)^\dagger J(\Lambda))\le d^2.$$
This is the Choi-purity identity of the cited Proposition 9. In the Hermitian basis (1) the same squared Frobenius norm is
$$d^2\operatorname{Tr}J(\Lambda)^2
=1+\|\alpha\|^2+\|A\|_F^2.
$$
Consequently D u=||A||_F²≤d²−1=D. Equality requires the Choi matrix to be pure and α=0. A pure Choi matrix corresponds to a single Kraus operator K (for example by taking the vectorization of its rank-one generator). Trace preservation gives K†K=I; as input and output dimensions both equal d, K is unitary. Conversely a unitary channel has A orthogonal and u=1. Therefore u<1 for every nonunitary Λ and |f|<1 as well. For a unitary channel S_2 has the eigenvalue u=1 in (15), so for every r≥2 there is a unit-circle root in addition to the scalar root. This proves Theorem B and its converse.

## 5. Stationary random state laws and Wasserstein mixing

The preceding result concerns the spectra of linear maps on tensor copies. It also identifies a nonlinear probabilistic stationary law for the random iteration. Let $\mathcal{D}_d$ be the compact set of density matrices, with metric ||ρ−σ||_2. A probability law ν of CPTP maps defines an iid Markov iteration
$$X_{m+1}=\Lambda_{m+1}(X_m).$$
Each state stays in $\mathcal{D}_d$. Denote its distribution transition operator by $\mathcal{P}$. For probability laws of states write W_2 for the ordinary 2-Wasserstein distance using the squared Hilbert–Schmidt transportation cost.

**Theorem C.** For an arbitrary channel law of Theorem A with ρ(S_2)<1, the state Markov chain admits a unique invariant probability law π, and all initial laws converge to it geometrically in W_2. For all η with ρ(S_2)<η<1 there is C_η<∞ such that
$$W_2(\mathcal{P}^m\mu,\mathcal{P}^m\mu')\le C_\eta\,\eta^{m/2}W_2(\mu,\mu'). \tag{16}$$
For an exact two-design law of Theorem B with nonunitary Λ the stronger direct bound is
$$W_2(\mathcal{P}^m\mu,\mathcal{P}^m\mu')\le u^{m/2}W_2(\mu,\mu') \tag{17}$$
with no prefactor. This is an upper bound, not an assertion that the optimal Wasserstein contraction coefficient equals √u for every Λ. Under common random channels the exact mean-square identity (14) holds for every difference of deterministic initial states, and also conditional on random initial states independent of the channel sequence.

Proof. Couple X_0,Y_0 with any joint law having marginals μ,μ' independently of the sampled channels, and use the same sequence of channels for both evolutions. Then X_m−Y_m=P_m(X_0−Y_0) in the trace-zero coordinates. By (10) and finite-dimensional spectral theory, for every η>ρ(S_2), ||S_2^m||≤$K_\eta\eta^m$ for all m≥1, with finite $K_\eta$ (also when the radius is zero). Hence E||X_m−Y_m||²≤D $K_\eta\eta^m$ E||X_0−Y_0||². Taking the infimum over initial couplings gives (16). For the exact design, use the equality (14) instead to obtain (17).

Choose a positive integer s large enough that the coefficient in (16) is less than 1. The space of probabilities on the compact metric space $\mathcal{D}_d$ with W_2 is complete. The map $\mathcal{P}^s$ is a contraction on that space, so the Banach fixed-point theorem gives a unique invariant law π for that step-s transition. Because $\mathcal{P}$ commutes with $\mathcal{P}^s$, the law $\mathcal{P}\pi$ is also fixed by $\mathcal{P}^s$, hence equals π. Any one-step invariant law would be fixed by $\mathcal{P}^s$ and thus coincides with π. Finally (16) applied with μ'=π gives geometric convergence of every initial law. This common-noise argument is a standard iterated-random-function contraction mechanism; the special contribution is that the second tensor radius, or exactly the channel unitarity for a two-design, supplies the contraction parameter for arbitrary nonunital CPTP maps.

For each r≥1, define the stationary state moment
$$R_r=\int_{\mathcal{D}_d}\rho^{\otimes r}\,d\pi(\rho). \tag{18}$$
It is a density matrix on the r-fold tensor Hilbert space. Invariance of π and the iid channel rule give T_r(R_r)=R_r. Theorem A (and (3) for r=1) shows that the eigenvalue 1 of T_r is algebraically simple, and all other eigenvalues have modulus strictly less than one. Hence R_r is its unique fixed trace-one matrix and, on the full complex operator space,
$$T_r^m(X)\longrightarrow \operatorname{Tr}(X) R_r.$$
The convergence is in any finite-dimensional norm and is exponential for every fixed r, with any exponent above the nontrivial spectral radius; possible polynomial Jordan factors do not affect this spectral exponent. For exact designs the nontrivial radius is precisely that of Theorem B. By compactness and the separation of density matrices by their coordinate polynomials, the full sequence of moments R_r determines π uniquely (ordinary real polynomial approximation also suffices). Moreover tensor-coordinate expectations of each fixed degree converge under (16) by bounded Lipschitz continuity on the compact state set. Thus finite two-copy contractivity suffices for a full sequence of stationary tensor moments, not merely variance.

### 5.1. Explicit stationary mean and covariance for an exact two-design

Let the fixed channel translation in traceless state coordinates be
$$b=\Lambda(I/d)-I/d\in V_{\mathbb{R}}.$$
If the centered coordinate of a state is x=ρ−I/d, then Λ_U acts by x↦A_U x+b_U, with b_U=R_U^\dagger b. The real Hermitian coordinates are used for covariance. By irreducibility and the first and second moments of the design,
$$\mathbb{E} b_U=0,\qquad
\mathbb{E} b_U b_U^T=\frac{\|b\|_2^2}{D} I.$$
Let x have the stationary law. Its mean m satisfies m=fm, so m=0 because |f|<1. Its covariance C satisfies
$$C=\mathbb{E}[A_U C A_U^T]+\frac{\|b\|_2^2}{D} I,$$
where mixed terms vanish by independence of x and the new draw and the zero mean of x. The homogeneous linear map on matrices is represented by S_2 and has spectral radius u<1. The unique solution is therefore
$$C=\frac{\|b\|_2^2}{D(1-u)}I, \tag{19}$$
since E A_U A_U^T=uI. For any Hermitian observable H, writing H_0=H−Tr(H)I/d this yields
$$\mathbb{E}_\pi\rho=I/d,\qquad
\operatorname{Var}_\pi(\operatorname{Tr}(H\rho))
=\frac{\|b\|_2^2}{D(1-u)}\|H_0\|_2^2,\qquad
\mathbb{E}_\pi\operatorname{Tr}\rho^2=\frac1d+\frac{\|b\|_2^2}{1-u}.$$
These stationary covariance formulas are directly related to the original Wallman–Flammia asymptotic-variance conclusion (Theorem 17); we credit that antecedent and do not claim first discovery of the two-copy variance coefficient. The current extension is the state-law interpretation and all-order stationarity and mixing. For an exact finite two-design, the stationary probability law need not itself be unitarily invariant in all higher moments. For example a pure-state replacement channel has u=0, and under a finite two-design conjugation its stationary state law is supported on the finitely many rotated replacement states rather than the Haar orbit measure. The exact spectral-radius assertion is nevertheless uniform over tensor order. No claim is made that all the higher tensor averages themselves equal Haar twirls.

## 6. Approximate designs and broader iid noise distributions

A concrete sufficient criterion for any probability law ν of CPTP channels is
$$\kappa=\|\mathbb{E} A^\dagger A\|_{2\to2}<1. \tag{20}$$
Indeed E||P_m v||²≤κ^m||v||² follows by conditional expectation. Repeating (11)–(12) yields ρ(S_r)≤κ for r≥2, ρ(S_1)≤√κ, and every order is contractive. The argument of Theorem C gives the direct bound $W_2(\mathcal{P}^m\mu,\mathcal{P}^m\mu')\le\kappa^{m/2}W_2(\mu,\mu')$.

For a fixed Λ and an arbitrary probability distribution μ of its unitary conjugates, define the relevant adjoint-twirl defect
$$\delta=\sup_{\|B\|_{2\to2}\le1}
\left\|\mathbb{E}_{\mu}R_U^\dagger B R_U-\frac{\operatorname{Tr}B}{D}I\right\|_{2\to2}.$$
This is a concrete operator-norm defect on End(V), controlled by sufficiently accurate approximation of the balanced unitary second moment. We do not identify it with a differently normalized standard diamond-norm design error. Since ||A||²≤d by (7), the triangle inequality gives
$$\kappa\le u+\delta\|A\|_{2\to2}^2\le u+d\delta.$$
Thus every μ satisfying δ<(1−u)/d yields the full all-orders conclusion and state-law mixing. The exact design case corresponds to δ=0. This is a sufficient channel-dependent robust bound, not a claim that every approximate design works or that a uniform spectral gap exists near unitary channels.

Theorem A is stronger than criterion (20): it requires only spectral stability of the shared two-copy traceless tensor average, permitting cases where its single-step mean-square Gram matrix is not contractive. It applies equally to iid gates with channel-dependent noise, provided the resulting channel at each step has the same probability law ν and is drawn independently of previous steps. It does not assume arbitrary gate-dependent benchmarking sequences reduce to an iid iteration, nor cover temporally correlated noise without additional hypotheses.

## 7. Prior work and scope

The definition of n-contractivity, the unital two-design result, and the asymptotic variance calculation are from Wallman–Flammia (2014). The all-channel finite exact two-copy theorem is credited to the released trureturing formal result above; its scope table directly excludes higher tensor orders and compact/approximate designs. Channel unitarity and its strictness and Choi-purity relation are due to Wallman–Granade–Harper–Flammia (2015). The general Banach/Wasserstein contractive-iteration argument and trace norm contractivity of CPTP maps are classical; the paper does not claim novelty for them individually. The newly derived all-order comparison uses independence at successive draws and the uniform norm bound for arbitrary channel products, giving exact spectral-radius saturation by the two lowest nontrivial sectors for every higher order. In particular no assumption of a higher unitary design enters the higher tensor conclusion.

Current and historical source-specific searches through December 31, 2026, including the primary 2014 and 2015 sources, actual trureturing scope table, own repository and raw WRS/AIRR exact checks, did not identify a matching all-order theorem or exact rate in the stated arbitrary iid-channel-law scope. Related general random quantum channel iteration and stationary-measure literature is distinct from the explicit two-copy-to-all-order spectral identity; the general random-map contraction mechanism is credited. No claim is made about a first two-copy proof, a channel-independent gap, arbitrary non-iid noise, or exact higher-order Haar equality.
