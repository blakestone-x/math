# Genuine continuous-time approximation of Markov density arrays, and exact attainability of invisible trace spectra

Blake Stone — January 1, 2027

## Abstract

We supply a continuous-time converse construction for Towsner's normalized reversible Markov density-limit framework. Every pseudofinite kernel model, and every density array satisfying the literal integrable identities of Definition 2.15, is approximable by irreducible finite reversible continuous-time chains with exact trace normalization at time one. This is the conclusion of Towsner's Theorem 3.5; the new proof replaces its invalid inference that the logarithm of a positive definite stochastic matrix is a Markov generator. Quantized bounded form-core functions give genuine Markov generators and simultaneously control the entire positive-time heat trace. Moreover, every nonnegative invisible spectral defect allowed by the earlier spectral extraction theorem is attainable, independently of the visible kernel model, by rare states. We also distinguish the literal moment axiom on the diagonal in Definition 2.15 from its natural conditional version: a pseudofinite kernel can have finite positive-time trace but a nonintegrable signed polynomial in that definition.

## 1. Formulation and source scope

The primary source is H. Towsner, *Limits of sequences of Markov chains*, Electronic Journal of Probability 20 (2015), paper 77, DOI [10.1214/EJP.v20-4188](https://doi.org/10.1214/EJP.v20-4188), [arXiv:1404.3815v3](https://arxiv.org/abs/1404.3815v3). Definition 2.1 prescribes genuine continuous-time generators, with nonnegative off-diagonal rates; Definition 2.6 defines pseudofinite kernels, Definition 2.15 the abstract density arrays, and Theorem 3.5 states the converse approximation. The conclusion claimed by that theorem is not new. Below we repair the generator construction, prove trace convergence rather than just convergence of sampled entries, and give an independent exact converse for invisible trace defects.

Write a reversible transition density on a probability space (X,μ) as k_t(x,y), t>0, acting by P_t f(x)=∫k_t(x,y)f(y)dμ(y). It is symmetric, nonnegative, has row integrals one, satisfies the Chapman–Kolmogorov identity, including the separately specified diagonal, and has finite trace g(t)=∫k_t(x,x)dμ(x). We assume the positive-time L² continuity in the source. The natural diagonal convention is

\[
 k_t(x,x)=\int k_{t/2}(x,y)^2\,d\mu(y).
\tag{1}
\]

In a finite model of stationary law π, the transition density is P_t(i,j)/π_j and the heat trace is the ordinary matrix trace. Its sample array is the family k_t(U_i,U_j) with iid μ-distributed U_i, including (1) on the diagonal. For a nonatomic model the separately specified diagonal cannot be inferred from the product-measure equivalence class without (1).

**Theorem 1 (continuous-time converse).** Every such model with g(1)=2 has a sequence of finite reversible irreducible genuine continuous-time chains, with heat traces G_N(1)=2 exactly, for which the finite sampled arrays converge in law, and the heat traces converge locally uniformly on (0,∞) to g. The array convergence holds jointly on each finite set of sampled indices in the topology of uniform convergence on compact positive-time intervals. The same theorem holds for the abstract density arrays of Definition 2.15 when its signed expectations are interpreted as finite Lebesgue expectations; the compact-time assertion is then for their continuous modification.

**Theorem 2 (exact invisible spectra).** Let k be a kernel model as above but not necessarily normalized, and let (b_j) be any finite or countable multiset of nonnegative real rates with H(t)=Σ_j exp(−tb_j)<∞ for every t>0. If g(1)+H(1)=2, there are finite genuine irreducible reversible chains, normalized exactly at time one, whose sampled arrays converge to those of k and whose traces converge locally uniformly to g+H. The empty multiset is allowed. In particular zero-rate invisible modes are allowed, even though every approximating finite chain is irreducible.

Combined with the previous spectral-extraction theorem in [S], Theorem 2 characterizes the possible invisible trace losses in the joint array/trace limit framework of that theorem: each loss relative to the positive-time visible spectrum is a nonnegative counting multiset of rates, with finite heat trace at every positive time, and every such loss is achievable. We do not assert uniqueness of a Feller representation or of a topology on a kernel model.

## 2. Two issues in the literal source formulation

The construction in the proof of Theorem 3.5 samples a positive definite kernel matrix, row normalizes, and takes its logarithm to obtain a continuous-time generator (arXiv v3, pp. 18–20). Positive definite stochastic matrices need not be embeddable, even in the reversible class. The failure can occur after restricting a genuine heat kernel.

Take a symmetric continuous-time random walk on the four-vertex path 0–1–2–3, with unit rates on each edge. Let P_t=e^{tQ}, restrict to {0,1,3}, and row normalize to a stochastic matrix S_t. The principal matrix is symmetric positive definite. Row normalization makes S_t diagonally similar to a positive definite symmetric matrix, hence its real principal logarithm exists. Put M=S_t−I. As t↓0, the Taylor series of the four-state semigroup and the row normalizers (which tend to one) give

\[
 M_{03}=t^3/6+O(t^4),\quad M_{01}=t+O(t^2),\quad
 M_{13}=t^2/2+O(t^3).
\]

All diagonal entries of M are O(t); each off-diagonal entry is O(t^{|i-j|}). Consequently (M²)_{03}=t³/2+O(t⁴), and the sum of all terms of degree at least three in log(I+M) at (0,3) is O(t⁴): any walk of at least three factors joining these endpoints either has a diagonal step or extra off-diagonal backtracking, and has total order at least four. The series tail beyond degree three is bounded by O(||M||⁴). Therefore

\[
 (\log S_t)_{03}=-t^3/12+O(t^4)<0.
\tag{2}
\]

The example concerns the inference for restricted heat matrices, not the exact normalized sampling instance in that proof. The invalid inference is replaced here by a forward-step generator, without taking any logarithm.

There is also a distinction between the literal signed diagonal moment in Definition 2.15 and a conditional Chapman–Kolmogorov identity. In Section 7 we construct a normalized pseudofinite model satisfying the finite trace assumption but for which that signed diagonal expression has both positive and negative infinite integrals. This matters when invoking Theorem 2.16 literally. The approximation theorem below applies to every kernel model itself, without any extra diagonal second moment, and to every abstract density array satisfying the literal integrable identities.

## 3. Representation and effective state space

We give the representation argument explicitly, because the approximation construction needs an actual Markov kernel, not merely an exchangeable array. For the moment restrict the time indices to the positive rationals. A dissociated jointly exchangeable marked array admits the usual vertex/pair-variable representation: on a standard probability space there are iid uniform vertex labels U_i and independent iid pair labels U_{ij}=U_{ji}, independent of the vertices. Off the diagonal the time-vector is f(U_i,U_j,U_{ij}); on the diagonal it is a vertex function g(U_i). This is the dissociated Aldous–Hoover representation, with the countable time vector as the mark. Symmetry allows the off-diagonal functions to be symmetric in the first two arguments, almost everywhere at each rational time. See [AH] for the representation. The finite moment identities in Definition 2.15 eliminate the pair randomness.

Indeed, conditional on U_0=u, the nonnegative random variables B=X_{01}(t), C=X_{02}(t) are iid. The source stochasticity identity has the form E(2B−BC)=1. The conditional mean m is finite almost surely: on a conditional fiber with m=∞ the event C>3 has positive probability and B(C−2) on that event has infinite integral; the negative part of the prescribed integrable expression would then be infinite. After conditioning the identity reads E(2m−m²)=1, or E(m−1)²=0. Thus every row has mean one.

For the off-diagonal Chapman–Kolmogorov moment put A=X_{01}(s+t), B=X_{02}(s)X_{21}(t), C=X_{03}(s)X_{31}(t). Conditional on the labels of both endpoints and their common pair variable, A is fixed and B,C are iid nonnegative. The identity is E(A²−2AB+BC)=0. Again their conditional mean m must be finite almost surely: if m=∞, conditionally C>2A+1 has positive probability, and the positive part of A²+B(C−2A) has infinite integral. Consequently the conditional expectation is (A−m)², and A=m almost surely. But m depends only on the two endpoint vertex labels. Taking s=t=q/2 proves that at every rational time q the function f_q can be replaced by a deterministic symmetric two-vertex kernel k_q. The same computation for arbitrary rational s,t now gives the usual composition law.

For the diagonal identity condition on U_0, with A=X_{00}(s+t), B=X_{02}(s)X_{20}(t), C=X_{03}(s)X_{30}(t). The identical finite-mean argument gives its conditional Chapman–Kolmogorov identity. In particular X_{00}(2s)=∫k_s(U_0,v)²dμ(v). Its finite expectation implies k_s∈L²(μ⊗μ).

The rational-time operators P_q are therefore commuting compact selfadjoint positive-semidefinite contractions (positivity in the spectral sense follows from P_q=P_{q/2}²). They preserve constants and positivity of functions. Put H=closure of the range of P_1. Its orthogonal complement is the common kernel of all P_q: for p/q>0, P_{p/q}^q=P_1^p, and positive operators have the same kernel as their positive integer powers. On H the spectral calculus uniquely determines all rational-time operators from P_1: writing its strictly positive eigenvalues as exp(−α_j), α_j≥0, the action on the corresponding eigenspace is exp(−qα_j). The trace identity is

\[
 g(q)=\sum_j e^{-q\alpha_j}=\|P_{q/2}\|_{\rm HS}^2<\infty.
\tag{3}
\]

Every eigenspace is finite-dimensional, and if there are infinitely many positive spectral modes then α_j→∞. The same spectral statements apply directly to a kernel model.

We may take H to be the entire effective L² space. To justify this rather than assume strong continuity at zero, the strong limit P_0 of P_q as q↓0 is the orthogonal projection onto H. It preserves positivity and constants, and is Markov (an L∞ contraction). For bounded fixed f the pointwise Jensen inequality P_0 f²≥f² and equality of integrals imply P_0 f²=f². Thus bounded fixed functions are an algebra, closed under bounded continuous functional calculus and bounded measurable limits. In particular the fixed indicators form a sigma algebra \(\mathcal A\), and every bounded fixed function is \(\mathcal A\)-measurable. Conversely every bounded \(\mathcal A\)-measurable function is fixed. Bounded fixed functions are dense in H, by applying P_0 to bounded truncations of a vector in H. Therefore \(H=L^2(\mathcal A)\). The countable eigenfeature map generates this sigma algebra modulo null sets: all eigenfunctions are fixed, and they span H. Its law on a countable product of real lines is a standard Borel realization of the quotient. Kernels and their diagonals depend only on those eigenfeatures, because the L² spectral expansion does and (1) determines the diagonal. Sampling is unchanged by this quotient. On it, \(P_t=e^{-tA}\), A selfadjoint nonnegative with eigenvalues α_j, is a strongly continuous Markov semigroup at zero.

To see the precise status of arbitrary real times in the density-array version, apply the same countable-mark argument to any countable set of times closed under the halves and sums used, including any requested finite list of real times. The off-diagonal L² continuity axiom determines these entries by rational-time approximation. For the diagonal the above conditional identity gives, on the same representation,

\[
 E|X_{00}(t)-X_{00}(s)|
 \le (\|k_{t/2}\|_2+\|k_{s/2}\|_2)\|k_{t/2}-k_{s/2}\|_2.
\tag{4}
\]

Thus all real-time finite-dimensional distributions are determined. The spectral kernel has a continuous modification: for a full-measure set of x all sums Σ_j e^{-qα_j}φ_j(x)² are finite for rational q>0, by (3). Weighted Cauchy–Schwarz gives absolute and locally uniform convergence of Σ_j exp(−tα_j)φ_j(x)φ_j(y) for these x,y and t>0, including the diagonal. Nonnegativity for μ⊗μ-almost every pair and all real t follows from rational-time nonnegativity and continuity. This is the version used below. Everywhere-pointwise identities are not needed beyond the almost-sure sampling identities.

## 4. Quantized form-core approximation

The key is to let the finite partition grow slowly enough relative to the time step that high-rate artificial modes cost negligible heat trace.

Let A be the effective generator just obtained, and write

\[
 {\cal E}(f)=\|A^{1/2}f\|_2^2
 =\sum_j \alpha_j|\langle f,\phi_j\rangle|^2,
\quad
 {\cal E}_h(f)=h^{-1}\langle f,(I-P_h)f\rangle.
\tag{5}
\]

The limiting form is a Markov Dirichlet form. For real f the finite-step expression is

\[
 {\cal E}_h(f)={1\over 2h}\iint k_h(x,y)(f(x)-f(y))^2d\mu(x)d\mu(y).
\tag{6}
\]

The bounded functions in its form domain are form-norm dense. In fact clipping f to [−M,M] reduces every (6), hence every limiting form energy. The clips converge in L²; their form energies converge to that of f by lower semicontinuity and the energy bound. Weak compactness in the form Hilbert space, followed by convergence of norms, gives strong form-norm convergence. As the eigenbasis is countable, select a countable family of real bounded form-domain functions f_i whose finite linear span is a form core; for example take clipped eigenfunctions with integer clipping levels.

For every n choose h_n∈(0,1/n) so small that

\[
 h_n\log\left(\prod_{i\le n}(3+2\|f_i\|_\infty/h_n)\right)\longrightarrow0.
\tag{7}
\]

Such a sequence exists since n and the norms in the product are fixed when h is chosen, and h log(1/h)→0. Partition X by the simultaneous mesh-h_n quantizations of f_1,…,f_n, discarding null cells. Let N_n be the number of cells, V_n their step-function space, and E_n its conditional expectation projection. Thus N_n obeys the product bound in (7). For every fixed finite linear combination f of the f_i,

\[
 \|E_nf-f\|_2=O_f(h_n).
\tag{8}
\]

Define on the finite state space of cells

\[
 Q_n={E_nP_{h_n}E_n-I\over h_n}\bigg|_{V_n}.
\tag{9}
\]

This is a genuine continuous-time generator: in the cell basis the first operator is a nonnegative stochastic transition matrix, selfadjoint in the cell-mass weighted inner product. Therefore off-diagonal rates in (9) are nonnegative, and row sums are zero. Its positive generator A_n=−Q_n has form exactly \({\cal E}_{h_n}\) restricted to V_n. Finite irreducibility is imposed later.

### 4.1. Strong convergence

We give the elementary form argument. If v_n∈V_n converges weakly to v, expanding a finite number of the eigenmodes of A shows

\[
 \liminf_n\langle v_n,A_nv_n\rangle\ge {\cal E}(v)
\tag{10}
\]

because the multiplier β_h(α)=(1−e^{-hα})/h tends to α. For f in the fixed finite core span, (8), positivity of P_h in the spectral sense, and contraction give

\[
 |\sqrt{{\cal E}_{h_n}(E_nf)}-\sqrt{{\cal E}_{h_n}(f)}|
 \le h_n^{-1/2}\|E_nf-f\|_2=O_f(\sqrt{h_n}).
\tag{11}
\]

Also \({\cal E}_{h_n}(f)\to{\cal E}(f)\) by spectral dominated convergence. Approximation in the form norm and a slow diagonal choice of finite core-span functions produce for every v in the form domain a sequence v_n∈V_n converging strongly with \(\langle v_n,A_nv_n\rangle\to{\cal E}(v)\). This proves recovery without any assumption about nested partitions.

For g∈L², let u_n=(I+A_n)^{-1}E_ng. This is the unique minimizer of \(\langle v,A_nv\rangle+\|v-g\|_2^2\) over V_n. The analogous infinite-dimensional minimizer is u=(I+A)^{-1}g. Boundedness of the minimizers, (10) and recovery show that every weak cluster point is u and the minima converge to the limiting minimum. The two nonnegative summands separately have the correct lower bounds, so the norm of u_n−g converges to that of u−g. Weak convergence plus norm convergence proves strong convergence. In particular the resolvents extended by zero outside V_n converge strongly to (I+A)^{-1}, and all are selfadjoint contractions.

For t>0 define F_t(r)=exp(t(1−1/r)) for r>0 and F_t(0)=0. This is continuous on [0,1]. Uniform polynomial approximation, together with strong convergence of bounded products, gives

\[
 e^{-tA_n}E_n\longrightarrow e^{-tA}\qquad\text{strongly on }L^2.
\tag{12}
\]

We now upgrade (12) to heat-trace and Hilbert–Schmidt convergence; neither is automatic from strong convergence.

### 4.2. All positive-time heat traces

Arrange the α_j and the finite α_{n,j} increasingly, with multiplicity and starting at j=1. The min–max principle applied to the restriction of \(\beta_{h_n}(A)\) gives for j≤N_n,

\[
 \alpha_{n,j}\ge\beta_{h_n}(\alpha_j).
\tag{13}
\]

For each fixed j in the spectral list, the opposite limiting upper estimate follows by approximating the first j eigenfunctions in form norm by fixed finite core-span functions, then approximating those simultaneously using E_n. Equation (11) gives convergence of the form matrices, including cross terms by polarization, while (8) gives convergence of their Gram matrices. The approximants are linearly independent for sufficiently good initial approximation and large n. The supremum of the Rayleigh quotient on their j-dimensional span approaches α_j from above, proving \(\alpha_{n,j}\to\alpha_j\). In particular N_n≥j eventually. If H is finite-dimensional, no more than dim H nonnull partition cells exist because their indicators are independent; the same argument then accounts for all eigenvalues eventually.

Let c=1−e^{-1}>0. For α≥0 one has β_h(α)≥c min(α,1/h), by concavity of 1−e^{-x} on [0,1] and its monotonicity thereafter. For every t≥a>0 and every K, the finite spectral tail is bounded by

\[
 \sum_{j>K}^{N_n}e^{-t\alpha_{n,j}}
 \le\sum_{j>K}e^{-ca\alpha_j}+N_ne^{-ca/h_n}.
\tag{14}
\]

The second term tends to zero by (7), while the first is arbitrarily small for large K by (3). Finite-mode convergence proves G_n(t)→g(t) uniformly on each compact interval [a,b]⊂(0,∞).

The lifted operators in (12) have squared Hilbert–Schmidt norms G_n(2t), tending to g(2t). Strong convergence of operators gives convergence of all finite-rank Hilbert–Schmidt pairings, and their Hilbert–Schmidt norms are bounded. Density of finite-rank tests yields weak Hilbert–Schmidt convergence, which together with the convergence of norms gives strong Hilbert–Schmidt convergence. Consequently the lifted kernels k_{n,t} converge in L²(μ⊗μ) to k_t. By (1),

\[
 \int|k_{n,t}(x,x)-k_t(x,x)|d\mu(x)
 \le(\|k_{n,t/2}\|_2+\|k_{t/2}\|_2)\|k_{n,t/2}-k_{t/2}\|_2
 \longrightarrow0.
\tag{15}
\]

In particular the off-diagonal and diagonal samples on any finite iid set jointly converge in probability at any finite collection of times.

For completeness, the compact-time strengthening follows without assuming square-integrable diagonals. Spectral differentiation and \(\alpha e^{-t\alpha}\le C_a e^{-a\alpha/2}\) for t≥a>0 give

\[
 |\partial_t k_{n,t}(x,y)|
 \le C_a\big(k_{n,a/2}(x,x)+k_{n,a/2}(y,y)\big),
\tag{16}
\]

and the corresponding limit bound, using absolute convergence of the differentiated spectral series. This follows termwise from \(2|\phi_j(x)\phi_j(y)|\le\phi_j(x)^2+\phi_j(y)^2\). The expected right side is uniformly bounded by the already proved trace convergence. For finitely many sampled indices, Markov's inequality gives a uniformly tight random Lipschitz bound; a finite time grid then upgrades finite-time convergence in probability to uniform compact-time convergence in probability. Thus the construction has the claimed topology.

### 4.3. Irreducibility

If needed, add a reset of rate ε_n↓0 to the cell stationary law π: its generator is ε_n(Π−I), where Π maps functions to their π-average. This commutes with Q_n, shifts every nonconstant mode by ε_n, and changes the density to \(1+e^{-\varepsilon_nt}(k_{n,t}-1)\). It makes every off-diagonal rate positive when two cells exist. Equations (14)–(16) and all convergence assertions survive. The resulting trace is \(1+e^{-\varepsilon_nt}(G_n(t)-1)\).

This completes the no-defect approximation, apart from exact normalization.

## 5. Exact normalization, even at a flat trace

Suppose the desired limiting trace at t=1 is 2, and the finite irreducible core trace satisfies G_n(1)→2. If G_n(1)>2, an additional reset of rate η_n=log(G_n(1)−1)→0 gives trace exactly2. If G_n(1)=2, do nothing.

If G_n(1)=2−d_n<2, d_n↓0 along this case, add a rare leaf of stationary mass ρ_n; scale the old stationary law to (1−ρ_n)π. The leaf exits to old state i at rate aπ_i; each old state jumps to the leaf at rate b=ρ_n a/(1−ρ_n). Detailed balance is immediate and irreducibility persists. All old nonconstant modes have their positive generator shifted by b. The aggregate core/leaf chain has eigenvalues 0 and a+b, so

\[
 G_n^{\rm aug}(1)=1+e^{-b}(G_n(1)-1)+e^{-(a+b)}.
\tag{17}
\]

For large n put \(a_-=\log(1/(2d_n))\) and \(a_+=\log(2/d_n)\); both are positive, and both tend to infinity. At ρ=0 the expression in (17) is 2+d_n at a_- and 2−d_n/2 at a_+. By continuity take ρ_n∈(0,1/n) sufficiently small that these strict inequalities persist, and b≤1/n for every a in that interval. The intermediate value theorem gives a rate a_n with exact trace 2. This is a genuine finite chain (not the ρ=0 comparison); its new positive mode rate tends to infinity. For x,y both in the old core its transition density relative to the augmented stationary law is

\[
 1+{e^{-bt}\over1-\rho_n}(k_{n,t}(x,y)-1)
 +{\rho_n\over1-\rho_n}e^{-(a_n+b)t}.
\tag{18}
\]

The formula follows by splitting the nonconstant old modes from the two-state aggregate and also holds on the diagonal. A finite iid sample lands outside the core with probability at most mρ_n. Conditional on all sampled states lying in the core the old states are iid π. Equations (17)–(18) prove that the new chain has the same array and trace limits, locally uniformly away from zero. In particular no strictly decreasing limiting trace is needed; even a model with g(t) identically 2 is covered.

## 6. Attaining every invisible spectral defect

We extend the rare-leaf construction to many independently prescribed rates. First use Section 4 to approximate the visible model without normalization, obtaining finite irreducible cores with trace tending to g. Let r_n be the number of included rates from the defect multiset: include all rates if finite; otherwise let r_n→∞. For included rate b_j=0 use a_{n,j}=1/n, and for b_j>0 use a_{n,j}=b_j. There are only finitely many zero rates by the heat-trace bound. Write a_j for the positive rates of this finite approximant.

Choose positive leaf masses ρ_j with total ρ<1/n. Scale the core stationary law to (1−ρ)π. Leaf j exits to core state i at rate a_jπ_i; every core state enters leaf j at rate c_j=ρ_j a_j/(1−ρ). No direct leaf-leaf transitions are needed. Detailed balance holds; the augmented chain is irreducible. Write B=Σ_j c_j. The old nonconstant modes shift by B. The aggregate core/leaf chain, in its symmetrized positive generator, is the arrowhead matrix

\[
 L=\begin{pmatrix}
 B&-\sqrt{a_1c_1}&\cdots&-\sqrt{a_{r_n}c_{r_n}}\\
 -\sqrt{a_1c_1}&a_1&&0\\
 \vdots&&\ddots&\\
 -\sqrt{a_{r_n}c_{r_n}}&0&&a_{r_n}
 \end{pmatrix}.
\tag{19}
\]

The operator norm difference from diag(0,a_1,…,a_{r_n}) is at most \(B+\sqrt{\sum_j a_jc_j}\). Each finite list has finite rates, so the masses can be chosen sufficiently small that this bound δ_n tends to zero and (r_n+1)δ_n→0; also B→0. Weyl's eigenvalue bound and the mean value inequality for the exponential imply that, uniformly on compact positive-time intervals,

\[
 \operatorname{Tr}e^{-tL}-\left(1+\sum_{j\le r_n}e^{-ta_j}\right)\longrightarrow0.
\tag{20}
\]

Indeed the difference is at most (r_n+1)tδ_ne^{tδ_n}. The finite truncations converge uniformly on [a,b] by summability at a and the convergence of the finitely many zero modes. The full trace is the expression in (20) plus \(e^{-Bt}(G_n(t)-1)\); hence it tends to g+H.

For x,y in the core the density is

\[
 {P_t^{\rm agg}(0,0)\over1-\rho}
 +{e^{-Bt}\over1-\rho}(k_{n,t}(x,y)-1),
\tag{21}
\]

where P^{agg} is the transition matrix of the aggregate process and 0 is its core state. Its departure rate from 0 is B. Therefore \(1-P_t^{\rm agg}(0,0)\le Bt\), and the first term tends to one uniformly on compact time intervals. Sampled arrays converge exactly as before, since the probability of any leaf in a fixed finite sample is at most mρ. This also treats the diagonal, where a rare state may have very large density but is sampled with vanishing probability.

Finally apply Section 5 to the augmented chains, whose traces tend to g+H with value 2 at time one. The reset or additional extremely fast rare leaf does not change either limit, by the same formulas. This proves Theorem 2.

## 7. A finite-trace model with undefined diagonal signed moment

We exhibit a countable, irreducible, strongly continuous reversible model with finite heat trace at every positive time but without the signed diagonal moment in Definition 2.15. This shows why the integrability distinction in Theorem 1 is necessary.

Let X={0,1,2,…}, with π_i=Z^{-1}e^{-i³}, r_i=i+1 and R=Σ_iπ_ir_i. On L²(π) consider the nonnegative selfadjoint generator

\[
 Af(i)=r_i f(i)- {r_i\over R}\sum_j\pi_jr_jf(j).
\tag{22}
\]

Here multiplication by r is selfadjoint on its maximal domain and the second term is bounded rank one, since r∈L²(π). Nonnegativity follows from weighted Cauchy–Schwarz, and equality holds only for constant f. The semigroup is positivity preserving by the bounded perturbation series for the semigroup of −diag(r): the perturbation operator has a nonnegative kernel, so each term is positivity preserving. Constants are preserved because A1=0; thus it is stochastic. The first perturbation term shows every off-diagonal transition is positive at every positive time, and the zeroth term gives P_t(i,i)≥exp(−tr_i). Reversibility is built into the selfadjoint realization.

The multiplication operator has compact resolvent and eigenvalues 1,2,3,…; the bounded rank-one perturbation preserves compact resolvent. The min–max principle on subspaces perpendicular to r shows α_j≥j−1 for the increasing eigenvalues of A starting at j=1 (the weaker rank-one interlacing bound suffices). Thus \(\sum_j e^{-t\alpha_j}<\infty\) for every t>0. Its zero eigenspace is one-dimensional, so the heat trace tends to one as t→∞; it tends to infinity as t↓0 by monotone convergence. It is continuous by domination on positive compact intervals. Rescale time by some fixed positive scale so that its heat trace at one equals two. The model then has all the kernel properties of Definition 2.6, including the diagonal Chapman–Kolmogorov identity, and positive-time L² continuity follows from the spectral trace bound. The time rescaling can simply be absorbed into all rates and inequalities below.

Fix s>0, let U_0,U_2,U_3 be iid π, and put

\[
 A_0=k_{2s}(U_0,U_0),\quad
 B_0=k_s(U_0,U_2)^2,\quad C_0=k_s(U_0,U_3)^2.
\]

By the diagonal convention the conditional mean of B_0, given U_0, is A_0, and so the conditional signed expression \(A_0^2-2A_0 B_0+B_0 C_0\) has conditional mean zero on every individual state. But its global Lebesgue expectation does not exist. Indeed \(k_t(i,j)=P_t(i,j)/\pi_j\le1/\pi_j\), whereas \(k_t(i,i)\ge e^{-tr_i}/\pi_i\).

Conditional on U_0=i and U_2=U_3=0, B_0 and C_0 are bounded by π_0^{-2}, whereas A_0≥e^{-2sr_i}/π_i→∞. For large i the expression is at least A_0²/2. Its positive part has infinite integral because Σ_iπ_i(e^{-2sr_i}/π_i)^2=∞ and the conditional probability of that choice is π_0².

Conditional on U_0=i, U_2=i, U_3=0, one has \(B_0\ge e^{-2sr_i}/\pi_i²\), \(A_0\le1/\pi_i\), so \(B_0/A_0\to\infty\); also C_0 is bounded. For large i the expression is at most −A_0B_0: after division by A_0B_0 the expression is A_0/B_0−2+C_0/A_0≤−1. The joint probability of that choice is π_i²π_0. Its weighted negative contribution is at least \(\pi_0 e^{-4sr_i}/\pi_i\), whose sum diverges. Both signs thus have infinite integral.

The model does satisfy the natural conditional Chapman–Kolmogorov identity. Sections 4–6 prove finite-chain approximation regardless of this moment defect. This example is not a claim that conditional identities fail, or that a finite second diagonal moment is necessary for weak sampled-array convergence. It says that the literal signed unconditional expression is not automatically defined by the finite-trace axioms.

## 8. References and relation to earlier work

[T] Henry Towsner, *Limits of sequences of Markov chains*, Electron. J. Probab. 20 (2015), paper 77, DOI 10.1214/EJP.v20-4188, arXiv:1404.3815v3. Definitions 2.1, 2.6, 2.15, Theorems 2.16 and 3.5.

[AH] D. Aldous, *Representations for partially exchangeable arrays of random variables*, J. Multivariate Anal. 11 (1981), 581–598; D. Hoover, *Relations on probability spaces and arrays of random variables* (1979). We use the standard dissociated jointly exchangeable array representation, not a new representation theorem.

[S] Earlier repository paper, *Towsner–Aldous–Zhang: Markov density limits, trace normality and repair*, [analytic extraction and repair](https://github.com/blakestone-x/math/blob/306d74e27c7a06b7a923c9efe6c2b6d05346c7fe/Probability/Towsner-Aldous-Zhang-Markov-Density-Limits-Trace-Normality-Repair-20261228/Analytic-Extraction-and-Repair.md). The necessity side of the integer spectral trace-defect statement belongs to that previous work. Our new theorem is the constructive sufficiency, with exact genuine continuous-time normalization, and the independent form-core repair of Theorem 3.5.

Zixuan He, *A continuous Polish realisation of reversible density-array limits*, December 12, 2026, [WRS-P007995/v/1](https://worldresearchstate.com/research/papers/WRS-P007995/v/1/paper.pdf), Theorem 1, studies the Polish/Feller realization side of Towsner's density framework; Jianrui Zhang, *Topological Realization, Ray-Knight Compactification, and Branch-Point Obstructions for Pseudofinite Reversible Markov Chains*, [arXiv:2612.34790v1](https://arxiv.org/abs/2612.34790v1), treats the topological extraction questions. We distinguish our finite-generator converse and trace-defect construction from these realization and topology questions. No new Feller representation is claimed.

Independent internal mathematical reconstruction passed in three separate reviews, including the generator correction, conditional moment identities, form convergence and trace control, rare-state normalization and arbitrary invisible defect construction, and both divergent signs of the diagonal moment example. Current and historical scope checks covered the actual primary sources and the earlier repository extraction, direct WRS/AIRR catalog screening, and targeted current searches. No matching constructive converse or exact all-defect attainability result was found outside the credited weighted-chain theorem and previous necessity result. This is a scoped review, not external peer review or absolute priority certification.

