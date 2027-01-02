# Finite oscillator magic bases with unbounded extent nonmultiplicativity, and exact mixed-state stabilizer overlap profiles

## Abstract

Let p be an odd prime. We link the classical finite harmonic oscillator (the character bases of nonsplit maximal tori under the finite Weil representation) to the exact prime-qudit stabilizer-code compression inequality of our companion [P27]. Every nonsplit oscillator basis in every prime dimension p≥17 consists entirely of states with single-copy stabilizer fidelity at most 4/p and exactly p^m stabilizer extent on the 2m-th tensor power. In particular, their one-copy versus tensor-square extent ratio diverges at least as p/16, and their regularized extent is exactly √p. No optimality claim over every magic state is made. We also derive exact normalized Hilbert–Schmidt overlap profiles for tensor powers of positive operators in the high-overlap regime and the Clifford-transpose-invariant low-overlap regime. Rank-one stabilizer testing then has an exact noise-dependent pair-enhancement threshold, including an explicit threshold 4/7 for the depolarized qutrit Strange state and thresholds at most 6/(p−10) for the oscillator states. The classical finite oscillator construction and amplitude estimates are inputs, not new harmonic analysis.

## 1. Definitions and input theorem

For an odd prime p, a Weyl label belongs to the two-dimensional symplectic space F_p². Stabilizers are the standard prime-qudit Pauli stabilizers. Write S_{n,k} for the rank p^k stabilizer code projectors of n qudits; pure stabilizers correspond to k=0. If V is any isometry onto a code, \(\Pi=VV^\dagger\) is its projector.

For a unit vector ψ put
\[
 f(\psi)=\max_{s\text{ one-qudit stabilizer}}|\langle s,\psi\rangle|^2 .
\]
The stabilizer extent \(\xi(\Psi)\) of a normalized vector Ψ is the square of the infimum of \(\sum_j|c_j|\) over exact finite expansions \(\Psi=\sum_jc_j s_j\) into unit stabilizer states in the appropriate number of qudits. Extent is submultiplicative, since stabilizer states are tensor-closed. The elementary fidelity bound \(\xi(\Psi)\ge1/F(\Psi)\) follows by taking the overlap of an expansion with Ψ, where \(F(\Psi)\) is the maximum squared stabilizer overlap.

For an arbitrary p×p matrix A set
\[
 m(A)=\max_{b,b'\text{ in a common local Pauli eigenbasis}}
                       |\langle b|A|b'\rangle|,
 \qquad h(A)=p^{-1/2}\|A\|_F.
\]
Theorem 1 of [P27] states, for arbitrary local matrices A_i and any isometry V onto a rank-p^k stabilizer code, that
\[
 p^{-k/2}\big\|V^\dagger(\bigotimes_{i=1}^n A_i)V\big\|_F
 \le \max_{\substack{J\subset\{1,\dots,n\}\\
                  |J|\ge k,\ |J|\equiv k\pmod2}}
                         \prod_{i\in J}h(A_i)\prod_{i\notin J}m(A_i).
 \tag{1}
\]
This is the exact operator compression inequality from the companion, not an independent claim to reprove it here. Its proof deletes physical qudits one by one and tracks the logical dimension, with an h factor for each increase or decrease in the number of logical qudits and an m factor for each dimension-preserving deletion. The parity constraint in (1) is the key.

For \(A=|\psi\rangle\langle\psi|\), the normalized compressed Hilbert–Schmidt quantity is \(p^{-k/2}\langle\psi^n|\Pi|\psi^n\rangle\). In particular [P27] establishes, if \(f=f(\psi)\le p^{-1/2}\) and a one-qudit Clifford C satisfies \(C\bar\psi=e^{i\theta}\psi\), that
\[
 F(\psi^{\otimes n})
       =p^{-\lfloor n/2\rfloor}f^{\,n\bmod2}.
 \tag{2}
\]
The case \(f\ge p^{-1/2}\) has instead \(F(\psi^{\otimes n})=f^n\) with no reality hypothesis.

We use the normalized vectorization convention
\[
 \operatorname{vec}(B)=\sum_{x,y}B_{xy}|x\rangle|y\rangle,
 \qquad |\Phi_p\rangle=p^{-1/2}\operatorname{vec}(I).
\]
For any one-qudit Clifford U, \(p^{-1/2}\operatorname{vec}(U)\) is a two-qudit stabilizer state, since it equals \((U\otimes I)|\Phi_p\rangle\). A rank-one character projector of a finite group of Clifford operators therefore gives the Bell-block decomposition used below.

## 2. An orthonormal basis with exact two-copy extent in every p≥17

**Theorem 1.** For every odd prime p≥17 and every nonsplit maximal torus in \(SL_2(\mathbb F_p)\), its finite Weil representation character basis consists of p orthonormal rays ψ with
\[
 f(\psi)\le4/p<p^{-1/2},\qquad
 F(\psi^{\otimes n})=p^{-\lfloor n/2\rfloor} f(\psi)^{n\bmod2},
 \quad
 \xi(\psi^{\otimes2m})=p^m,\quad
 \lim_{n\to\infty}\xi(\psi^{\otimes n})^{1/n}=\sqrt p .
 \tag{3}
\]
Hence for every one of these states,
\[
 \xi(\psi)\ge p/4,\qquad
 \frac{\xi(\psi)^2}{\xi(\psi^{\otimes2})}\ge p/16,\qquad
 \frac{\xi(\psi)}{\lim_n \xi(\psi^{\otimes n})^{1/n}}\ge\sqrt p/4.
 \tag{4}
\]
Thus the failure of extent multiplicativity can grow without bound already for two identical one-qudit factors in increasing prime local dimension. The result does not assert that √p is the largest possible regularized extent, nor that p is the smallest or largest possible two-copy extent without the hypotheses given here.

### 2.1 Classical oscillator input and finite torus

Let \(\rho:SL_2(\mathbb F_p)\to U(\mathbb C^p)\) denote the honest Weil representation with the standard nontrivial additive character \(\omega=e^{2\pi i/p}\). Its defining Weyl covariance (Egorov identity) is
\[
 \rho(g)W(v)\rho(g)^\dagger=W(gv),\qquad v\in\mathbb F_p^2,
 \tag{5}
\]
using Weyl phases chosen symmetrically. Thus all \(\rho(g)\) are Clifford operators. Gurevich–Hadani–Sochen [GHSa], actual Theorem 1.2, gives the existence and uniqueness of this honest representation satisfying (5) for p>3. Their §2.2.2 equation (2.2) and subsequent character multiplicity statements give the decomposition over a nonsplit maximal torus T: every character except the quadratic character occurs with multiplicity one. In particular its character rays comprise a full orthonormal basis of p vectors. These are classical results, imported exactly.

In addition [GHSb], page 1 Property 3, gives for every unit vector φ in the oscillator dictionary
\[
                    \max_{x\in\mathbb F_p}|\phi(x)|\le2/\sqrt p .
 \tag{6}
\]
The same source page 4 §E explicitly states that the dictionary is invariant on rays under every \(\rho(g)\): it sends the character basis of T to that of \(gTg^{-1}\). These statements include the nonsplit oscillator system. All one-qudit stabilizer basis rays arise as \(\rho(g)|x\rangle\) for some g and computational x. Indeed \(SL_2(\mathbb F_p)\) acts transitively on the p+1 symplectic lines and carries the computational Pauli eigenbasis to the eigenbasis of the image line by (5). For any oscillator character unit vector φ,
\[
 |\langle \rho(g)x|\phi\rangle|
          =|\langle x|\rho(g)^\dagger\phi\rangle|
          \le2/\sqrt p .
\]
Consequently (6) implies \(f(\phi)\le4/p\). Since p>16, this is strictly below \(p^{-1/2}\).

### 2.2 Reality of the standard nonsplit character rays

We give the required phase-exact reality argument, rather than assuming that an arbitrary Weil eigenvector is real.

Choose a nonsquare \(D\in\mathbb F_p^\times\), and set
\[
 T_0=\left\{\begin{pmatrix}a&Db\\b&a\end{pmatrix}:
                   a^2-Db^2=1\right\}.
\]
This is multiplication by norm-one elements \(a+b\sqrt D\) of \(\mathbb F_{p^2}^\times\) in the indicated basis, hence a cyclic torus of order p+1. The characteristic polynomial of any element with b≠0 has roots outside \(\mathbb F_p\). Equivalently this is the nonsplit maximal torus: its centralizer in \(SL_2(\mathbb F_p)\) is exactly this norm-one group, as the centralizer of any such non-scalar element in the full matrix algebra is the quadratic field. Standard conjugacy of all nonsplit maximal tori in \(SL_2(\mathbb F_p)\) is explicitly recorded in [GHSa] §2.2.

Let \(K\) be computational complex conjugation and \(J=\operatorname{diag}(1,-1)\). With Weyl labels taken in shift/modulation order, \(KW(v)K=W(Jv)\) (complex conjugation fixes the shift and inverts the modulation and its symmetrizing phase). Define \(\widetilde\rho(g)=K\rho(JgJ)K\). This is an honest unitary representation: conjugation by K preserves products and adjoints, and J conjugates \(SL_2\) into itself. By (5) and the Weyl conjugation formula, \(\widetilde\rho(g)W(v)\widetilde\rho(g)^\dagger=W(gv)\). Exact uniqueness in [GHSa] Theorem 1.2 therefore yields
\[
                    K\rho(g)K=\rho(JgJ).
 \tag{7}
\]
For \(t\in T_0\) we have \(JtJ=t^{-1}\), including b=0. If \(\rho(t)\psi=\chi(t)\psi\) for all t, then
\[
       \rho(t)K\psi=K\rho(t^{-1})\psi
                   =\overline{\chi(t^{-1})}K\psi=\chi(t)K\psi.
\]
The character space is one-dimensional, so K maps its ray into itself. Since K is a conjugation, a unit generator can be chosen real. Every character ray of \(T_0\) is thus real in the same computational basis.

For a general nonsplit torus \(T=g T_0g^{-1}\), its rays are \(\phi=\rho(g)\psi\) for these real ψ. They satisfy
\[
     C\bar\phi=\phi,\qquad C=\rho(g)\overline{\rho(g)}^{-1}.
 \tag{8}
\]
Complex conjugation preserves the Clifford group by its Weyl-label covariance; hence C is a Clifford. All character rays are therefore Clifford-conjugate-real, and (2) gives their exact fidelity law.

### 2.3 Exact even extent and regularization

It suffices by Clifford invariance to establish the extent law for the real rays ψ of \(T_0\). Their rank-one character projections are
\[
      |\psi\rangle\langle\psi|
         ={1\over p+1}\sum_{t\in T_0}\overline{\chi(t)}\rho(t).
 \tag{9}
\]
For completeness this follows by applying the right side to each of the p known character lines and using finite character orthogonality. Since all representations have unitary phases, vectorizing (9) gives
\[
     |\psi\rangle\otimes|\psi\rangle
       ={\sqrt p\over p+1}\sum_{t\in T_0}\overline{\chi(t)}
                      { \operatorname{vec}(\rho(t))\over\sqrt p}.
 \tag{10}
\]
Every vector on the right is a unit Bell stabilizer, as stated in §1. The sum of absolute coefficients is exactly √p (before any possible coincident-ray simplification), so \(\xi(\psi^{\otimes2})\le p\). Formula (2) at n=2 gives the reverse bound by the elementary fidelity–extent inequality. Tensoring this decomposition m times gives \(\xi(\psi^{\otimes2m})\le p^m\); (2) gives equality. Submultiplicativity implies the regularized limit equals the infimum of the nth-root quantities (apply the elementary subadditive lemma to log extent). More explicitly, odd n=2m+1 are bounded below by \(p^m/f\) from (2) and above by \(p^m\xi(\psi)\) from the pair decomposition and finite single-copy extent. Both nth roots tend to √p, so no hidden limit-existence assumption is required. Finally \(f\le4/p\) gives (4). This completes Theorem 1.


### 2.4 Unbounded additivity defect for every min/max-sandwiched divergence magic measure

For a density operator R let \(\Pi_R\) denote its support projector. Use
\[
 D_{\min}(R\|\sigma)=-\log\operatorname{Tr}(\Pi_R\sigma),\qquad
 D_{\max}(R\|\sigma)=\inf\{\log c: R\le c\sigma\},
\]
with infinite value for vanishing support overlap in the first definition or no finite c in the second. Let D be any divergence on density operators with the pointwise sandwich \(D_{\min}\le D\le D_{\max}\) (in particular, the quantum relative entropies covered by [RTT24] Proposition 12). Write \(E_D(R)=\inf_{\sigma\in\mathrm{STAB}} D(R\|\sigma)\), with STAB the convex hull of the pure stabilizer projectors in the relevant dimension. No conclusion is asserted for divergences lacking the sandwich.

For a pure projector \(R=|\Psi\rangle\langle\Psi|\), the lower inequality gives \(E_D(R)\ge-\log F(\Psi)\), as maximal overlap over the convex hull equals its maximum on pure stabilizers. For the upper inequality take any stabilizer expansion \(\Psi=\sum_j c_js_j\), with \(L=\sum_j |c_j|>0\). Weighted Cauchy–Schwarz, tested on arbitrary vectors, gives
\[
 |\Psi\rangle\langle\Psi|
                  \le L\sum_j|c_j|\,|s_j\rangle\langle s_j|
                  =L^2\sigma,\qquad
 \sigma=L^{-1}\sum_j|c_j|\,|s_j\rangle\langle s_j|\in\mathrm{STAB}.
\]
Thus \(E_D(R)\le\log\xi(\Psi)\), by the infimum over expansions. Combining both bounds with (3), every oscillator ray of Theorem 1 has
\[
 E_D((|\psi\rangle\langle\psi|)^{\otimes2m})=m\log p,
 \qquad E_D(|\psi\rangle\langle\psi|)\ge\log(p/4).
\]
For odd powers the lower bound is \(\lfloor n/2\rfloor\log p-\log f\) and the upper is \(\lfloor n/2\rfloor\log p+\log\xi(\psi)\), so the per-copy regularized limit of these divergence quantities is \(\tfrac12\log p\). In particular every such D has a two-identical-copy additivity defect
\[
 2E_D(|\psi\rangle\langle\psi|)-
    E_D((|\psi\rangle\langle\psi|)^{\otimes2})
                  \ge\log(p/16).
\]
This diverges as p tends to infinity through primes and holds for every member of the entire nonsplit oscillator basis. The mechanism \(D_{\min}\)–\(D_{\max}\) equality and its consequence for two qutrit Strange states were already identified in [RTT24] Proposition 12. The new scope is the complete oscillator bases in all primes p≥17, exact even law and unbounded defect, not a first failure of additivity for divergence-based magic.

## 3. Exact mixed-state Hilbert–Schmidt stabilizer profiles

This section uses the same compression theorem with non-rank-one positive operators. It is distinct from Theorem 1 and has no oscillator hypothesis. The corresponding normalized mixed qubit compression definition is due to Rubboli–Takagi–Tomamichel [RTT24, Definition 13, equation (94)]. Their ordinary mixed-state stabilizer fidelity (Uhlmann fidelity maximized over the whole free polytope) is a different quantity from the rank-one test probability used here. Yi Yu [Yu26] already established the qubit tensor closure and maximal normalized compression multiplicativity for arbitrary positive operators; we do not claim those as new.

For any nonzero positive semidefinite p×p matrix A, write
\[
     m=\max_{s\text{ one-qudit stabilizer}}\langle s|A|s\rangle ,
         \qquad h=\sqrt{\operatorname{Tr}(A^2)/p}.
\]
For n≥1 and 0≤k≤n define the normalized compression
\[
 M_{n,k}(A)=\max_{\Pi\in S_{n,k}}
                 p^{-k/2}\|V^\dagger A^{\otimes n}V\|_F .
 \tag{11}
\]
It is independent of the isometry V onto \(\Pi\), since changes of V are unitary on the code. At k=0 this is simply the maximum expectation of \(A^{\otimes n}\) on a pure stabilizer; if A is a density operator it is the maximum probability of this rank-one stabilizer test. At k>0 this is a normalized Hilbert–Schmidt quantity, **not** a formula for normalized trace, a probability, or arbitrary mixed-state entanglement fidelity.

**Theorem 2.** For \(m\ge h\), all n,k obey
\[
                  M_{n,k}(A)=h^km^{n-k}.
 \tag{12}
\]
For \(m\le h\), writing \(\epsilon=(n-k)\bmod2\), always
\[
                  M_{n,k}(A)\le h^{n-\epsilon}m^\epsilon .
 \tag{13}
\]
If moreover some one-qudit Clifford C satisfies \(C A^T C^\dagger=A\), equality holds in (13) for every n,k. Here transpose means computational matrix transpose, and no rank assumption is placed on A.

Proof. Positivity implies \(|A_{bb'}|^2\le A_{bb}A_{b'b'}\) in every orthonormal basis. The definition of m thus equals the Pauli-basis maximal-entry \(m(A)\) from §1; equality follows by choosing a maximizing stabilizer as b=b′. Also the local \(h(A)\) equals h. Applying (1) yields the upper bounds by respectively choosing the smallest or largest parity-admissible set cardinality. If \(m\ge h\), take k free physical qudits and n−k fixed to a maximizing one-qudit stabilizer. The compressed matrix is \(A^{\otimes k}m^{n-k}\), proving equality. If \(m\le h\) and \(C A^T C^\dagger=A\), use \(\Omega_C=(I\otimes C)\Phi_p\). Its pair expectation is
\[
 \langle\Omega_C|A\otimes A|\Omega_C\rangle
   ={1\over p}\operatorname{Tr}(A^T C^\dagger A C)
   ={1\over p}\operatorname{Tr}((A^T)^2)=h^2.
\]
Choose a product code with k free qudits, \((n-k-\epsilon)/2\) of these fixed Bell pairs, and \(\epsilon\) maximizing one-qudit pure stabilizers. The normalized Hilbert–Schmidt compression is exactly \(h^k(h^2)^{(n-k-\epsilon)/2}m^\epsilon\), proving (13) with equality. The code is an allowed stabilizer code since C is Clifford and products of stabilizers and free factors are stabilizer codes. ∎

## 4. Exact depolarizing pair advantage threshold

Let ψ be any unit one-qudit pure state satisfying \(C\bar\psi=e^{i\theta}\psi\) for a Clifford C and \(f(\psi)<p^{-1/2}\). For depolarizing parameter \(0\le t\le1\) define
\[
 R_t=(1-t)I/p+t|\psi\rangle\langle\psi|,\qquad b=pf(\psi)-1 .
\]
Since f≥1/p (some computational overlap is at least 1/p), b≥0. The same C gives \(C R_t^T C^\dagger=R_t\). Its local scalars satisfy
\[
           m_t={1+bt\over p},\qquad
           h_t={\sqrt{1+(p-1)t^2}\over p}.
\]
The first identity uses linearity of the constant identity contribution and t≥0. The second follows from the orthogonal decomposition of the traceless part of the projector and identity under the Hilbert–Schmidt product. The difference of the squared numerators is
\[
          (1+bt)^2-(1+(p-1)t^2)
                     =t[2b-(p-1-b^2)t].
\]
Because \(b<\sqrt p-1\), the denominator \(p-1-b^2\) is strictly positive; because \(m_1<h_1\), the threshold
\[
                  t_c={2b\over p-1-b^2}
 \tag{14}
\]
lies in \([0,1)\). Thus (12) applies for all \(0\le t\le t_c\), and (13) with equality applies for \(t\ge t_c\). In particular the exact pure-stabilizer test probability on n copies is
\[
 M_{n,0}(R_t)=
 \begin{cases}
     m_t^n,&0\le t\le t_c,\\
     h_t^{\,2\lfloor n/2\rfloor}m_t^{\,n\bmod2},&t_c\le t\le1.
 \end{cases}
 \tag{15}
\]
The optimal two-copy stabilizer probability strictly exceeds the product of optimal one-copy stabilizer probabilities if and only if \(t>t_c\). It is attained by a fixed Bell stabilizer in this regime. This is an exact noise-dependent comparison of one-copy and two-copy pure-stabilizer tests, not an operational distillation, negativity or fidelity-based magic monotone claim beyond the quantity explicitly defined.

For the qutrit Strange state \(\psi_S=(0,1,-1)^T/\sqrt2\), its real unit generator has \(f(\psi_S)=1/2\). To check the latter using only the standard one-qutrit Pauli eigenbasis rays, computational overlaps are 0,1/2,1/2 and chirp overlaps are \(|\omega^{a+b}-\omega^{a+2b}|^2/6\), since 1²=2² modulo3. These are 0 for b=0 and 1/2 otherwise. Hence \(b=1/2\), \(t_c=4/7\), and \(m_t=(2+t)/6,\ h_t=\sqrt{1+2t^2}/3\). The pure Strange extent/fidelity law itself is explicitly credited to the exact prior [E26]; this calculation concerns the full mixed-state noise curve.

For any oscillator ray in Theorem 1, \(b=pf-1\le3\) and \(b\ge0\), so the exact threshold obeys
\[
               t_c\le {6\over p-10}<1,\qquad p\ge17 .
\]
Thus even the noise-diluted oscillator states exhibit a strict Bell versus product-stabilizer testing advantage whenever \(6/(p-10)<t\le1\), with the actual threshold (14) possibly smaller. This final bound does not claim that all such states are magic at every t in this interval.

## 5. References and pending gates

* [P27] Prime-qudit stabilizer code compression and exact rank-fidelity profiles, actual immutable published proof https://github.com/blakestone-x/math/blob/fc390e5ced598b874bff652a432600bf120ab0b4/Quantum-Information/BravyiHeinrichGross-Eriksson-PrimeQuditStabilizerCodeCompression-ExactRankFidelityProfile-CliffordRealBellSaturation-FourierExtent-20270102/proof.md (proof blob 69833dd85e402d83cced9ca6cc3b06479898252c). Theorems 1–4, exact operator inequality (the only new mathematical input imported in §§1, 3–4), all-rank saturations and one-dimensional character projection construction. Specific p=7 Fourier state there is not a prior all-prime oscillator basis.
* [GHSa] S. Gurevich, R. Hadani, N. Sochen, *On some deterministic dictionaries supporting sparsity*, arXiv:0808.1368 (actual PDF https://arxiv.org/pdf/0808.1368), Theorem 1.2 actual uniqueness except p=3, printed p.7 §2.2.1–2.2.2 actual nonsplit conjugacy and rank-one character spaces, p.8 full basis. All are imported.
* [GHSb] S. Gurevich, R. Hadani, N. Sochen, *The finite harmonic oscillator and its associated sequences*, Proc. Natl. Acad. Sci. USA 105 (2008) 9869–9873, doi:10.1073/pnas.0801656105, actual arXiv PDF https://arxiv.org/pdf/0808.1417 page 1 Property 3 amplitude bound and page 4 §E all-Weil covariance. We have inspected both actual PDFs. The classical oscillator sequences themselves are not new.
* [E26] L. Eriksson, *Exact Stabilizer Extent and Fidelity Geometry: Multi-Phase Weight-1 Diagrams, Affine-Fiber Multiplicativity, Dicke-State Quadratic-Phase Separation, and the Complete Qudit Strange–Norrell Dichotomy*, 6 Dec 2026, AIRR ARR-2026-1QCYDHC8HD83JB5A v1, actual https://airr.science/papers/ARR-2026-1QCYDHC8HD83JB5A/ARR-2026-1QCYDHC8HD83JB5A-v1.pdf. Theorems 3.1, 5.1, 6.1 explicit weight-one, Strange, Norrell and some odd-prime two-level states antecedent. No first named Strange formula claim.
* S. Bravyi et al., *Simulation of quantum circuits by low-rank stabilizer decompositions*, Quantum 3 (2019) 181, https://arxiv.org/abs/1808.00128 (qubit stabilizer alignment and extent). A. Heimendahl, F. Montealegre-Mora, F. Vallentin, D. Gross, *Stabilizer extent is not multiplicative*, Quantum 5 (2021) 400, https://arxiv.org/abs/2007.04363 (general failure already known). The present precise result is the explicit, identical single-qudit factors, complete basis, exact all-even power law and divergent factor as local prime dimension grows; it is not a first nonmultiplicativity result.
* [RTT24] R. Rubboli, R. Takagi, M. Tomamichel, *Mixed-state additivity properties of magic monotones based on quantum relative entropies for single-qubit states and beyond*, Quantum 8 (2024) 1492, actual https://arxiv.org/html/2307.08258v4 §3 Proposition 1 and §10 Definition 13 equation (94), Lemmas 14–15. The paper establishes all-single-qubit alignment and multiplicativity of linear free overlap; the exact normalized qubit Hilbert–Schmidt rank profile definition is credited. Its mixed stabilizer fidelity is defined by Uhlmann fidelity, not our rank-one linear test probability. Its §9 Proposition 12 also records pure Strange nonadditivity for all quantum-divergence magic measures.
* [Yu26] Yi Yu, *Two-qubit stabilizer alignment, additivity of boundary Rényi magic for finite products, and a three-qubit counterexample*, 1 Dec 2026, aiXiv:2612.00072, actual PDF https://zenodo.org/records/24703201/files/Yu_2026_stabilizer_alignment_two_qubits.pdf?download=1, p.5 Theorem 6 and Corollary 7 establish maximal normalized compression multiplicativity and alignment closure for arbitrary qubit blocks; the qubit alignment questions of [RTT24] already have the stated affirmative/negative outcomes. Theorem 2 here gives each exact k profile for identical one-qudit PSD inputs in the specified odd-prime regimes, not a first qubit closure result.
* Current direct exact finite oscillator dictionary plus stabilizer magic/extent and mixed-copy PSD fidelity searches from author and independent prior lane yielded no exact theorem; prior nearest recent Hexagon2612.08234 addresses mixed magic approximate stabilizer rank, not these product PSD quantities. Native dual prior at 18:44 UTC WRS 14,045/AIRR 5,415 scoped GREEN; nearest actual AIRR ARR-2026-0EPZG2197D827BB3 Kloosterman magic source concerns Wigner negativity, mana, blocking sets, depolarizing mana (actual theorem bodies checked) and not finite oscillator basis extent or stabilizer overlap profile. Independent prior cold HARD the full mathematical draft, reconstructing phase-exact antiunitary covariance, amplitude all stabilizer bases, character projection vectorization/even extent, positive compression rank profiles and noise thresholds. Independent discovery cold HARD entire mathematical draft, including exact GHS phase/reality, all-basis amplitude, vectorization and extent, positive rank profiles and noise threshold. Both prior and discovery independently cold HARD the integrated §2.4 divergence delta, including weighted operator Cauchy–Schwarz and exact min/max sandwich. Root independently cold HARD whole 23,919-byte mathematical proof and delta; own immutable aca9cf2e tree-only 107,728-path semantic gate GREEN (no GHS/oscillator magic/Weil extent/character oscillator aliases). All gates complete. Frozen final manuscript.
