# Finite-range homogeneous open quantum random walks: unrestricted primitive/irreducible recurrence, exact covariance rank, and Fourier-tube local limit

Internally audited theorem, 28 December 2026. Two independent cold mathematical/source reviews passed; direct priority screening completed, historical priority and external review provisional. Not a claim about ordinary almost-sure path recurrence, and not about arbitrary reducible coins.

## 1. Source and scope

Ameur Dhahri, Chul Ki Ko, Farrukh Mukhamedov and Hyun Jae Yoo, *Ballistic Speed and Potential-Theoretic Recurrence for Homogeneous Open Quantum Random Walks*, arXiv:2610.01844v1 (1 October 2026), https://arxiv.org/abs/2610.01844 and https://arxiv.org/html/2610.01844, Definition 2.1, Assumption 3.2, Theorem 3.3, Corollaries 3.4–3.5, Theorem 4.2, Example 7.1. Direct latest abstract and HTML checked on 28 December 2026. Definition 2.1 distinguishes finite-set spatial transience, site Green recurrence and TOM recurrent projections. Theorem 3.3 assumes primitive local channel (A1), finite simple periodic Fourier peripheral set with no nonzero stationary Fourier mode (A2) and positive definite common covariance (A3). Section 4, immediately preceding Theorem 4.2, explicitly warns that the generated jump lattice rank need not equal covariance rank. Example 7.1 gives a primitive counterexample to A2. Thus removing A2–A3 and extending to periodic irreducible local channels is the target. The result below is not a new claim for the already established nondegenerate subclass.

Primary earlier dependencies: Raffaella Carbone and Yan Pautrat, *Homogeneous open quantum random walks on a lattice*, arXiv:1408.1113, https://arxiv.org/html/1408.1113, Proposition 3.10 (cyclic decomposition, primitive restrictions of period power, normalized invariant states), Section 5 (LLN, CLT, spectral covariance). Their companion *Open quantum random walks: reducibility, period, ergodic properties*, arXiv:1405.2214; DOI 10.1007/s00023-015-0396-y. Attal–Guillotin-Plantard–Sabot, *Central limit theorems for open quantum random walks and quantum measurement records*, establishes Poisson-equation covariance and CLT. Newton Loebens, *Recurrence criteria for reducible homogeneous open quantum walks on the line and on the grid*, https://doi.org/10.1007/s11128-026-05180-7, QIP 25:157 (2026), is actual prior for those line/grid subclasses; earlier Carvalho–Guidi–Lardizabal, arXiv:1607.07218, addresses site recurrence on the line. Neither low-dimensional criterion nor basic quantum Markov CLT is claimed new here.

Initial priority checks: direct source 2610.01844, direct Carbone–Pautrat 1408.1113, searches for open quantum random walk recurrence covariance rank, twisted Fourier peripheral subgroup, degeneracy coboundary, local limit theorem, and source ID across WRS/Luminary/APW/LTS/Diderot indexed web. Findings above, no exact all-irreducible covariance-rank Fourier-tube theorem located. Repository exact ID search yielded no hit. Specialty archive search indexes are imperfect; direct live archive checks are reported below. This note claims mathematical extension only, not historical first.


Additional directly verified prior: WRS-P004326-v1 gives reducible nearest-neighbor line return-map semialgebraic criteria; WRS-P000879-v1 gives a nonhomogeneous countably infinite continuous-time reducible decay counterexample; [WRS-P000736-v1](https://worldresearchstate.com/research/papers/WRS-P000736/v/1/) (Nov 30, 2026) gives a full-rank 2D Gaussian reducible example with an exceptional inaccessible parity-coset origin, strengthening the source Remark 5.4. These are credited, not matching the locally irreducible all-finite-range theorem. Direct WRS source/author and broad searches, Diderot and Luminary searches found no matching equivalent; priority remains provisional.

[Reachable-site/output-effect theorem](Reachable-Sites.md) gives exact support and Green classification.

## 2. Definitions and theorem

Coin Hilbert space H=C^h, h≥1. A finite index set J labels Kraus operators L_j and associated displacement s_j∈Z^d, with sum L_j* L_j=I. Repeated displacements and zero Kraus operators allowed. Start at origin with arbitrary coin density σ. At time n position law p_n^σ(x) is sum of Tr(L_w σ L_w*) over length-n words w with displacement x and L_w=L_{j_n}···L_{j_1}. Define unital Heisenberg and Schrödinger dual maps

T_θ(A)=Σ_j exp(iθ·s_j)L_j* A L_j, T=T_0,
T_*(σ)=Σ_j L_j σ L_j*.

Hypothesis: T_* irreducible, in the finite-dimensional CP-channel sense of no nonzero proper common invariant subspace of all Kraus operators. It has unique faithful invariant density ρ. First take primitive case: all nontrivial eigenvalues have modulus <1. Let p_j=Tr ρ L_j*L_j, m=Σ_j s_j p_j. For direction a∈R^d write d_j=a·(s_j−m), h_a=Σ_j d_j L_j*L_j. Define H_a Hermitian by (I−T)H_a=h_a and Trρ H_a=0. This is uniquely solvable also in the irreducible periodic case, since fixed-point space is scalars. Define real symmetric covariance form

a^T Σ a = Σ_j Trρ (d_j L_j+H_a L_j−L_j H_a)* (d_j L_j+H_a L_j−L_j H_a).

The displayed expression is linear-quadratic in a and nonnegative. Let R=rankΣ. In the primitive case put Θ={θ∈T^d: r(T_θ)=1}, T^d=R^d/(2π Z^d).

Theorem:
(i) Θ is a compact subgroup, each peripheral point has precisely one simple eigenvalue ζ_θ∈S¹, and eigenoperator U_θ is a unitary unique up to scalar phase. ζ is a continuous character. The Lie algebra E_0 of Θ equals kerΣ. For all real directions in kerΣ each nonzero-probability displacement satisfies |a·(X_n−nm)|≤2||H_a||, for every starting density and n.
(ii) Write E=kerΣ^⊥ and Σ_E positive definite restriction (empty determinant=1 when R=0). Put v_Θ=Hausdorff volume of Θ in its intrinsic flat dimension d−R, summing all components, with counting volume for finite Θ. Let ν normalized Haar on Θ and

 D_{n,x}(σ)=∫_Θ ζ_θ^n e^(−iθ·x) Trρ U_θ* Trσ U_θ dν(θ).

Then uniformly x∈Z^d and indeed uniformly all density σ,

 n^(R/2)p_n^σ(x) = [v_Θ/(2π)^(d−R/2) sqrt(detΣ_E)^(-1)]
   exp[−(P_E(x−nm))^T Σ_E^(-1) P_E(x−nm)/(2n)] D_{n,x}(σ)+o(1).

An empty-dimensional Gaussian equals one. This is a Fourier-tube local limit, not an assertion that the physical support fills an R-dimensional linear lattice.
(iii) For all irreducible T_* including arbitrary period, m,Σ as above are actual per-step asymptotic first and centered variance rates, X_n/n→m in probability, RMS speed |m|. For every σ the walk is spatially transient iff m≠0 or R≥3. If m≠0 probabilities of any finite set decay exponentially; if m=0 and R≥3 they are O(n^(−R/2)). If m=0 and R≤2, origin Green recurrence holds for every σ, and the origin projection is TOM recurrent. In fact there is a common integer P and c>0 with p_{Pn}^σ(0)≥c n^(−R/2) for all sufficiently large n and every σ. For primitive channels the local limit in (ii) holds; for periodic channels it holds for the primitive cyclic skeleton, yielding (iii).

## 3. Peripheral equality and subgroup

Use the Stinespring isometry Vψ=(L_jψ)_j. Then T_θ(A)=V* diag_j(e^(iθ·s_j) A)V, an operator-norm contraction. If T_θ(A)=ζ A, A≠0 and |ζ|=1, the difference T(A*A)−(T_θ(A))*T_θ(A) is positive by inserting the projection I−VV*. Its invariant-state trace is zero, hence it is zero because ρ faithful. Thus T(A*A)=A*A. The fixed-point space scalars implies A*A=cI with c>0, so A is a scalar times unitary U. Equality likewise means (I−VV*) diag(e^(iθ·s_j)U)V=0. Multiplying out:

 e^(iθ·s_j) U L_j = ζ L_j U.                         (3.1)

Consequently for any η and A,

 T_{θ+η}(A U)=ζ T_η(A) U.                              (3.2)

Right multiplication by U is an invertible isometry. Primitivity and similarity show each θ has exactly one simple peripheral eigenvalue and all others strictly inside unit circle; in particular U unique up to phase. Conversely (3.1) yields the eigenoperator equation. Composing two such unitaries and taking inverse gives the corresponding equations for θ+φ and −θ, respectively. Thus Θ subgroup and ζ character, [U] a projective unitary representation. It is closed by spectral radius continuity. Compactness of unitary group and uniqueness imply continuity of ζ and of [U] by subsequence convergence. The lifted tensor U⊗bar U is a continuous genuine unitary representation, independent of all choices of phase. No assumption about nonzero stationary Fourier phases was used.

## 4. Covariance degeneracy and exact Lie algebra

The simple eigenvalue λ(ta) of T_{ta} near 1 and corresponding eigenvector A(t) normalized by Trρ A(t)=1 are analytic, with A(0)=I. Differentiate T_{ta} A(t)=λ(t) A(t). First derivative gives λ'=i a·m and A'=iH_a. The second derivative traced against ρ gives

 λ''=−Σ_j (a·s_j)^2 p_j−2Σ_j (a·s_j)Trρ L_j*H_a L_j.

Thus −(log λ)''(0)=Σ_j d_j²p_j+2Σ_j d_j Trρ L_j*H_a L_j. This equals the quadratic form in Section 2: on expanding the squared operators, the mixed term from −L_j H_a is −2 Re Trρ h_a H_a, while the sum of plain commutator squares is 2Trρ H_a²−2 Re Trρ T(H_a)H_a=2 Re Trρ h_a H_a. They cancel exactly. The other mixed term is the one displayed. This also proves PSD rather than assuming it.

By faithfulness, a lies in kerΣ iff d_j L_j+[H_a,L_j]=0 for every j. Exponentiating the commutator yields U_t=e^(it H_a) and e^(it a·s_j) U_t L_j=e^(it a·m) L_j U_t. Hence ta mod 2π∈Θ for each t. Conversely every Lie-algebra direction a satisfies this entire one-parameter group inclusion; the unique analytic eigenbranch near t=0 then has modulus one by (3.2), so its log has zero real second derivative. Thus E_0=kerΣ, and H_a gives a completely explicit finite linear-system diagnostic: solve Poisson, check every commutator. Moreover [H_a,L_w]=−a·(Σ_w s_j−nm)L_w for each word by the product rule. If L_w≠0, this commutator eigenvalue is a difference of two eigenvalues of H_a in an eigenbasis, bounded by 2||H_a||. This proves the deterministic tube claim. It also shows why the active jump lattice can have larger rank than covariance.

For irreducible periodic channels, the analytic eigenvalue/eigenvector near 1 is still simple and the same derivatives hold (although other peripheral eigenvalues require cyclic treatment below). The same quadratic form is therefore well defined on the full channel. Section 7 shows it equals the actual variance rate.

Concrete example: take h=d+1, u_0=0,u_i=e_i, all r_i>0 summing to one, L_{ij}=sqrt(r_j)|j><i| assigned s_{ij}=u_j−u_i. The local channel sends every density to diag(r), hence primitive. Every path displacement telescopes to u_{j_n}−u_{i_0}; active lattice has rank d, m=0, Σ=0, origin return probability is positive bounded below for every n≥1 and every σ. Thus replacing covariance rank by active lattice rank wrongly predicts transience for d≥3 without A3.

## 5. Fourier tube and LLT

A closed subgroup of a finite-dimensional torus has finitely many components, each a translate of a connected rational flat subtorus. This standard structure follows from the annihilating lattice of characters or the closed subgroup theorem for compact Lie groups. In a sufficiently thin tubular neighborhood every torus point has a unique representation θ+η, θ∈Θ, η∈E, |η|<δ. Indeed the normal projected lattice of the identity component is discrete, and the finitely many translates have positive pairwise distance. The normalized Lebesgue measure of T^d in these coordinates is exactly (v_Θ/(2π)^d)dν dη, from flat orthogonal coordinates. This includes R=0 (whole torus) and R=d (counting Θ).

Near zero let λ(η) be the simple branch, Π_η its analytic rank-one projection. Compactness of a closed small normal ball plus the spectral gap gives uniformly T_η^n=λ(η)^n Π_η+O(q^n) in operator norm, q<1. A fixed resolvent contour around the remaining eigenvalues gives the bound. Outside the peripheral tube compactness and spectral-radius continuity similarly give a uniform exponential bound (one contour circle of radius q'<1 suffices, with uniformly bounded resolvent). Exact similarity (3.2) yields inside the tube

 Trσ T_{θ+η}^n(I)=ζ_θ^n[λ(η)^n C(θ,η,σ)+O(q^n)],
 C=Trσ [Π_η(U_θ*) U_θ].

At η=0, invariant normalization Π_0(A)=Trρ A I gives C(θ,0,σ)=Trρ U_θ* Trσ U_θ. The difference is O(|η|) uniformly because ||U_θ||=1, density traces bounded, and Π differentiable; no continuously chosen phase needed.

Fourier inversion for p_n follows by expanding T_θ^n(I) into words. On E, log λ(η)=i m·η−η^TΣ_Eη/2+O(|η|³), giving |λ(η)|≤exp(−c|η|²) for δ small. Substitution u=√nη and dominated convergence show the L¹(E) difference between the rescaled centered Fourier weight and exp(−u^TΣ_Eu/2) tends to zero. It remains true after multiplying by bounded C and its uniform O(|η|) approximation. The phase exp[−iη·(x−nm)] has modulus 1 for every x, so errors are uniform in x and σ. Integrating the normal Gaussian Fourier transform and then Θ gives (ii). For R=0 the normal integration is simply one and exponential error suffices. This also directly gives sup_x p_n(x)≤C n^(−R/2) without needing amplitude sign or divisibility assumptions. In dimension zero interpret n^0=1.

## 6. Positive amplitude, potential recurrence and drift

If m=0, ζ is trivial on the identity component: along a∈E_0 the commutator construction gives ζ_{ta}=exp(it a·m)=1. Since Θ/Θ^0 finite, choose P such that ζ^P=1 everywhere. Then for x=0 and n a multiple of P, D is independent of n and equals

 Tr[(σ⊗barρ) Q],  Q=∫_Θ U_θ⊗bar U_θ dν(θ).

The integrand is a genuine unitary representation. Haar average Q is the orthogonal projection onto its invariant subspace, which contains Ω=h^(−1/2)Σ_i e_i⊗bar e_i (vectorized identity). Therefore

 D≥<Ω,(σ⊗barρ)Ω>=Tr(σρ)/h≥λ_min(ρ)/h>0.

This is the needed uniform lower bound for arbitrary initial density, including pure states and nonzero stationary Fourier points. By (ii) centered rank R≤2 origin series diverges on an arithmetic subsequence, and R≥3 summability of every finite set follows from sup bound. TOM recurrence of P_0 follows because every nonzero u∈range P_0 gives a pure initial coin state after normalization, with same divergent site Green series. This is exactly source Definition 2.1.

For m≠0 tilt by θ=iεm. Then T_{iεm} positive weighted map and its near-one real eigenvalue equals 1−ε|m|²+O(ε²)<1, while all other eigenvalues remain strictly within unit disk by primitivity. Thus Eσ exp(−ε m·X_n)≤Cq^n, q<1. On any fixed finite K the exponential factor has positive minimum, giving exponential finite-set probability. This works rank0 as well. Ordinary CLT follows by the same expansion at θ/√n with centering nm. Differentiating the local exponential moment generating expression (uniform analytic remainder using complex neighborhood) gives E X_n=nm+O(1), Cov(X_n)=nΣ+O(1). Hence LLN in L² and RMS speed. In the transient cases every finite set is visited only finitely often almost surely by first Borel–Cantelli, but no converse ordinary almost-sure recurrence is claimed.

## 7. Irreducible periodic reduction, same per-step covariance

Use finite-dimensional cyclic decomposition, specifically Carbone–Pautrat Proposition 3.10. If channel has period p, orthogonal coin blocks H_i (i mod p) satisfy L_j H_i⊂H_{i+1}. Block restriction of the p-step channel is primitive, with normalized stationary phase state ρ_i=p P_iρP_i; the one-step channel maps ρ_i to ρ_{i+1}. Use every p-word as a separate Kraus operator on H_i with displacement sum. This is a finite-range p-step OQRW, satisfying our multiple-index hypotheses.

For arbitrary initial σ, the actual position path probabilities are an exact mixture of the diagonal-block initial densities with weights Tr P_iσ. Indeed each product maps distinct H_i to distinct H_{i+n}, so all off-block terms of L_w σ L_w* have zero trace. For stationary phase i compare the np-step displacement with the np-step displacement after a fixed j-step prefix (0≤j<p). The latter's unconditional law starts from stationary phase i+j; on the same path the two displacements differ by at most 2j max|s_k|, by bounded increments. Therefore skeleton mean rates m_i and covariance CLTs agree between all phases (first LLN and then centered CLT, whose common limit is unique under an O(1)/√n discrepancy).

To identify these parameters with the one-step formula, write T_θ^p restricted to the block diagonal algebra. Analytic eigenbranch λ(θ) near 1 of T_θ has analytic eigenvector A(θ), A(0)=I. Since T_θ maps cyclic diagonal blocks to cyclic diagonal blocks, projection onto the diagonal algebra commutes with it. Projecting A gives a nonzero analytic diagonal eigenvector near zero. On block H_i its component near identity is nonzero and is an eigenvector of the primitive skeleton's T_{i,θ} for eigenvalue λ(θ)^p. Consequently the skeleton's distinguished eigenbranch =λ(θ)^p; derivatives identify m_i=p m and Σ_i=pΣ directly, with the one-step formula of Section 4. This identification independently gives agreement across phases and is valid because block algebra powers use exactly p-word Kraus operators in each phase.

For each block the primitive finite-set and recurrence bounds hold uniformly over its starting density. In centered recurrent regime choose common integer multiple of the skeleton periods P_i; then at actual times p times this integer, all blocks have uniform positive lower return estimates. Mixtures preserve it. In transient cases, for general time t=np+j, if X_t in finite K then X_np lies in fixed finite enlargement K+B (bounded final j-step difference); sum over residues and finitely many phases preserves bounds. LLN and RMS speed follow for each phase from skeleton mean/covariance and uniformly bounded remainder; main covariance rate for actual residues also follows since Cov(X_np,Y_j)=O(√n) by Cauchy–Schwarz and Var(Y_j)=O(1), and mixture means differ O(1). Thus Cov(X_t)/t→Σ. Uniform in σ for fixed channel. TOM and site recurrence at any starting site by translation invariance.

## 8. Consequence and boundaries

The full irreducible phase is intrinsic covariance rank, not active jump lattice rank. The assumptions of Dhahri–Ko–Mukhamedov–Yoo A2 and A3 become structural conclusions with a corrected transverse dimension; A2's global prohibition of a nonzero stationary mode is unnecessary. Their nondegenerate primitive formula is recovered when R=d and Θ finite, with v_Θ=|Θ|. In the zero-drift case periodic phases are forced finite-image by the peripheral character, no imposed order required. The commutator criterion, deterministic tube and positive Haar tensor projection are the three key mechanisms. The conclusion is about source's potential recurrence, not measurement-induced first-return distribution or ordinary recurrence probability; no general asymptotic Green spatial profile off the supported lattice is claimed. Reducible channels require additional accessibility/entrance-coset analysis and may have a recurrent component inaccessible at original site. No claim for arbitrary reducible coins or arbitrary infinite-dimensional Hilbert space.

No external submission, publication or historical novelty claim authorized by this freeze. Two independent mathematical reviews and direct specialty priority check requested.

## Monitored trajectory recurrence

[Faithful reversed-mass CP renewal lemma](Monitored-Return.md) upgrades origin all-state Green divergence to almost-sure infinitely many returns under local coin irreducibility, without assuming global position-coin irreducibility. Earlier globally irreducible monitored-equivalence and first-return decomposition credited. Two independent cold reviews passed. For other target sites, recurrence is conditional on hitting once; no all-target accessibility claim or arbitrary reducible classification.

## Lean formalization of return-map algebra

[25 actual first-return and finite reversed-Kraus PSD mass declarations](ReversedReturn-Lean/README.md), independent module/importer replay. Verifies exact unique word decomposition, actual complex matrix prefix-free effect/mass bounds; infinite CP renewal and monitored recurrence probability remain prose.
