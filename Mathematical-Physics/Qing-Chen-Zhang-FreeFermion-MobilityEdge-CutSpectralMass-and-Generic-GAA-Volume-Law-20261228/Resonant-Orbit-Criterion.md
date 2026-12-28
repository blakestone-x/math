# Free fermion quenches with arbitrary spectral resonances: exact random-product volume criterion and fully balanced simple-spectrum counterexample

Internally audited companion manuscript; historical priority provisional. This is a companion to the Energy lane's structural theorem (distinct nonzero gaps) and actual generalized Aubry–André theorem, not a refutation of the latter. Source Qing–Chen–Zhang, arXiv:2506.18076v2 https://arxiv.org/html/2506.18076v2, published PRB 113, 064308 DOI https://doi.org/10.1103/9kdg-m6yg. Source numerically relates persistent entropy after quenches from product states to extended eigenmode abundance. Our finite arbitrary Hermitian counterexample deliberately has long-range complex hopping and an arithmetically resonant spectrum; it does not purport to obey the real nearest-neighbor quasiperiodic model.

Prior: the Slater determinant restricted correlation entropy formula (Peschel 2003, Peschel–Eisler 2009), variance/spectral entropy comparisons (Klich 2006), elementary dephasing, finite-group Fourier/Dirichlet interpolation and Schur–Horn concavity are classical. Also credit the Energy parent note in Spectral-Cut-Mass.md, in particular its exact fixed-size occupation variance identity and distinct-gap lower theorem. This note generalizes the first identity to an explicit coherent gap-block criterion; the balanced counterexample establishes that the gap restriction in the latter theorem cannot be dropped for arbitrary Hermitian matrices. Direct live WRS Dec28 13,749 works: source 2506.18076 0, free fermion quench 0, Aubry Andre 0, resonant entanglement 0, fractional translation 16 unrelated papers (fractional heat, hard-wall quantum walk, stability etc.), entanglement volume law 9 unrelated titles; direct Diderot 330 free-fermion alias zero. Conventional searches for equally spaced spectrum, quench, linear dispersion, fractional translation, random product and eigenfunction cut mass retrieved general free-fermion quench literature but no exact same criterion and finite all-product example. A continuum chiral linear-dispersion translation is a familiar mechanism, e.g. the continuum translation discussion of PRB84,085146 (2011); no novelty claim for Fourier interpolation itself. The linear sawtooth, translation-logarithm Hamiltonian is the classical nonlocal SLAC construction; see Beenakker et al., *Tangent Fermions* (2023), DOI https://doi.org/10.1002/andp.202300081 §3.4 Eqs. 16–18. No new Hamiltonian claim. Source and attribution remain conditional, not a claim of first use of linear propagation.

## 1. General finite setting and spectral invariant

Let L≥2, H be any Hermitian L×L matrix, E_r distinct spectral values and Π_r the associated orthogonal eigenspace projections, so H=Σ_r E_rΠ_r; eigenvalue multiplicities arbitrary. Let A be any site subset, P its coordinate projection, and e_x the standard site basis. For time t let U=e^{-itH}, Q(t)=U* P U, and p_x(t)=Q(t)_{xx}=||P U e_x||². Define the set of distinct gap values as Γ={E_r−E_s}; for ω∈Γ define

 G_ω=Σ_{r,s:E_r−E_s=ω} Π_r P Π_s,
 g_ω(x)=(G_ω)_{xx}.

Then G_{−ω}=G_ω*, g_{−ω}=conj g_ω, and p_x(t)=Σ_ω e^{itω}g_ω(x). Let overline denote infinite-time Cesàro mean. Define the exact nonnegative coherent mixing score

 M(H,P)=Σ_x [g_0(x)(1−g_0(x))−Σ_{ω≠0}|g_ω(x)|²].             (1)

Every per-x summand is nonnegative and equals overline p_x(1−p_x) by direct orthogonality of distinct exponential frequencies. In particular M≤L/4, without any endpoint, independence or rational-gap condition. This formula is basis-invariant within eigenspaces and groups all terms of the same frequency **before** taking a square; alternatively it can be evaluated by finite exact matrix algebra. It is not the incoherent sum over ordered eigenvectors when distinct pairs share a gap.

For a random initial site Slater determinant whose occupied set I is uniformly distributed among all N-subsets, 0≤N≤L, put κ=N(L−N)/(L(L−1)). Let C_I(t)=U P_I U*, C_A its orthogonal compression to A, h(z)=−z log z−(1−z)log(1−z), S_I=Tr h(C_A), V_I=Tr C_A(1−C_A). Then exactly

 E_I overline V_I = κ M(H,P),                               (2)
 2 κ M(H,P) ≤ E_I overline S_I ≤ C sqrt(|A| κ M(H,P)),        (3)

where C is an absolute finite constant. Thus, on sequences L→∞ with N/L bounded away from zero and one, E_I overline S_I=Θ(L) iff M=Θ(L), and E_I overline S_I=o(L) iff M=o(L), including corresponding subsequences. The volume iff works without an a priori macroscopic-cut condition: M=Θ(L) forces |A|=Θ(L) and |A^c|=Θ(L), since instantaneous Σ p(1−p)≤min(|A|,L−|A|). Initial occupancy concentration from the parent survives unchanged: for any x>0 and 1≤N≤L,

 P_I(|overline S_I−E_I overline S_I|≥x) ≤ 2exp(−x²/(32N(log 2)²)).       (4)

Consequently positive-density volume and zero-density subvolume equivalences hold also in probability with respect to the initial random subset, and those concentration bounds allow almost-sure counterparts along ordinary increasing integer sizes by Borel–Cantelli. No instantaneous-time probabilistic concentration is claimed.

Proof: purity gives V_I=||P C_I(I−P)||_HS², where the I in I−P here denotes identity, not the occupied set. If a∈A,b∉A then C_ab=Σ_x η_x U_ax conj U_bx, with η_x occupancy indicator. Orthogonality Σ U_ax conj U_bx=0 and fixed-size sampling Eη_x=N/L, Eη_xη_y=N(N−1)/(L(L−1)) for x≠y imply E|C_ab|²=κΣ_x|U_ax|²|U_bx|². Sum over a,b and then time average, giving (2) by (1). Scalar inequality 2z(1−z)≤h(z)≤C sqrt(z(1−z)) and Jensen/Cauchy Schwarz yield (3). The entropy mean exists as a continuous function on the compact closure of the one-parameter phase subgroup (finite Fourier polynomial uniform approximation via Stone–Weierstrass). A swap of a selected and unselected site changes C_A by rank≤2, hence its eigenvalue cumulative counts by at most two and trace entropy by at most 2 TV(h)=4log2. Reveal the ordered sample without replacement; two possible next choices couple by swapping the labels in the remaining suffix, so the same difference bound holds on conditional means. Azuma with N bounded martingale increments 4log2 proves (4). No gap restriction in any step.

## 2. Spectral-cut necessity and a broad quantitative sufficient condition

Define the dephasing D=G_0=Σ_r Π_r P Π_r and the invariant spectral cross-cut mass

 B=Tr(P)−Tr(D²)=Σ_{r≠s}||Π_r P Π_s||_HS² ≥0.                 (5)

For simple spectrum this is the parent's Σ_α a_α(1−a_α), a_α=||P ψ_α||². In general (5) is canonical, unlike a choice of eigenbasis in a repeated eigenspace.

One always has M≤2B. Indeed D_{xx}=g_0(x)∈[0,1]. Dropping the nonzero frequencies in (1) and using g_0(1−g_0)≤1−g_0 for x∈A and ≤g_0 otherwise gives M≤2[|A|−Tr(PD)]. The dephasing is an orthogonal Hilbert–Schmidt projection and Tr(PD)=Tr(D²), establishing the bound. Also Σ_x g_0(x)(1−g_0(x))=Tr P−Σ_x D_{xx}²≥B, since D is Hermitian.

For simple spectrum set d=max_{α,x}|ψ_α(x)|² and m=max_{ω≠0}#{(r,s):E_r−E_s=ω}. By Cauchy–Schwarz within each coherent gap,

 Σ_x Σ_{ω≠0}|g_ω(x)|²
 ≤m Σ_{r≠s}|⟨ψ_r,Pψ_s⟩|² Σ_x |ψ_r(x)|²|ψ_s(x)|²
 ≤m d B.

Consequently

 max(0,1−m d) B ≤ M ≤2B.                                   (6)

In particular fully delocalized eigenvectors satisfying d≤K/L for fixed K and gap multiplicity m=o(L) recover the B-based volume iff criterion even for multiply resonant spectra. More generally any uniform md≤1−ε suffices. Distinct-gap theorem of the Energy parent is stronger in its own setting because it has no d hypothesis; (6) is only an additional convenient sufficient condition. There is no claim all spectra with md≥1 fail.

## 3. Perfectly cut-balanced simple spectrum can have only polylogarithmic entropy, for every site product and time

Take even L≥4, sites x∈Z/LZ, A={0,...,L/2−1}. Let Fourier eigenvectors ψ_j(x)=L^{-1/2}exp(2πijx/L) and distinct real eigenvalues E_j=2π j/L for j=0,...,L−1. Thus ||H||≤2π, every eigenvector is flat and exactly half-balanced, B=L/4, IPR=1/L, and spectrum simple. The gap multiplicity max is L−1. Time evolution is the exact continuous fractional cyclic shift:

 U(t)_{ax}= (1/L)Σ_{j=0}^{L−1} exp[2πij(a−x−t)/L].         (7)

For t integer this is a literal cyclic shift up to choice of orientation. For arbitrary t choose integer k nearest t and s=t−k∈[−1/2,1/2]. Let z=a−x−k mod L and dist_L(z,0) its circular integer distance. Uniformly in s and L,

 |U(t)_{ax}|² ≤ C_0/(1+dist_L(z,0))².                     (8)

To verify it, if dist=0 use trivial |U_ax|≤1. Otherwise from the geometric sum, |U_ax|=|sin π(z−s)|/[L |sin(π(z−s)/L)|], with removable singularities handled by continuity. Circular distance to LZ of z−s is ≥dist_L(z,0)−1/2 ≥dist/2; |sin πu/L|≥2 dist(u,LZ)/L. Thus the denominator ≥dist and numerator ≤1. For integer s=0, the zero off-diagonal entries also satisfy (8). Take C_0=4 or larger fixed constant.

Write y=x+k mod L. If y∈A let δ_x be the circular distance from y to A^c (a positive integer), otherwise distance to A. Then

 1−p_x(t)≤C_1/δ_x when y∈A, and p_x(t)≤C_1/δ_x when y∉A,

because in the sum over the opposite half all distances ≥δ_x and there are at most two points per distance; use Σ_{r≥δ} (1+r)^{-2}≤1/δ. For each positive δ at most four y have that distance to the opposite half. Thus

 Σ_x p_x(t)(1−p_x(t)) ≤ C_2 log(L+1)
 and
 Σ_x h(p_x(t)) ≤ C_3 log²(L+1),                              (9)

uniformly for every t. Indeed, q=min(p,1−p)≤min(1/2,C_1/δ); for large δ the scalar bound h(q)≤q(1−log q)≤C_4 log(δ+1)/δ holds by monotonicity on q≤1/2, and the finitely many remaining δ contribute O(1).

Now let I be **any deterministic subset**, arbitrary particle number. Let V be the L×|I| isometry with columns U e_x,x∈I. Then C_A=(PV)(PV)* restricted to A, and its nonzero eigenvalues equal those of the occupied-orbital Gram matrix G=(PV)*(PV)=V*PV (including zeros with h(0)=0). Its diagonal is (p_x(t):x∈I). For a Hermitian G with spectrum in [0,1], the Schur–Horn theorem (or just spectral theorem and concavity of h row-by-row) gives Tr h(G)≤Σ_{x∈I} h(G_xx). Consequently

 sup_{I⊆Z/LZ} sup_{t∈R} S_I(t) ≤ C_3 log²(L+1)=o(L).       (10)

This includes the aligned domain wall, Néel, every random half-filled input and every arbitrary deterministic input. It proves that maximally balanced extended eigenvectors and simple spectrum alone do not force a volume law: the nonzero-gap requirement of the distinct-gap cut-balance theorem cannot be replaced by simplicity of eigenvalues only. It also shows why counting degenerate gaps after squaring instead of before can miss essential cancellations. This counterexample has bounded operator norm, albeit long-range complex hopping.

For completeness, its random fixed-density mean variance scale is exactly logarithmic rather than merely O(log L). To see a matching lower on (1), take t modulo the integer shift with s∈[1/4,1/3]. For any integer circular distance r with 1≤r≤L/2, (7) and sin upper bound give |U_ax|² ≥ c/(1+r)² (numerator |sin πs|≥sin π/4). The entry with a=y has |U_yx|²≥c because L|sin(πs/L)|≤πs. For y in A located δ points from one boundary and δ≤L/8, choose the δ consecutive points in the other half immediately across that boundary at circular distances δ,...,2δ−1. Their total probability is at least c'/δ, while p_x≥|U_yx|²≥c. Thus p_x(1−p_x)≥c''/δ, and summing δ=1,...,⌊L/8⌋ gives c'''log L for these fractional times. Translation of k merely permutes x; over a long period a positive fraction of t have s∈[1/4,1/3]. Therefore M=Θ(log L), so E_I overline V_I=Θ(log L) for fixed-density random inputs and E_I overline S_I≥c log L. The upper O(log² L) is not claimed sharp for entropy.

## 4. What is and is not claimed

(1)–(4) are an exact volume/subvolume criterion for arbitrary finite Hermitian generators and fixed-density random site products, allowing spectral multiplicities and arbitrarily resonant gaps. (6) is an easily checked sufficient extension of the distinct-gap regime. (10)–(9) are a strong all-input counterexample illustrating that B alone fails absent additional spectrum hypotheses. No conclusion is drawn about the actual source real nearest-neighbor generalized Aubry–André matrix (which the Energy lane treats separately), no physical local Hamiltonian limit, no gap-ratio universality, no interacting quantum system, no general entropy-density limit, and no first-priority claim for standard Fourier translation or Gaussian state identities. Two independent mathematical/source audits passed; direct specialty checks found no exact matching theorem. Historical priority remains provisional.