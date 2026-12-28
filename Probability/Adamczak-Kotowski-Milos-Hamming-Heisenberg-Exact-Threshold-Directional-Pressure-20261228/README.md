# Hamming Heisenberg sharp transition: conjectured beta=1, including critical absence of macroscopic cycles

Internally audited theorem, 28 December 2026. Two independent cold mathematical reviews passed. A direct finite-size trace convexity comparison proves the missing side of the 2018 conjecture with a sharper explicit finite-size error; the qualitative conclusion also follows from Bergamaschi (2023), as discussed below. Not externally peer-reviewed. The supercritical side is the source's existing difficult theorem, not a new proof.

## 1. Exact source and priority

R. Adamczak, M. Kotowski and P. Miłoś, *Phase transition for the interchange and quantum Heisenberg models on the Hamming graph*, arXiv:1808.08902v2 (22 March 2021), Ann. Inst. H. Poincaré Probab. Statist. 57(1), 273–325, DOI 10.1214/20-AIHP1079. Direct source https://arxiv.org/pdf/1808.08902 and https://arxiv.org/abs/1808.08902 .
On PDF p.3, Eqs. (1) and (3), the law of bridge configurations is the Poisson law B on E×[0,1), each unoriented edge rate beta/(n−1), multiplied by theta^{C(X)} and normalized. In the cycle-weighted case C(X) is the number of cycles of the chronological transposition product sigma(X), including singletons. H(2,n) has n² vertices and n²(n−1) edges. Theorem 1.1 proves
lim_{epsilon→0} liminf_{n→infty} P(C_max≥epsilon n²)=1
when beta>max(theta,theta^{-1})/2, in particular beta>1 at theta=2. Theorem 1.2 proves logarithmic maximal size when beta<min(theta,theta^{-1})/2, hence beta<1/4 at theta=2. Page 4 explicitly conjectures that the Heisenberg magnetic-ordering threshold is precisely beta=1. The discussion on pp.6–7 asks for a broader critical-value theory for arbitrary theta and other Hamming families. These are distinct questions.

Our direct theorem establishes the theta=2 macroscopic-cycle transition and rules out a macroscopic cycle even at beta=1. It does not prove logarithmic cycle sizes for the whole beta<1 interval, arbitrary theta, Poisson–Dirichlet cycle limits, or a finite-dimensional Euclidean lattice transition.

Prior: Tóth and Penrose independently computed the complete-graph spin-half pressure in 1990, as explicitly credited in J. E. Björnberg, *The free energy in a class of quantum spin systems and interchange processes*, arXiv:1512.06986, https://arxiv.org/pdf/1512.06986 . We use the elementary complete-graph spin decomposition rather than claim this prior calculation. The direct comparison is averaging the row and column quantum Hamiltonians in the convex log-trace-exponential, together with the exact product-state lower pressure and a cycle-color magnetization tail. Gibbs variational principle and angular momentum decomposition are standard.

Current screening was performed before the proof: live repository exact arXiv identifier 1808.08902 yielded zero at inspected current main 5666fb…; broad web searches for Hamming interchange, sharp critical Heisenberg beta one, Hamming free energy, row and column trace inequalities retrieved the source and complete-graph prior but no matching Hamming sharp threshold theorem. Direct WRS full-text search (13,837 PDF versions, 100,595 pages at time of check) for 1808.08902 returned zero; Hamming interchange yielded five pages in four unrelated PDF versions. Direct Project Diderot live search (330 listed papers) for Hamming found two unrelated results, ternary odd-distance codes and binary difference representations. Indexed Luminary query did not surface a relevant result. Subsequent direct WRS exact ID and interchange/Heisenberg, direct Evidence Press and Luminary, AIProofWatch homepage and indexed Hexagon/Diderot searches found no exact directional result; this is provisional. A stronger existing general theorem implying the qualitative conclusion was found by the second cold reviewer and is credited below.

### Strong general prior implying the qualitative threshold

Thiago Bergamaschi, *Improved Product-State Approximation Algorithms for Quantum Local Hamiltonians*, ICALP 2023, DOI 10.4230/LIPIcs.ICALP.2023.20, https://drops.dagstuhl.de/storage/00lipics/lipics-vol261-icalp2023/LIPIcs.ICALP.2023.20/LIPIcs.ICALP.2023.20.pdf , Theorems 1 and 4 (PDF pp.3 and 6), builds on Brandão–Harrow and proves arbitrary two-local bounded-strength Hamiltonian free-energy approximation by product density matrices with error O(N^{1/3}m^{2/3}), where N is the number of qudits and m the number of interactions, uniformly across temperatures as stated in the theorem. For fixed d Hamming, m=Θ(Nn), multiplying normalized Hamiltonian plus field by Θ(n) (or rescaling the inverse temperature), this yields normalized per-site error O(n^{-1/3}) after dividing back. A one-site field can be distributed uniformly across incident edges on a regular graph, preserving two-locality and bounded rescaled interaction strength. Product-state energy upper follows from Tr(ρ_vρ_w)≤(Trρ_v²+Trρ_w²)/2, then maximizing each site's entropy plus energy plus field; the uniform one-site product matches. Thus exact thermodynamic pressure and the absence of macroscopic cycles via the Rademacher coloring and exponential Chernoff are also logical consequences of this 2023 general theorem (not a claim that its author explicitly formulated or stated the Hamming conjecture). The directional trace argument supplies a separate elementary finite-size error O(log n/n), substantially sharper than O(n^{-1/3}), and hence sharper explicit subcritical/critical maximum-cycle upper bounds. Thus the conjecture's qualitative resolution is prior-derived from existing thermodynamic machinery; the explicit stronger elementary finite-size comparison is the distinct contribution. Complete-graph Tóth, Penrose and Björnberg prior remains as in parent note. No first logical proof-from-existing-general-theorems claim.

A second route uses Bergamaschi's full preprint [arXiv:2210.08680](https://arxiv.org/abs/2210.08680), Theorems 4.1 and 4.4, Eqs. (32), (48). For the normalized Hamming couplings, the 1-norm is O(N) and Frobenius norm is O(sqrt(N/n)); choosing the conditioning parameter of order N n^(-1/3) gives the same O(N n^(-1/3)) pressure error. The direct comparison here improves this to O(N log(n+1)/n). No first qualitative proof claim is made.

## 2. Theorems

Let d≥1 be fixed. Let G_n be the Cartesian product of d copies of K_n. Set N=n^d and place independent bridges on each edge at rate beta/(n−1) for time one. Let mu_{n,beta} be the tilted law of the resulting permutation with weight 2^{#cycles}. Write L_n for the longest cycle and M_n for its signed total magnetization obtained by an independently fair sign for each cycle, so that M_n=Σ_C epsilon_C |C|.

The missing-side theorem is:
- For every fixed beta with d beta≤2 and every fixed delta>0, there are c>0 and n_0 (depending on d,beta,delta) with P_mu(L_n≥delta N)≤4 exp(−c N) for n≥n_0. The same applies to |M_n| with prefactor two.
- More precisely, uniformly in 0≤delta≤1,
P_mu(L_n≥delta N)≤4 exp[−c N delta⁴ + C_{d,beta} N log(n+1)/n]
at d beta≤2, with a universal c>0. At d beta<2 one has the analogous bound with exponent −(2−d beta)N delta²/4 (and a possibly changed C).
- Consequently E_mu Σ_C |C|²/N²→0. For d=2 these statements, plus Adamczak–Kotowski–Miłoś Theorem 1.1 above, establish the exactly conjectured macroscopic threshold beta_c=1 and absence of macroscopic cycles at beta_c.

The pressure theorem is stronger in another direction. Let A_i=(n−1)^{-1}Σ_{e parallel i} T_e, where T_e swaps two spin factors of (C²)^{⊗N}, and M=Σ_v sigma_v^z, with single-site eigenvalues ±1. For every fixed beta≥0 and h∈R,
lim (1/N) log Tr exp(beta Σ_i A_i +hM)
= d beta/4 + max_{0≤x≤1} [ H((1−x)/2)+(d beta)x²/4+|h| x ],        (P)
where H(p)=−p log p−(1−p)log(1−p). This remains true for fixed d unequal side lengths n_i with min n_i→infty, using per-edge coordinate i rates beta_i/(n_i−1), and replacing d beta by a=Σ_i beta_i. All beta_i are fixed and nonnegative. The same macroscopic absence bound holds if a≤2 with error C Σ_i log(n_i+1)/n_i. This does not entail the supercritical giant-cycle probability for general d or unequal rates; the source gives that side only in its own d=2 setting.

## 3. Exact bridges and magnetization identity

For any finite graph, let T_e act as the swap on its spin tensor space. Given the independent Poisson bridges with rates r_e on time interval [0,1), let U_sigma be the permutation representation of their chronological product. By conditioning on the total Poisson count and then on its iid bridge edge labels,
E_B U_sigma= exp[Σ_e r_e(T_e−I)].
Indeed, conditional on k edges, the expected product, regardless of temporal direction convention, is (Σ r_e T_e /Σ r_e)^k. Summing over the Poisson count yields the displayed identity. The total spin M commutes with every T_e. In the ± computational basis, only constant spin labels along each cycle contribute to the trace:
Tr(U_sigma e^{hM})=Π_C (e^{h|C|}+e^{-h|C|}).
In particular Tr U_sigma=2^{#cycles}. Thus for the source's theta=2 tilted law and conditional independent fair cycle signs,
E_mu e^{hM_n}
= Z_n(beta,h)/Z_n(beta,0),
Z_n(beta,h)=Tr exp(beta Σ_i A_i+hM).                              (1)
The Poisson scalar exp(−Σ r_e) cancels exactly. No mean-field approximation appears in this step.

Conditional on the cycle partition, M_n has mean zero and variance Σ_C |C|². For a fixed configuration with L_n≥delta N, choose a largest cycle by an arbitrary deterministic tie-break and condition on every other cycle sign. Writing M_n=u±L_n, at least one sign gives |M_n|≥L_n because max(|u+L_n|,|u−L_n|)≥L_n. Consequently
P_mu(L_n≥delta N)≤2 P_mu(|M_n|≥delta N),                           (2)
and E_mu Σ_C |C|²=E_mu M_n². This avoids any inference solely from a nonanalytic pressure on the ordered side.

## 4. Directional operator comparison

For Hermitian matrices on a fixed finite Hilbert space, the function X↦log Tr e^X is convex. One proof uses the Gibbs variational principle:
log Tr e^X = sup_{rho≥0, Tr rho=1} [Tr rho X −Tr rho log rho].
It is a supremum of affine functions. Therefore
log Z_n(beta,h)
≤ (1/d) Σ_i log Tr exp(d beta A_i+hM).                            (3)
The right term for direction i factorizes exactly into n^{d−1} independent K_n tensor blocks. Define
Z^{cl}_m(a,h)=Tr_{(C²)^{⊗m}} exp[ a/(m−1) Σ_{u<v} T_{uv}+hΣ_u sigma_u^z ].
Then (3) proves N^{-1}log Z_n(beta,h)≤ n^{-1} log Z^{cl}_n(d beta,h).
For rectangular graphs with unequal fixed rates beta_i, put a=Σ beta_i. If a>0, use weights beta_i/a in the same convexity argument applied to X_i=a A_i+hM. Each term factors into N/n_i cliques, giving
(1/N) log Z_n ≤ Σ_{i:beta_i>0}(beta_i/a) (1/n_i)log Z^{cl}_{n_i}(a,h).   (4)
When a=0 the model is an independent spin product, so (P) holds directly.

For the matching lower pressure on any graph here, use the trial density rho=⊗_v rho_x with one-spin rho_x diagonal in sigma^z with eigenvalues (1+x)/2,(1−x)/2, signed x of the same sign as h. Entropy is N H((1−|x|)/2). The swap identity Tr[(rho_x⊗rho_x)T]=Tr rho_x²=(1+x²)/2 follows by direct expansion in the two tensor factors. Each vertex has n_i−1 neighbors in direction i, so
N^{-1}Tr rho beta Σ_i A_i= d beta (1+x²)/4
(or a(1+x²)/4 in the rectangular weighted case). The field term is |h||x|. The Gibbs variational lower bound gives
(1/N)log Z_n≥a/4+max_{0≤x≤1}[H((1−x)/2)+ax²/4+|h|x].              (5)
This bound is finite-size exact. At h=0,x=0 it gives
(1/N)log Z_n(beta,0)≥log 2+a/4.                                  (6)
This is also scalar Jensen in the tracial state, whose one-swap trace ratio is 1/2.

## 5. Clique upper bound, self-contained spin calculation

Let S=(S^x,S^y,S^z)=(1/2) Σ_{v=1}^m (sigma_v^x,sigma_v^y,sigma_v^z), the total spin. The Pauli matrices give
T_{uv}=(I+Σ_{j=x,y,z}sigma_u^j sigma_v^j)/2.
Squaring total spin, S²=3m I/4 + (1/2)Σ_{u<v,j}sigma_u^j sigma_v^j. Thus
Σ_{u<v}T_{uv}=S²+m(m−4)I/4,  M=2S^z.                             (7)
By the ordinary SU(2) spin decomposition, the possible spin-j components have j≥0, j≤m/2, with steps one and integer/half-integer depending on parity; S²=j(j+1), S^z weights −j,−j+1,…,j. If the multiplicity is d_j, each copy supplies one vector of S^z-weight j; the full weight-j space has dimension binom(m,m/2−j) in the computational basis. Hence d_j≤binom(m,m/2−j). Total dimension in each component is (2j+1)d_j.

For explicit justification of the decomposition used here, the standard finite-dimensional unitary spin representation is obtained by simultaneously diagonalizing the commuting selfadjoint S²,S^z and successively using raising/lowering operators S±=S^x±iS^y with (S^+)^*=S^−, [S^z,S±]=±S± and [S^+,S^−]=2S^z. Starting at a highest-weight vector S^+v=0 of weight j, these relations give Casimir j(j+1) and norms of successive lowerings proportional to (j+m_z)(j−m_z+1), hence a ladder terminating at −j. The orthogonal complement is invariant, permitting iteration. Because computational S^z weights are in −m/2,…,m/2, j has precisely the asserted range. This establishes the multiplicity bound without a representation-asymptotics theorem.

For x=2j/m, uniformly in j,
a/[m(m−1)] [j(j+1)+m(m−4)/4]
= a(1+x²)/4+O(a/m).
The binomial entropy bound binom(m,mp)≤exp[mH(p)] holds by comparison with total binomial probability one; endpoints follow by continuity. There are at most m+1 possible j and 2j+1≤m+1 magnetic weights. Summing over spin components yields
m^{-1} log Z^{cl}_m(a,h)
≤ a/4+max_{0≤x≤1}[H((1−x)/2)+ax²/4+|h|x]+C(1+a) log(m+1)/m.     (8)
The error may be chosen independent of h, since we maximized each magnetic contribution exactly by e^{2|h|j}. The upper/lower comparison (4),(5),(8) proves the asserted pressure (P), with explicit finite-size error. It also proves the equal-side finite-size analogue without any thermodynamic differentiability assumption.

## 6. Paramagnetic absence including beta=1

For 0≤x≤1, the binary entropy satisfies
H((1−x)/2) ≤ log2 −x²/2−x⁴/12.                                   (9)
For |x|<1 differentiate twice: the second derivative of entropy as a function of x is −1/(1−x²), whose power series has all negative coefficients, then integrate twice with derivative zero at x=0. Continuity covers x=1. Hence for a≤2
H((1−x)/2)+a x²/4 ≤ log 2−(2−a)x²/4−x⁴/12.
Combining (1),(6),(8) gives the finite-size normalized log mgf bound
N^{-1} log E_mu e^{hM_n} ≤ e_n+sup_{x≥0}(|h|x−x⁴/12),            (10)
where e_n=C(1+a)log(n+1)/n for equal sides and corresponding weighted sum in (4). The unrestricted supremum is C_0 |h|^{4/3} with C_0=3^(4/3)/4 (differentiate x³/3=|h|). For the exponential tail choose specifically h=delta³/3≥0. The supremum in (10) equals delta⁴/4, while h delta=delta⁴/3, leaving delta⁴/12. Chernoff upper and lower tails yield
P_mu(|M_n|≥delta N)≤2 exp[N(e_n−delta⁴/12)].
Via (2),
P_mu(L_n≥delta N)≤4 exp[N(e_n−delta⁴/12)].                         (11)
In strict subcritical phase a<2, the weaker quadratic entropy inequality similarly bounds the normalized log mgf by e_n+h²/(2−a); choose h=(2−a)delta/2 to get exponent e_n−(2−a)delta²/4. No restriction on finite h was needed.

For fixed beta with a≤2 and fixed delta>0, e_n→0, proving exponential absence. Since |M_n|≤N, convergence of M_n/N to zero in probability gives E M_n²/N²→0 by bounded convergence (or by integrating the tail). The bridge-color identity yields the corresponding cycle square-sum limit. One can also read from (11) the upper bound L_n=O_P(N (log(n+1)/n)^{1/4}) at a=2, and O_P(N (log(n+1)/n)^{1/2}) when a<2 is fixed. These are only upper bounds, not claimed sharp finite-scale cycle asymptotics.

For d=2 and a=2 beta, the result proves exactly the missing macroscopic-cycle-absence side β≤1. The source's Theorem 1.1 gives macroscopic cycles with the stated high-probability double limit for every beta>1. Thus 1 is precisely the sharp threshold in the original quantum Heisenberg/cycle-weighted model, including the critical no-macroscopic-cycle boundary. If the source magnetic-ordering conjecture is interpreted via the zero-field square magnetization/order parameter, E(M_n/N)^2→0 at and below 1 and its liminf is strictly positive for beta>1 by source Theorem 1.1 and E M_n²≥E L_n². The magnitude convention Pauli ±1 versus spin ±1/2 simply multiplies the squared physical magnetization by 1/4.

## 7. Boundaries of the result and audit targets

There is an important distinction between obtaining asymptotic pressure, positive spontaneous magnetization via derivative in external field, and proving macroscopic cycles in the original rigorously zero-field random measure. The pressure formula alone is not used to assert the latter in an unproved parameter regime. Here the source itself supplies the positive side for theta=2,d=2. Likewise, the method does not establish arbitrary real theta, spin ≥1 criticality, high-dimensional hypercube criticality (fixed small clique sizes), or lattice phase transitions.

Audit checklist: source's exponent 2^{C(X)}, rate beta/(n−1), singleton cycles, and Theorem 1.1 literal quantifiers; factor d in directional convexity; swap/Casimir constant m(m−4)/4; correct finite field and Poisson scalar cancellation; exact entropy quartic deficit including endpoints; conditioning a single largest cycle sign; no derivative inference for unproved supercritical side. Prior complete-graph pressure and general product-state approximation credited. Two independent cold mathematical reviews passed, and the exact direct-source checks were repeated; external validation and priority remain provisional.

## Major extension: exact sharp phase and zero-field order law on arbitrary high-degree weighted expanders

[All integer q theorem](All-Integer-Expander-Color-Law.md) proves the sharp strict critical threshold for every fixed Hamming dimension and all weak-edge weighted regular expanders, with exact color law and same-cycle probability. The proof uses conditional-product Gibbs near-optimality and expansion to obtain the zero-field law, not a field derivative. [Approximate regularity and Erdős–Rényi](Approximate-Regularity-ER.md) extends to all expected degrees≫log N. [Adjacent prior art](Additional-Prior-Art.md) credits all earlier general pressure and large-cycle existence results. Three cold audits for the general theorem, two for the companion; no ranked PD law or selected first-order critical mixture claim.

## Standalone manuscript and complete-graph coexistence window

[12-page general expander manuscript](Hamming-Expander-Color-Law.pdf) · [LaTeX source](Hamming-Expander-Color-Law.tex). Independently checked fidelity; no new theorem count. [Complete-graph finite-size first-order theorem](Complete-Graph-First-Order-Window.md) gives the exact shifted logarithmic coexistence window, explicit logistic mixture and within-well Schur row shape when q≥3, with ordered well selected at fixed critical degree. This resolves mixture weights on the complete graph only; the general expander theorem and standalone manuscript intentionally leave them unspecified. Prior static coexistence and earlier transforms credited; two cold mathematical audits passed.

## Lean verification of exact core mechanisms

[21 exact finite and scalar declarations](ColorAlignment-Lean/README.md) prove actual finite color averages and variance/Chebyshev, weighted finite symmetric alignment, critical Potts tie and stationary relation. Independent module+importer replay passed; the full stochastic/Haar/quantum tomography theorems remain prose.

## Continuous spin-half critical window: exact cycle scale

[Spin-half complete-graph critical theorem](SpinHalf-Critical-Cycle-Scale.md) proves the sharp N^{3/4} largest-cycle scale in probability at every finite scaled parameter τ, strong ranked ℓ² tightness and absence of Gaussian residual squared-mass dust. Prior spin quartic scaling/representation credited; no unique ranked-cycle law or Poisson–Dirichlet conclusion. Two cold mathematical audits passed and direct live prior checks found no matching result.

## Critical-cycle intensity and analytic Lean bounds

[Exact critical intensity](SpinHalf-Critical-Cycle-Intensity.md) establishes the expected point intensity for every mesoscopic positive length and all p≥2 power-sum expectations. Every ranked ℓ² subsequential limit is ℓ¹ almost surely with exact expected total mass; finite-N ℓ¹ norm diverges, and there is no ℓ¹ tightness or full PD law claim. [15 Lean quartic entropy and deterministic fourth-tail declarations](QuarticEntropy-Lean/README.md) independently check analytic components; stochastic critical window remains prose.
