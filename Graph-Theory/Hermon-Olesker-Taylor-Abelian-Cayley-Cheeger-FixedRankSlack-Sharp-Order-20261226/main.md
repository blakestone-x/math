# Sharp Cheeger scale for random Abelian Cayley graphs: multiscale Fourier cut and a necessary rank-slack correction

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `aa00bc582349ae0252e0cba76b6a0a20f288ede678e0be0ec18a83c40195bf2f`. 

Candidate, 26 Dec 2026. Primary Jonathan Hermon and Sam Olesker-Taylor, Geometry of Random Cayley Graphs of Abelian Groups, Ann Appl Probab 33 (2023) 3520–3562, DOI10.1214/22-aap1899, arXiv:2102.02801v2 https://arxiv.org/pdf/2102.02801, §8.2 PDFp33 Conjecture2: a universal lower order n^(-1/k) for Cheeger constant across finite groups, with k large, and explicitly conjectures square-root spectral gap order for their model. Source defines directed and undirected isoperimetry identically via additive symmetrization. Printed Conj2 omits rank slack; surrounding introduction considers connected whp random Cayley graphs, but even whp connectivity is insufficient for its literal lower bound. We give a negative answer to literal universal lower bound and a sharp positive repair for all finite Abelian groups with fixed proportional generator-rank slack (no density-one restriction on group order). In particular source Theorem E spectral gap order extends to all Abelian group orders under k−d(G) asymp k; their prior result and elementary Dirichlet/ Cheeger methods credited.

Direct source and Warwick accepted copy https://wrap.warwick.ac.uk/id/eprint/180922/ both confirmed. Later Hermon–Olesker-Taylor JEMS 28 (2026) 1913–1977 DOI10.4171/jems/1743, cutoff paper and its constant-expansion regime for nilpotent groups, explicitly credited; our theorem concerns also vanishing conductance k=o(log n), not first constant expander result. Conventional exact source/conjecture/Cheeger searches found main paper and later mixing/constant-expansion work, not the multiscale log small-ball proof or same all-order rank-slack theorem. Internal repo exact2102.02801 search zero, Olesker-Taylor conductance hits distinct arXiv2412.13109 degree robustness, recent relevant commit search zero at live main c11d98f5c6b60487b26b17c7f371c291cedf7a48 (repeat gate before release). Specialist priority provisional; no external peer review/Lean claim.

## 1. Exact scope
Let G be finite Abelian group of order n≥2 and d=d(G) its minimum generator number. Choose independent uniform g_1,...,g_k in G, with repetitions and identity allowed. Let P be directed random walk from x to x+g_j uniformly; its additive symmetric walk is from x along ±g_j uniformly over 2k labeled generator directions. Both have the same conductance
  h(S)=(1/(k|S|)) Σ_j #{x∈S:x+g_j∉S},
  h_*=min_{0<|S|≤n/2} h(S).
Indeed for each permutation shift g_j the number leaving S equals number entering S, hence reversal gives same. This exactly matches source normalized multigraph convention, including loops and multiplicity. Let γ=1−λ_2 of symmetric P, with γ=0 if disconnected. For every fixed δ∈(0,1) there are constants cδ,bδ,C>0 such that whenever d≤(1−δ)k,
  P(h_*<cδ n^(-1/k))≤C exp(-bδ k),                       (1)
while deterministically for EVERY k, G and generators,
  h_*≤C n^(-1/k),  γ≤C n^(-2/k).                         (2)
Consequently for k→∞ with fixed proportional slack both h_* and γ have orders n^(-1/k),n^(-2/k) respectively whp, with upper constant absolute. No restriction log k≪log n, so also covers larger k, although constant-expansion partial results are known. Lower γ follows by ordinary Cheeger h_*≤√(2γ). The probability estimate is unconditional and implies connectivity in same regime. For nonabelian group only the source universal conjecture counterexample (Abelian subclass suffices) is addressed; no positive theorem for general nonabelian.

## 2. Deterministic Fourier criterion for all cuts
Use additive notation, uniform Fourier characters χ∈Ghat, normalized transform fhat(χ)=n^-1 Σ_x f(x)overline(χ(x)). Write θ_j(χ)∈[-π,π] for principal argument of χ(g_j), with arbitrary sign at π. Let L≥2 real. Define multiscale character statistic
  B_L(χ)=(1/k)Σ_j log(1+L² θ_j(χ)²).

**Lemma.** Absolute C_0, for every nonempty S size≤n/2 there is nontrivial χ with B_L(χ)≤C_0 L h(S).

Proof. Put f=1_S, a=|S|/n∈(0,1/2], D(g)=E_uniform|f(x+g)−f(x)|. Because f Boolean, absolute diff=squared diff. By Parseval
  D(g)=2 Σ_(χ≠1) |fhat(χ)|²(1−Reχ(g)),
and W=Σ_(χ≠1)|fhat(χ)|²=a(1−a)≥a/2. Also triangle plus uniform translation gives D(rg)≤r D(g) for integer r≥1, and (1/k)Σ_j D(g_j)=2a h(S).

For any integer J≥1 and angle θ∈[-π,π],
  (1/J)Σ_(r=1)^J (1−cos(rθ))≥c min(1,J² θ²)             (3)
with absolute c>0. To verify: if J|θ|≥2π, geometric sum magnitude normalized ≤1/[J|sin(θ/2)|]≤π/(J|θ|)≤1/2, so left≥1/2. If J|θ|≤2π and J≥16, restrict r from ceil(J/16) to floor(J/8); there are at least J/32 such integers for J≥32, each |rθ|≤π/4 and r≥J/16, giving lower c J²θ². Finite 1≤J<32 use r=1 and 1−cosθ≥2θ²/π², with J bounded, so same absolute inequality. For 16≤J<32 already included finite. Thus all J.

Take dyadic J_l=floor(L/2^l), l=0,...,floor(log_2 L), all≥1, sum≤2L. For any |θ|≤π,
  log(1+L²θ²)≤C_1 Σ_l min(1,J_l² θ²).                 (4)
If L|θ|≤2, J_0≥L/2 gives RHS≥min(1,L²θ²/4), bounding log by fixed multiple. If L|θ|>2, the l with 2^l≤L|θ|/2 and J_l≥1 include every l≤min(floor(log_2(L|θ|/2)),floor(log_2 L)); since J_l≥L/(2·2^l), each has J_l|θ|≥1. Their count is ≥c log(1+L²θ²) (for θ>2, truncation loses only an absolute number, since |θ|≤π); all boundary constants absorbed by first term. This establishes (4).

Average D(rg_j) over r=1..J_l; upper J_l D(g_j). Fourier expression and (3) lower bound 2c Σχ |fhatχ|² min(1,J_l²θ_j²). Sum over l,j and divide k. By (4), obtain
  Σχ≠1 |fhatχ|² B_L(χ)
       ≤ (C_1/(2c)) (Σ_l J_l) (1/k)Σ_j D(g_j)
       ≤ C a L h(S).
Divide W≥a/2 to find one χ≠1 with B_L≤C_0 L h. Done.

This argument is stronger than using only one timescale of cosine eigenvalues; a low-boundary indicator simultaneously controls every dyadic powered-generator walk, whose spectral costs add up to a logarithmic small-ball statistic. It avoids a union over all 2^n cuts. The deterministic lemma is in the finite Abelian Fourier setting; no positivity assumption on f beyond actual indicator.

## 3. Uniform probabilistic lower bound for logarithmic character statistics
Fix δ∈(0,1), choose L=A n^(1/k) with A large depending δ as below. For a character χ of order m≥2, χ(g_j) are iid uniform m-th roots of unity because χ surjects onto its cyclic image. For t=1,
  E exp[-log(1+L² θ_j²)]=F(m,L)
   ≤(1/m)[1+2 Σ_(r=1)^floor(m/2) (1+(2π Lr/m)^2)^-1].
The even m antipodal point may be counted twice, safe upper. By decreasing-integrand sum≤integral 0..∞, this gives
   F(m,L)≤1/m+C/L.
Also bounding summands by (m/(2π Lr))² and Σ r^-2 finite gives
   F(m,L)≤(1/m)[1+C'(m/L)^2].                          (5)
Both constants absolute. By Markov inequality,
   P(B_L(χ)≤η)≤exp(η k) F(m,L)^k.                     (6)

Separate orders m≥L/B and 2≤m<L/B. Choose B≥2 large depending δ so log(1+C'/B²)≤δ log2/4. Choose η=δ log2/4>0. For m≥L/B, (5) first estimate ≤(B+C)/L, and there are at most n−1 nontrivial chars total. Union probability ≤n exp(ηk)((B+C)/L)^k = [exp(η)(B+C)/A]^k. Choose A≥max(2, 4 exp(η)(B+C)), giving ≤4^-k.

For m<L/B, number of characters exactly order m is at most m^d: because each determined by its images on a generating d-tuple, each image one of m-th roots even if not exact order. By (5) and (6), union over small orders at most
   [exp(η)(1+C'/B²)]^k Σ_(m≥2) m^(d-k)
      ≤ 2^(δ k/2) Σ_(m≥2) m^(-δk)
      ≤ Cδ 2^(-δ k/2)
for all k with δk≥2 (integral bound sum ≤2^-δk+2^(1−δk)/(δk−1)); finitely many smaller k adjusted in final bound. Thus except probability O(exp(-bδ k)), all nontrivial chars B_L>η. Deterministic lemma then all cuts h(S)>η/(C_0 L)=cδ n^-1/k. This proves (1). Important: rank slack used only for low-order chars; no arithmetic restriction on order n. Rigorously handles identities, repeated gens and rank d variable with k.

## 4. Matching deterministic upper bounds and spectral consequence
If L0=n^(1/k)≤2, h_*≤1 and γ≤2 prove (2) with enlarged constants. For L0>2 choose integer M≥L0/2 with M^k<n, e.g. ceil(L0)−1. Map each of n characters to k-tuple of normalized arguments in [0,1)^k on generators; split into M^k equal coordinate boxes. Two distinct chars fall same box; ratio χ≠1 has all principal angle distances≤2π/M. Symmetric walk eigenvalue at χ equals (1/k)Σ cos θ_j, hence
   γ≤(1/k)Σ(1−cos θ_j)≤2π²/M²≤8π² n^(-2/k).
This works also disconnected, where nontrivial eigenvalue1 yields γ=0, h_*=0. The standard Cheeger upper h_*≤√(2γ) (source explicitly cites) proves deterministic conductance bound. Conversely on event h_*≥cδ n^-1/k this same Cheeger inequality gives γ≥h_*²/2≥cδ² n^-2/k/2. Combined with upper, spectral gap correct order for ALL finite Abelian group-order sequences once k−d≥δk, extending Theorem E which states density-one order restriction with k−d asymp k, or stronger k−2d asymp k. Our argument does not determine asymptotic constant, law, diameter or mixing cutoff.

## 5. Literal Conjecture2 negative even when connected whp
Take G=(Z/2Z)^d, k=d+r(d), r(d)→∞ but r(d)=o(d), e.g. ceil√d. Then n=2^d, k→∞, log k=o(log n), and n^-1/k=2^-d/k→1/2. Random generators span G whp: a nonzero linear functional vanishes on all k independent gens with probability 2^-k, union over 2^d−1 functionals gives nonspanning probability ≤2^-r. Nevertheless every generating tuple under this parameter choice has h_*≤(r+1)/k→0. Indeed fix first d−1 generators, their span dimension≤d−1, so choose nonzero linear functional χ:F_2^d→F_2 annihilating these. Its kernel S is exactly half of G. A generator with χ(g_j)=0 does not cross cut; if χ(g_j)=1 every x∈S crosses. At most k−(d−1)=r+1 such gens, so h(S)≤(r+1)/k. Even non-generating tuples obey bound (and h_*=0). Therefore for any fixed positive c, event h_*≤c n^-1/k holds with probability1 eventually, violating Conj2's asserted arbitrary ε probability bound. This is not a trivial disconnected counterexample; fits connected whp setting. It also shows why a rank-slack or equivalent quantitative structural assumption is essential for a universal positive lower constant. We do NOT claim these parameters satisfy the source's stronger Theorem E rank assumption; the positive repair addresses exactly that natural regime.

## 6. Scope and outlook
Literal all-group Conj2 false; corrected positive order theorem entire finite Abelian class with d≤(1−δ)k for any fixed δ>0, no density-one restriction. It remains a question how to characterize sharp constants/order for rank slack vanishing, potentially depending on the low-order image character code structure. No claim exact positive theorem for nonabelian groups, arbitrary generator correlations, simple Cayley conditioning in dense duplicate regimes, or first Dirichlet/Cheeger/spectral Fourier methods. Source random multiset with iid generators used literally. All priority provisional.
