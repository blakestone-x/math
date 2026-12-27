# Exact graph cumulants and sharp worst-case Gaussian approximation for second-order regular designs

Internally independently audited same-program theorem; priority provisional. This is an explicit source-specific consequence of the PRIOR quantitative de Jong theorem, not a new general Berry–Esseen theorem. Parent Miglioli–Awan spectral comparison manuscript exact22638B, separately audited, remains distinct finite-design nonnormal approximation.

## Statement
Let h real symmetric canonical kernel on i.i.d. observations, E h²=1 (without loss normalize), κ=E h⁴<∞. Let G simple undirected deterministic n-vertex graph with m>0 edges, vertex degrees d_i, maximum Δ. Denote W=Σ_i binom(d_i,2) unordered wedges (two distinct adjacent edges), T number of unoriented triangles, C4 number of unoriented simple 4-cycles (not necessarily induced; count distinct edge cycles in K4). Write
 S=m^{-1/2}Σ_{ij∈E}h(X_i,X_j),
 κ₂=E[(E[h(X,Y)²|X])²],
 κ₃=E[h(X₁,X₂)² h(X₁,X₃)h(X₂,X₃)],
 τ₄=Σ_j μ_j⁴=Tr(H⁴),
where H kernel integral Hilbert–Schmidt operator, μ_j eigenvalues (already normalized sum μ²=1). Then E S=0, E S²=1 and exact
 E S⁴−3 = m^{-2}[m(κ−3)+6W(κ₂−1)+36Tκ₃+24 C4 τ₄]. (1)
In particular
 d_K(S,N(0,1)) ≤ C sqrt(κΔ/m + τ₄ C4/m²) ≤ C [sqrt(κΔ/m)+sqrt(C4)/m], (2)
capped by1. For r-regular G with m=nr/2:
 d_K(S,N(0,1)) ≤ C sqrt(κ/n + τ₄ r/n) ≤ C sqrt(κ/n+r/n). (3)
This is an improvement over the parent's direct smoothing normal rate n^{-1/8}+sqrt(r/n) and source dependency graph r=o(n^{1/3}) sufficient regime. It holds every regular feasible degree, even arbitrary triangular kernels with standardized κ bounded. It is optimal in worst-case graph/kernel sense: there exists one fixed finite-support rank-one canonical kernel with finite κ such that for every r≥1 and integer B≥1, on disjoint union of B cliques of r+1 vertices (n=B(r+1)), 
 d_K(S,N(0,1)) ≥ c B^{-1/2} ≥ c sqrt(r/n). (4)
Constants absolute for upper, fixed kernel for lower. Thus order sqrt(r/n) sharp across all regular graphs and one fixed kernel, including every diverging replication scale along feasible divisible n. No claim that every regular graph or every kernel attains this rate, nor that identical order necessarily holds studentized. Equation(2) retains stronger graph-specific C4 effect.

## Source and explicit prior
Miglioli–Awan *Incomplete U-Statistics of Equireplicate Designs: Berry-Esseen Bound and Efficient Construction*, current arXiv:2510.20755v5 Nov14 2026, https://arxiv.org/pdf/2510.20755v5, p3 explicitly asks finite-sample transition rate for second-order degenerate minimum-variance designs, p14 source sufficient r=o(n^{1/3}) and p23 simulations suggest extending to r=o(n^{1/2}). Their p19 equireplication exactly regular graph degree r, m=nr/2. Parent proof resolves full finite-design spectral surrogate, identifies m=o(n²) threshold even L², complete/intermediate limits; see exact22638B parent file and receipt. Source credits Weber/O'Neil–Redner classical weighted quadratic limits; Mikosch invariance and Bhattacharya–Das–Mukherjee–Mukherjee rank-one graph universality prior. 

**Essential prior input** Christian Döbler, *The Berry–Esseen bound in de Jong’s CLT*, Statist. Probab. Lett. 215 (2024), 110244, DOI10.1016/j.spl.2024.110244, arXiv:2307.03189v1 https://arxiv.org/html/2307.03189 Thm2.1 explicitly gives for normalized completely degenerate, not necessarily symmetric U-statistics of order p on independent variables:
 d_K(W,Z) ≤11.9 sqrt(|E W⁴−3|)+(3.5+10.8sqrt(κ_p))ρ_n,
where ρ_n²=max_i Σ_{J∋i}Var(W_J), κ_p only depends on p. It applies to incomplete nonsymmetric deterministic graph weights by taking omitted terms zero. Döbler–Peccati 2017 Wasserstein counterpart and de Jong 1987/1990 qualitative theorem credited. No claim new general normal approximation machinery. Our contribution is exact graph cumulant calculation, explicit optimal worst-case degree-rate application to actual source, and fixed-kernel matching lower. These may be implicit in classical weighted quadratic statistics; novelty provisional. Direct current source-specific indexed searches found no exact graph-degree rate statement; no first-priority certification. No new named count.

## 1. Exact diagram enumeration
For standardized kernel, each edge summand centered; distinct edges have covariance0 by conditioning on shared endpoint (or independence), so unit normalized variance. Expand fourth power. If any vertex occurs degree1 in the 4-edge multigraph (edges can repeat), condition on all other vertices: its unique h factor has zero conditional mean by canonical degeneracy, so term vanishes. Surviving possibilities:
(i) same edge repeated four times, m choices, contribution mκ;
(ii) two distinct edges each repeated twice, 6 word permutations per unordered pair. For disjoint pair expectation1 by independence; for adjacent pair expectation κ₂ by conditioning shared endpoint. Contribution 6(binomial(m,2)−W)+6Wκ₂.
(iii) triangle with exactly one doubled edge, all three vertices degrees 3,3,2. Three choices doubled edge and 4!/2!=12 orders each, expectation κ₃ independent of choice by iid/relabeling and symmetric h, total36Tκ₃. This sign need not be positive.
(iv) four distinct edges on four vertices forming simple 4-cycle, 4!=24 orders for each edge cycle, expectation τ₄ by kernel operator contraction. 
Exhaustiveness: all vertex degrees≥2 and total degree8 gives ≤4 vertices. Four vertices all degree2, hence either two disjoint doubled edges or simple 4cycle. Three vertices: degree pattern4,2,2 gives two doubled adjacent edges; pattern3,3,2 gives doubled triangle. Two vertices all same edge. No loops or parallel original edges. Subtract Gaussian baseline 3m²=3m+6 binomial(m,2) and divide m² to obtain (1).

For cycle expectation verify ∫h12 h23 h34 h41 = ||H²||_{HS}² =Σ μ⁴. Fubini legitimate absolute integrability by Hölder with four finite fourth moments. Kernel H²(x,z)=∫h(x,y)h(y,z)dP(y) exists a.e., Hilbert–Schmidt, standard contraction. κ₂≥1 by Jensen and ≤κ by conditional Jensen, |κ₃|≤κ by Hölder, τ₄≤(Σ μ²)²=1.

Related exact comparator identities, same setup: Gaussian spectral Q=(Σ_{i,j} λ_i(A) μ_j (Z_ij²−1))/(2 sqrt m) as parent. Trace A⁴=2m+4W+8C4 by closed-walk enumeration, so its fourth cumulant is τ₄(6m+12W+24C4)/m². Thus exact fourth cumulant discrepancy S vs Q is O(κΔ/m), independently of density. Likewise E S³=m^{-3/2}[m E h³+6T tr H³] (surviving one edge three times or triangle), Gaussian comparator third cumulant m^{-3/2} tr A³ tr H³=6 m^{-3/2}T tr H³, so exact discrepancy E h³/√m. These follow elementary moment expansion and Gaussian cumulants, not used as black-box convergence.

## 2. Prior-derived upper bounds
Apply Döbler Thm2.1 with order p=2, each Hoeffding component W_{ij}=h(X_i,X_j)/√m if edge, 0 otherwise. Fully degenerate in both variables, total variance1, L⁴ finite for each n. Influence²=d_max/m exactly. W≤m(Δ−1) since Σ_i d_i=2m; T≤W/3 because each triangle uses three wedges. From (1),
 |E S⁴−3|≤C κ(1/m+W/m²+T/m²)+24 τ₄ C4/m²
 ≤C κ Δ/m +24 τ₄ C4/m²,
using κ≥1 and Δ≥1. This proves (2) after adding influence root. For r-regular, tr A²=2m, operator norm r (rows all r and symmetric adjacency), hence tr A⁴≤r² tr A²=2mr². Each simple 4cycle contributes eight distinct closed walks, so C4≤mr²/4. Substitute Δ/m=2/n, C4/m²≤r/(2n), giving (3). The constants do not depend on n,r, kernel rank; κ is the standardized fourth moment.

This formula distinguishes graph-specific spectral sparsity: if graph family has C4=O(r⁴), bound O(sqrt(κ/n)+sqrt(τ₄)r/n), better than worst-case sqrt(r/n). We do not assert universal existence of such graphs every n,r or matching per-design lower.

## 3. Matching worst-case lower, fixed kernel
Choose X real with P(X=2)=1/5, P(X=−1/2)=4/5. Then E X=0, E X²=1, E X³=3/2, E X⁴=13/4. Kernel h(x,y)=xy is symmetric canonical variance1, κ=(13/4)² finite. For clique K_{r+1} define U_r=binomial(r+1,2)^{-1/2} Σ_{i<j}X_i X_j, r≥1. Its mean0 variance1. Surviving cubic terms: same edge three times contributes (EX³)² per edge; each triangle contributes six products with each vertex degree2, expectation1; all other edge patterns have degree1. Hence
 m₃(r)=E U_r³=[m_r (9/4)+6 binomial(r+1,3)]/m_r^{3/2}, m_r=r(r+1)/2.
At r=1 m₃=9/4. For r≥2 triangle alone gives 6 binomial(r+1,3)/m_r^{3/2}=2sqrt2 (r−1)/sqrt(r(r+1)), bounded below by positive constant. Uniform upper m₃ and fourth moment bound follow from (1) and clique counts (or bounded input plus moment diagram). Explicitly W=O(r³), T=O(r³), C4=O(r⁴), m_r²∼r⁴, cumulant absolute uniformly bounded, including r=1. Thus there are universal c0,C0>0 for this fixed kernel with c0≤m₃(r)≤C0, E U_r⁴≤C0 all r≥1.

On B disjoint cliques the full S equals B^{-1/2}Σ_{ell=1}^B U_r^{(ell)} independent identically distributed. We prove uniform lower dK≥c/√B for every r,B, avoiding a triangular Edgeworth condition. Let φ_r(u)=E e^{iu U_r}. Taylor with bounded fourth moment uniformly in r yields
 φ_r(u)=1−u²/2−i m₃(r) u³/6+O(C0 u⁴).
For real |u|≤u0 sufficiently small, principal logarithm around1 gives
 log φ_r(u)=−u²/2−i m₃(r)u³/6+O(C u⁴)
uniformly r (quadratic log error O(u⁴)). For t∈[t0,2t0], fixed sufficiently small t0>0, set u=t/√B. Then characteristic function Φ_{r,B}(t)=φ_r(t/√B)^B=
 exp(−t²/2−i m₃(r)t³/(6√B)+O(Ct⁴/B)).
Choose 2t0≤u0 and C(2t0)≤c0/12, so imaginary logarithmic part is negative and magnitude between c0 t³/(12√B) and C' t³/√B uniformly B≥1. Also choose t0 small enough upper magnitude≤1; real logarithmic part bounded below by fixed −C. Hence Im Φ_{r,B}(t)≤−c t³/√B for every t in interval, with absolute c>0.

Pick fixed nonnegative nonzero smooth w compactly supported inside (t0,2t0); f(x)=∫w(t)sin(tx)dt is real odd Schwartz (Fourier transform of smooth compact support), with ∫|f'|<∞. Standard normal has E f=0, whereas by Fubini E f(S)=∫w Im Φ≤−c'/√B. For any two CDFs, integration by parts against absolutely integrable f' and f→0 at infinity gives |Ef(S)−Ef(Z)|≤dK(S,Z)∫|f'|. This proves lower (4) uniformly including B=1. No requirement r→∞, smooth input or density, and no Edgeworth theorem or lattice issue. For each feasible r,n divisible by r+1, graph demonstrates attained order. Since B^{-1/2}=sqrt((r+1)/n) comparable to sqrt(r/n) for r≥1, worst-case upper sharp for fixed κ.

## 4. Boundaries
The graph-cumulant identity and rate are not a new general de Jong bound; prior explicit theorem indispensable and credited. Normal comparison distinct from full finite-design spectral crossover parent n^-1/14 bound. The strengthened normal rate does not automatically transfer to studentized statistic with the same exponent; retain parent valid studentized rate unless separately established. Our examples establish worst-case order only; some regular graphs/kernels have much smaller distance, no optimal per-design claim. No higher-order kernel result or data-dependent graph claim, no practical inferential validation. Independent audit needed for enumeration, exact prior applicability and uniform Fourier lower.