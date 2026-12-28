# Exact low-frequency integrated density of states for the independently disordered spring–mass chain

Two independent mathematical/source audits passed. No physical implementation or performance claim. Direct WRS/Diderot source and relevant alias searches and conventional broader searches found no exact matching double-heavy result; external review and historical priority remain provisional.

**Prior boundary:** The source’s Eq. 116 gives an exact *one-heavy* coefficient, credited to Stephen–Kariotis (1982), with an independent direct 2024 Bernard–Le Doussal–Rosso–Texier exact density formula and known mass/resistance duality. The one-heavy exponent, phase and coefficient are prior; the contribution is rigorous transfer to arbitrary regularly varying laws (including index-one divergent mean) and the exact universal implicit double-heavy coefficient and real-axis relation. See [mandatory detailed prior editorial](Prior-One-Heavy-Constant.md).



## 1. Source and prior distinction

Maximilien Bernard and Christophe Texier, *Disordered harmonic chains with random masses and springs: a combinatorial approach*, arXiv:2506.18693v2 (5 Feb 2026), https://arxiv.org/pdf/2506.18693 ; Physical Review E DOI10.1103/bc9p-fhyz, https://journals.aps.org/pre/abstract/10.1103/bc9p-fhyz. The authors explicitly describe their formula for the complex Lyapunov exponent as approximate. Their Section VI derives low-frequency power laws and several logarithmic phases for independent Pareto-type masses and reciprocal spring constants. In particular Eqs. (135)–(142) give the two-heavy exponent η=(1/µ+1/ν)^−1 and an approximate analytic coefficient via their approximation and analytic continuation. Eqs. (117)–(134) treat one-heavy and marginal phases. Source credits earlier single-heavy exponent work including Bernasconi–Schneider–Wyss, Z Phys B 37 (1980)175–184 and Stephen–Kariotis, Phys Rev B26 (1982)2917–2925. Their finite-mean leading Debye behavior is classical. None of those exponents or basic phase distinctions is claimed new here. The contribution is an exact (implicit universal constant) asymptotic for **the actual integrated density of states** in all independent finite-mean or regularly varying infinite-mean mass and reciprocal stiffness classes, not just Pareto and not via the source's approximation. It gives an error-certified finite-length definition of the constant, as well as all finite-volume eigenvalue-count moment convergence at continuity thresholds. It does not prove the source approximate coefficient equals the true constant or give a pointwise density or positive-energy Lyapunov asymptotic.

Mandatory mathematical prior: Alessandra Faggionato, *Spectral analysis of 1D nearest-neighbor random walks and applications to subdiffusive trap and barrier models*, EJP17 (2012), no.15 DOI10.1214/EJP.v17-1831, arXiv:0905.2900v3, https://arxiv.org/pdf/0905.2900. Theorem2.1 is a general spectral convergence criterion for generalized strings under speed measure convergence in resistance coordinates; Theorem2.2 gives annealed two-sided counting asymptotics for selfsimilar speed measures; Theorems2.3 and2.5 apply to trap and barrier models separately. Our trace-operator proof below is a self-contained version of the classical string eigenvalue convergence needed here, not a new general string theorem. The joint independent mass/resistance scaling, bounded-defect exact intensity, and uniform count moments are the specifically combined ingredients. General Krein string, Dirichlet splitting, regular-variation limit theory, and Thouless transforms are classical; see also Kotani 1976 DOI10.2977/prims/1195190725, classical disordered string examples, and Comtet–Tourigny 2017 arXiv1601.01822. Preliminary conventional searches for double-stable random spring–mass exact IDOS and joint trap/barrier spectrum found prior exponent work, general Faggionato theory, and related random models, not an exact match for the following combined theorem. Exact repo query 2506.18693 returned no result. Live specialty priority check pending. No first historical discovery claim.

## 2. Model and deterministic definition of the constant

Let r_j=1/K_j>0, m_i>0 be iid within each family and the two families independent, each finite almost surely. On vertices 0,…,N with fixed u_0=u_N=0, the positive Dirichlet eigenvalues λ_j^{(N)} are those of the pair
 Q_N(u)=Σ_{j=0}^{N−1} (u_{j+1}−u_j)^2/r_j,
 M_N(u)=Σ_{i=1}^{N−1} m_i u_i².
 This is precisely squared frequency in the source harmonic eigenvalue equation. Define D_N(x)=#{j:λ_j^{(N)}≤x}; microscopic IDOS per lattice site is ℕ(x)=lim_{N→∞} E D_N(x)/N, shown below also almost surely.

Assume each positive law X=r or m lies in one of these classes:
 (A) finite positive mean; choose norm c_n(X)=n EX and assign effective index α_X=1.
 (B) tail P(X>t)=t^{-α_X}ℓ(t) with 0<α_X<1; choose c_n so n P(X>c_n)→1.
 (C) tail P(X>t)=t^{-1}ℓ(t) with infinite mean; assign α_X=1 and choose c_n asymptotic solution c_n=n E[min(X,c_n)].
 All norm functions can be chosen regularly varying in n with index 1/α_X and asymptotically nondecreasing (indeed a monotone representative exists); the choice is unique up to asymptotic equivalence. Denote a_n=c_n(r), b_n=c_n(m), α=α_r, β=α_m, κ=1/α+1/β, η=1/κ. Let n(x) be an asymptotic inverse integer scale determined by x a_{n(x)} b_{n(x)}→1 as x↓0. The index of n(x) at zero is −η.

Define two independent increasing processes R(t), M(t) for t≥0. For α<1, R is stable subordinator with Lévy measure α u^{-1-α}du, equivalently Laplace exponent Γ(1−α)q^α; for α=1 let R(t)=t. For M use β in the same way. In particular they have exactly determined multiplicative normalization. All paths are strictly increasing almost surely (includes deterministic drift case), finite on bounded intervals, and no common jumps almost surely.

For L>0 let A=R(L)>0. On resistance coordinate s∈[0,A], push forward the physical-coordinate measure dM(t), 0<t<L, by s=R(t); call this finite positive measure µ_L. There are almost surely no endpoint atoms because R,M have no fixed-time jumps. Define the generalized string eigenvalues by the quadratic forms ∫_0^A |f'(s)|²ds on H_0^1(0,A) and ∫ f² dµ_L. Equivalently the positive eigenvalues are reciprocals of positive eigenvalues of the compact positive operator representing the latter form in the energy Hilbert space. Null mass directions do not contribute finite eigenvalues. Let C_D(L,E) count those string eigenvalues ≤E and F(L)=E C_D(L,1).

**Theorem.** The positive finite constant
 C_{α,β}=lim_{L→∞} F(L)/L
 exists and has the exact deterministic bracket
 F(L)/L ≤ C_{α,β} ≤ [F(L)+1]/L   (every L>0).
 It depends only on α,β, under the stable quantile normalizations above. In the double-drift case C_{1,1}=1/π. The actual discrete IDOS satisfies
 ℕ(x) ∼ C_{α,β}/n(x)   as x↓0.                       (1)
 Thus ℕ is regularly varying of index η at zero and includes every slowly varying correction from both norm functions, in particular arbitrary index-one divergent truncated means. No additional randomness remains in the IDOS constant. In frequency notation the fraction of modes with frequency ≤ω is ℕ(ω²), of RV index 2η. This is an integrated statement and does not involve differentiating an asymptotic.

Moreover on every fixed scaled physical length L, the rescaled positive finite-volume eigenvalues a_n b_n λ_j^{(⌊Ln⌋)} converge jointly in law (every fixed finite set of indices) to the string eigenvalues. At any fixed continuity threshold E>0 of the expected string counting measure, the counts D_{⌊Ln⌋}(E/(a_n b_n)) converge in distribution and all positive moments to C_D(L,E). For moving thresholds tending to such E the same holds.

When both laws have exact pure-power tails of indices α,β<1 and tail constants c_r,c_m, a_n∼(c_r n)^{1/α}, b_n∼(c_m n)^{1/β}; (1) gives the exact, although implicit, coefficient
 ℕ(x) ∼ C_{α,β} (c_r^{1/α} c_m^{1/β})^η x^η.
 For finite means or exact index-one tails use the corresponding norm above, rather than substituting the infinite mean into a Debye formula.

## 3. Discrete bracketing: a deterministic error of one per cut

For any integer lengths p,q≥1, impose Dirichlet u_p=0 on the full chain of p+q edges. This is one linear codimension constraint in the (p+q−1)-dimensional space of interior displacements. The restriction splits exactly into two Dirichlet forms on their intervals; mass at the cut vertex contributes zero. By the min–max/interlacing principle,
 D_p(x)+D_q'(x) ≤ D_{p+q}(x) ≤ D_p(x)+D_q'(x)+1,
 where the primed count uses the shifted environment. This holds also at eigenvalue ties for the closed threshold ≤, by counting dimensions of nonpositive quadratic form Q−x M. Expectations are stationary. For any fixed x≥0, expected D_N is superadditive with defect at most1, and is between 0,N−1. Fekete's lemma (or the elementary block bounds) yields the limit ℕ(x); iterating fixed-length splitting gives
 E D_N(x)/N ≤ ℕ(x) ≤ (E D_N(x)+1)/N      for every integer N≥1.       (2)
 For actual chain at fixed x, subdividing into iid fixed-length blocks (cut-site masses unused) and applying the SLLN to their bounded counts gives almost sure liminf and limsup between the same two bounds. The remainder length <N contributes at most N and is negligible as total length tends to infinity. Intersect over integer block lengths and then let N→∞ to get the same limit almost surely. This is a direct spectrum-counting definition independent of possible technical domains for an infinite unbounded operator.

In fact ℕ is continuous: for each finite chain, eigenvalues are simple because after mass conjugation it is a real symmetric irreducible tridiagonal matrix (each neighboring offdiagonal nonzero); an eigenvector solving the recurrence is determined by first coordinate and cannot have first coordinate zero. Hermitian diagonalizability gives simplicity. Therefore the jump of E D_N at any fixed x is ≤1. Taking left and right limits in the uniform approximation (2) bounds jumps by at most 3/N (in fact 2/N suffices). At each finite N the expectation count is right-continuous. Thus ℕ continuous, including x=0 (D_N(0)=0 and upper bound1/N). Monotonicity and rational approximation yield almost sure convergence simultaneously at all x≥0. This count per site agrees with usual IDOS, boundary changes being finite rank.

## 4. Joint norming and the resistance-coordinate limit

Standard regular variation domain-of-attraction facts give the cumulative-sum process convergence on any bounded physical interval: for (B) the normalized positive sums converge in the Skorokhod J1 topology to the stable subordinator with the Lévy normalization specified in §2. This follows from the iid marked point process convergence of normalized large jumps to a Poisson process with intensity dt α u^{-1-α}du and uniform-in-time negligibility in probability of the small-jump sums (Karamata gives expected total O(ε^{1-α}) after cutoff ε). Finite mean gives the uniform functional SLLN to t. For marginal case (C), the integrated tail L(t)=E[min(X,t)] is slowly varying and tP(X>t)=o(L(t)); a regularly varying inverse of t/L(t) gives c_n~nL(c_n). Then nP(X>ε c_n)→0 for every ε>0 and
 n E[min(X,c_n)]/c_n→1,
 n E[min(X,c_n)^2]/c_n²→0.
 The second claim follows from E[min(X,t)^2]=2∫_0^t uP(X>u)du∼2tℓ(t) by Karamata. Truncate at c_n, use variance bound and note replacement probability tends to zero. Thus each fixed-time normalized sum tends to t in probability; monotone functions and uniform continuity of the linear limit give uniform-in-time convergence in probability. These norming facts also prove the following uniform bounds used later, in every class:
 sup_n n P(X>c_n)<∞, sup_n n E[min(X,c_n)]/c_n<∞,
 after harmless finite initial conventions. (For case B, truncated mean asymptotic from Karamata; for A use finite mean and Markov inequality.) No log or inverse-moment behavior at zero required.

Let N=⌊Ln⌋ and define R_n(t)=a_n^{-1}Σ_{j=0}^{⌊nt⌋−1} r_j, 0≤t≤L. Let M_n be the finite measure b_n^{-1}Σ_{i=1}^{N−1}m_i δ_{i/n}. The two normalized objects are independent and converge jointly in distribution, in J1 and weak measure topology respectively, to R and dM on [0,L]. Omitting an endpoint mass has size tending in probability to zero by the above tail and growing normalization; fixed endpoint L is almost surely a continuity time of both limits. Hence A_n=R_n(L)→R(L) in distribution jointly with the processes. Stable subordinators have countably many jumps, no fixed-time jumps, and independence implies dM assigns zero mass to the jump times of R. For finite mean limits the same fact is immediate.

To see convergence of resistance-coordinate mass measures rigorously, couple joint convergence on the product Polish spaces by Skorokhod representation. Then almost surely R_n→R in J1, A_n→A>0, and M_n→dM weakly with positive total mass limit. The normalized ψ_n(t)=R_n(t)/A_n has the property that whenever t_n→t and R is continuous at t, ψ_n(t_n)→R(t)/A, by the defining time changes in J1. Normalize M_n and dM by their total masses; their probability measures can themselves be coupled by the one-dimensional quantile map of a common uniform variable so t_n→t almost surely (weak convergence implies pointwise convergence of quantiles outside countably many discontinuities). Since t avoids discontinuities of R with probability1 under dM, bounded continuous test functions of ψ_n(t_n) converge by dominated convergence. Restoring total masses proves weak convergence of the pushforward normalized-coordinate measures
 ν_n=Σ_{i=1}^{N−1}(m_i/b_n) δ_{R_n(i/n)/A_n} ⇒ ν=(R/A)_*dM.
 This reasoning requires independence to prevent shared jump atoms, exactly the source's independent iid mass/spring model. It is not a claim for correlated simultaneous extreme mass and resistance jumps.

## 5. Direct trace-norm convergence gives string spectra

Work on fixed energy Hilbert space H=H_0^1(0,1) with inner product ∫ f′ g′. The evaluation representer at y∈[0,1] is g_y(s)=min(s,y)−sy: derivative integration shows ⟨f,g_y⟩_H=f(y), and ⟨g_y,g_z⟩=min(y,z)−yz. Thus y↦g_y is continuous in H, and y↦g_y⊗g_y is continuous and bounded in trace-class norm on compact [0,1]. Define
 T_n=A_n∫ g_y⊗g_y ν_n(dy),   T=A∫ g_y⊗g_y ν(dy).
 Weak measure convergence and bounded total masses imply trace-norm convergence on the preceding coupling: approximate the continuous trace-class-valued function uniformly by finite sums of fixed trace operators times scalar continuous functions using compactness/partition of unity. Hence T_n→T in operator norm as well.

The nonzero eigenvalues of T_n are exactly 1/(a_n b_n λ_j^{(N)}). Indeed, linearly interpolating lattice displacement in resistance coordinate y, its energy ∫_0^1 |f′|² is a_n A_n Q_N, and its mass pairing ∫ f² ν_n=M_N/b_n. Between successive atoms, the linear interpolant minimizes energy among all functions with those values; the orthogonal complement of this finite-dimensional spline space vanishes on all atoms, and is precisely the kernel of T_n. Thus the positive generalized eigenvalues correspond exactly, without approximation or hidden mesh-scale condition. The limiting form on physical resistance coordinate [0,A] is similarly transformed to the nonzero eigenvalues of T. The mass measure has infinitely many support points in (0,A) almost surely: dM has full physical support, R strictly increasing and no shared jumps. At each prescribed finite number of distinct support points, disjoint neighborhoods with positive mass admit linearly independent tent test functions, so rank of T is infinite. It is trace-class and positive, hence its positive eigenvalues form a descending sequence tending to zero. Standard compact selfadjoint min–max and norm convergence yield convergence of each ordered positive eigenvalue of T_n and of its reciprocal, jointly for any finite index set, and count convergence whenever the limiting eigenvalues avoid threshold E>0. The latter follows also because the tail of T's eigenvalues is strictly below 1/E and norm convergence controls them uniformly. This proves the announced finite-size convergence in law at continuity thresholds, and for moving E_n→E off threshold atoms.

This direct Green representer proof is a special case of the established generalized-string spectral theory cited above. It avoids requiring a Lebesgue density in the limiting resistance-coordinate mass or assuming uniform mesh spacing.

## 6. Uniform eigenvalue-count moments: truncation and finite-rank cuts

Weak spectral convergence alone does not imply count expectation convergence: both total mass and resistance may have infinite expectations. The following deterministic estimate repairs the issue. Put
 U_n=Σ_{j<N} min(r_j,a_n)/a_n,
 V_n=Σ_{1≤i<N} min(m_i,b_n)/b_n,
 I_n=#{j<N:r_j>a_n}, J_n=#{1≤i<N:m_i>b_n}.
 For any E≥0,
 D_N(E/(a_n b_n)) ≤ J_n + (I_n+1) + E U_n V_n.          (3)

Proof: Use the nonpositive-inertia count of Q−λM to replace each mass >b_n by b_n at rank cost ≤J_n, preserving upper bound on count modulo this term. Drop all springs of resistance >a_n and both outer boundary springs, decreasing the energy (so the count can only increase). The remaining interior-node components are free-boundary paths, at most I_n+1, each with positive capped masses and retained resistances ≤a_n. Within a connected component impose Dirichlet at any one vertex, losing at most one count by codimension; an isolated component then has no remaining variables. For every other component the restricted energy is positive definite. Its mass form relative to this anchored energy has inverse eigenvalue trace bounded by (total mass)(total resistance), because for every vertex i the squared evaluation norm is the effective series resistance from the pinned vertex to i, at most total resistance. One may see this directly by Cauchy–Schwarz along the unique path, or by the anchored Green matrix. Thus number of positive eigenvalues ≤λ in the restricted component is bounded by λ times that trace. Sum over components, charge one per component, and bound sum of local products by product of global capped totals. This proves (3), including equality threshold by min–max or inertia.

For fixed L, all moments of U_n,V_n,I_n,J_n are bounded uniformly n. In each truncated sum the normalized independent summands lie in [0,1] and their total expectation is bounded by the norming facts in §4; count terms are similarly sums of independent Bernoulli variables with bounded total means. For such a sum Y, E e^{tY}≤exp((e^t−1)EY), by convex chord bound on each summand and independence. This gives uniform positive exponential moments of each truncated sum or count, hence all polynomial moments. Products have bounded polynomial moments by Cauchy–Schwarz, even without independence between the totals. It follows (3) gives uniform bounds on all positive count moments over n for bounded E. For any fixed E, whether or not at a continuity threshold, limit string count has finite moments via eigenvalue convergence and Fatou: take E′>E, then each mode ≤E in the limit eventually ≤E′ on coupled paths. Thus C_D(L,E)≤liminf D_N(E′/(a_n b_n)). Finally for thresholds avoiding limit eigenvalues almost surely, convergence in law plus uniform moments one order higher yields convergence of all positive moments. This resolves the needed expectation interchange, including arbitrarily slowly divergent index-one norms.

## 7. Exact continuum intensity and the low-energy limit

The limiting independent stable/drift processes have stationary independent increments in physical coordinate and strict monotonicity. At deterministic physical cut position L_1 inside [0,L_1+L_2] neither process jumps almost surely. In resistance coordinate impose Dirichlet at the interior point R(L_1); codimension one in H_0¹ splits the energy and pushed mass measure into the disjoint two pieces. The restricted forms have exactly the distribution of strings of lengths L_1,L_2 respectively, by independent stationary increments (subtract the left resistance coordinate). Min–max therefore gives
 F(L_1)+F(L_2) ≤ F(L_1+L_2) ≤ F(L_1)+F(L_2)+1.
 These expectations finite by §6. Also F nondecreasing, by zero extension of shorter interval functions, or the lower inequality. Iterating blocks and bounding remainders with monotonicity yields finite C=lim F(L)/L as L→∞; for example C≤F(1)+1 and C≥0. As in finite case, each fixed L gives
 F(L)≤LC≤F(L)+1.                                     (4)
 Strict positivity follows from scale invariance: independently R(Lt) law=L^{1/α}R(t), M(Lt) law=L^{1/β}M(t), also for deterministic drift. Rescaling physical interval and resistance coordinate gives
 C_D(L,E) law=C_D(1,E L^κ).
 The first unit-length string eigenvalue is finite almost surely because the nonzero interior mass and a nontrivial tent test produce a positive eigenvalue of T. Thus for sufficiently large L, F(L)≥P(first mode ≤L^κ)>0. From (4) C>0. For double-drift, the exact ordinary unit-density Dirichlet spectrum on [0,L] is (πj/L)², so C=1/π.

The expected unit-length spectral counting measure is locally finite by §6, so its set of positive atoms is countable. Choose arbitrarily large lengths L such that L^κ avoids these atoms. For such L, by selfsimilarity threshold1 is almost surely not a string eigenvalue at length L. For x↓0 choose n=n(x) and N=⌊Ln⌋, so E_n=x a_n b_n→1. Sections5–6 give E D_N(x)→F(L). Multiply (2) by n and pass to lower and upper limits:
 F(L)/L ≤ liminf_{x↓0} n(x)ℕ(x) ≤ limsup_{x↓0} n(x)ℕ(x) ≤ [F(L)+1]/L.
 Let L→∞ through the nonexceptional values. By (4) both endpoints converge to C_{α,β}. This proves (1), including all stated slowly varying factors. No assumption that a continuum count has a density or atomless disorder is necessary. The bracket (4) is an exact finite-length characterization of the universal coefficient, not an uncontrolled approximate analytic prefactor.

## 8. Optional exact related logarithmic transform (not positive-energy density)

Define the nonnegative logarithmic IDS transform
 H(h)=∫_{(0,∞)} log(1+h/x) dℕ(x), h>0.
 It is finite: near0 (1) has exponent η>0, and at∞ the log is bounded by h/x and ℕ has total mass ≤1. Integration by parts gives exactly
 H(h)=∫_0^∞ [h/(x(x+h))] ℕ(x)dx.
 Using regular variation of ℕ with index η∈(0,1), substitute x=hy and dominated convergence with Potter bounds at zero (choose ε<min(η,1−η)). The far range x≥x0 contributes O(h)=o(ℕ(h)); the remaining integral is dominated by constants times y^{η−1±ε}/(1+y). Thus
 H(h) ∼ [π/sin(πη)] ℕ(h)
       ∼ [π C_{α,β}/sin(πη)]/n(h).
 This is an exact negative-parameter logarithmic spectral determinant asymptotic: in any finite Dirichlet chain,
 (1/N) E log det(I+h H_N^{-1})
 = ∫_0^∞ [h/(x(x+h))] E D_N(x)/N dx,
 with H_N the positive ordinary mass-conjugated stiffness matrix. The integrand is bounded by that of H(h) by (2), so dominated convergence gives equality in the thermodynamic limit. Where the usual Thouless formula for complex Lyapunov exponents is applicable with its logarithmic integrability hypotheses, this is precisely the difference of negative-parameter logarithmic potentials relative to zero; source Eq14 is the corresponding classical formula. We need not assume logarithmic inverse moments near X=0 for the determinant-ratio claim itself. Crucially, the formula does not justify analytic continuation of the *asymptotic* onto a real positive spectral point or differentiation of the IDOS. The full pointwise positive-frequency localization law and explicit closed-form heavy-tail constant are not claimed.

No hardware, energy transport coefficient, or actual mechanical-device assertion. This is an exact spectral-counting theorem for the specified mathematical random operator model, with classical individual exponent and string machinery fully credited.


[Prior coefficient editorial](Prior-One-Heavy-Constant.md) · [Geometry audit](Audit-Geometry.md) · [Hypercube audit](Audit-Hypercube.md).
