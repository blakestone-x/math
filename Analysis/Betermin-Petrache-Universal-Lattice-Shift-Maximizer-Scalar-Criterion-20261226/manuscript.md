# Lattice-periodization maximum principle beyond positive definite radial interactions

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [energy-audit.md](energy-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 1adac4f03f5eb3f4172efb8fd1a106210e65658cf28d1aa79cb5f220de8898b7. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). 

Candidate, 26 December 2026. Primary source Laurent Bétermin and Mircea Petrache, "Dimension reduction techniques for the minimization of theta functions on lattices", arXiv:1607.08716, J. Math. Phys. DOI10.1063/1.4995401 (2017), https://arxiv.org/pdf/1607.08716 . Printed p31 §3.4.1 Eq(3.11)–(3.12), Question3.16 asks to identify radial interactions whose Fourier sum over a dual lattice has absolute maximum at zero translation. It discusses whether Gaussian superpositions might be the largest full-generality class. We give an exact lattice-free one-dimensional Fourier-coefficient test for the universal-maximizer property across all full-rank lattices in fixed dimension, an exact finite-matrix criterion for its fixed-lattice version, and smooth strictly positive explicit counterexamples to sharpness of the positive-definite/complete-monotone sufficient class, valid on every lattice and scale in any prescribed dimension. The question literally writes a fixed Λ in (3.12), but the preceding discussion contemplates full generality; we distinguish the two quantifiers. No claim to a simpler closed-form enumeration of all functions, no claim against an expressly stated universal conjecture rather than the source's tentative conjectural sharpness.

Direct priority checks: current live math default-branch exact source ID1607.08716 zero at discovery and freeze, LeftToSolve repository exact ID issue and PR queries separately zero, conventional primary title/Q3.16 and shifted radial maximum/positive-definite searches including recent authors and indexed AI archives found original and adjacent theta/polarization works but not exact equivalence/construction. Full specialist archive catalog not established. Poisson summation, Bochner, elementary positive trigonometric polynomial Toeplitz criteria, and Schoenberg Gaussian mixture theorem are classical prior; not claimed novel. The source's own Poisson identity and Gaussian sufficient class explicitly credited.

## 1. Setting and exact criteria

Fix dimension d≥1. Let F:R^d→[0,∞) be continuous radial, not identically zero, integrable, with F(x)=f(|x|²) and both F and its Fourier transform satisfying
 |F(x)|+|Fhat(x)|≤C(1+|x|)^(-d−η)
for some η>0. The Fourier convention is Fhat(ξ)=∫F(x)e^(−2πiξ·x)dx. Write a(r)=Fhat(r e_1), real continuous, since F is real even and radial. These explicit bounds are convenient sufficient hypotheses ensuring all absolute sums and ordinary periodization identity; they contain the smooth examples constructed below. No claim in nonsummable/distributional cases.

For a full-rank lattice Λ⊂R^d set P_Λ(u)=Σ_(p∈Λ) F(p+u). Let the dual be Λ*={ξ: ξ·p∈Z all p∈Λ}, V=covol Λ. Uniform convergence on a fundamental cell follows the decay bound. By integration over the cell, Fourier coefficients of P_Λ are V^-1 Fhat(ξ), and absolute Fourier convergence gives the classical identity
 P_Λ(u)=V^-1 Σ_(ξ∈Λ*) a(|ξ|) e^(2πiξ·u).
Since P_Λ≥0, the absolute-value condition of source Eq(3.12) is exactly P_Λ(u)≤P_Λ(0), including the case P_Λ(0)=0 (then the condition fails for nonzero F). No division by zero needed.

**Theorem A (exact universal criterion).** For every F in this class, the following are equivalent:

(i) P_Λ(u)≤P_Λ(0) for every full-rank lattice Λ⊂R^d and every u∈R^d, allowing all covolumes and shapes;

(ii) for every r>0 and θ∈R,
   Σ_(j≥1) a(jr) (1−cos(jθ)) ≥0; (1)

(iii) for every r>0 and t∈(−1,1),
   Σ_(j≥1) a(jr) [U_(j−1)(t)]² ≥0, (2)
where U_k are Chebyshev polynomials of second kind. At t=0 the formula includes θ=π. This series converges absolutely for each t strictly between endpoints, as |U_(j−1)(t)|≤1/sqrt(1−t²). The criterion need not assert derivative convergence at t=±1.

Dimension d enters only through the scalar transform a. The geometric quantifier over all full-rank lattices has disappeared; one needs only a positive real spacing and scalar angular series. In particular universal positivity is a convex cone condition on F in this class, described by explicit linear inequalities in a; coefficientwise nonnegative a is sufficient but not necessary (Theorem C). This all-covolume theorem does not claim the equivalent reduction for a class restricted to fixed covolume or a single fixed lattice's similarity orbit.

**Proof.** For (ii)⇒(i), the symmetric real difference in Fourier sums is
 V(P_Λ(0)−P_Λ(u))=Σ_(ξ∈Λ*) a(|ξ|) [1−cos(2πξ·u)].
Partition Λ*\{0} into unoriented primitive lines. On each line the lattice intersection is Z v with v primitive, unique up to sign (identify Λ* with Z^d via a lattice basis, choose coordinate gcd1). Absolute convergence permits grouping. For each such line the contribution is twice (1) at r=|v| and θ=2πv·u. Nonnegative contributions give (i).

For necessity when d>1 use the dual rectangular lattice Λ_R*=diag(r,R,…,R)Z^d, arbitrary R→∞ and u=(θ/(2πr),0,…,0). Apply (i) as difference above (the covolume factor positive, so cancels); terms from ξ=(rj,Rk) with k≠0 vanish individually. Uniform domination for R≥1 follows |ξ|≥min(r,1)|(j,k)|, summable over Z^d. Consequently the limit is twice (1). For d=1 just take the one-dimensional lattice. This proves equivalence. Finally for θ not a multiple of 2π,
 (1−cos jθ)/(1−cos θ)=[sin(jθ/2)/sin(θ/2)]² = U_(j−1)(cos(θ/2))².
The missing multiples θ∈2πZ contribute zero automatically. This establishes (iii). ∎

**Theorem B (fixed lattice criterion).** For any fixed Λ in the same class, define coefficients c indexed by Λ*:
 c_0=Σ_(ξ∈Λ*, ξ≠0) a(|ξ|), c_ξ=−a(|ξ|) for ξ≠0.
Then the source fixed Λ condition holds iff every finite matrix [c_(ξ−ζ)]_(ξ,ζ∈J) is positive semidefinite, over finite J⊂Λ*. In other words one can test the class by a countable explicit family of Toeplitz-type PSD conditions (take nested coordinate boxes exhausting Λ*). This criterion is classical torus Fourier positivity applied to the particular source condition, not a claimed new general positivity theorem.

Proof: the continuous real periodic difference Q(u)=V(P_Λ(0)−P_Λ(u)) has Fourier coefficients c by absolute convergence. Nonnegativity implies ∫Q|h|²≥0 for every trigonometric polynomial h, which is exactly finite matrix quadratic-form positivity (normalized Haar on torus). Conversely positivity for all finite matrices implies these integrals nonnegative. If Q(u0)<0, take translated multivariate product Fejér kernels centered at u0, which are normalized moduli squared of finite trigonometric polynomials on the torus and converge to point evaluation against continuous Q. For large order ∫Q|h|²<0, contradiction. ∎

## 2. Explicit all-lattice non-positive-definite interactions

**Theorem C.** In each fixed dimension d≥1 there exist smooth strictly positive radial F as above, with Fhat negative at a nonzero frequency and positive at zero, yet P_Λ(u)<P_Λ(0) for every full-rank lattice Λ and u∉Λ. In particular neither F nor −F is positive definite, and f(s)=F(sqrt(s)e_1) cannot be completely monotone. One can choose infinitely many such F with the negative-frequency region arbitrarily far out.

To construct, fix integer m>d/2 and set F_0(x)=(1+|x|²)^−m. It has positive Fourier transform for every ξ, with exponential bound
 0< Fhat_0(ξ)≤C_m,d e^(−π |ξ|).
Indeed Gamma integral F_0=Γ(m)^−1∫_0∞ t^(m−1)e^−t e^(−t|x|²)dt gives Fhat_0(ξ)=π^(d/2)/Γ(m)∫_0∞ t^(m−1−d/2)exp(−t−π²|ξ|²/t)dt by Fubini. Since t+π²r²/t≥2πr, its exponent is bounded by −πr−t/2, giving the claimed bound.

Choose any nonnegative smooth bump b supported in [−1,1], b(0)=1 (e.g. normalized exp(−1/(1−v²)) inside |v|<1 and zero outside). For R>4 define smooth compactly supported radial
 B_R(ξ)=−b(|ξ|−R)+2 b(|ξ|/2−R)+2 b(|ξ|/3−R). (3)
Its three annuli are pairwise disjoint for R>5; below use R>6. Let G_R be its inverse Fourier transform, real radial Schwartz. Then
 |G_R(x)|≤C_(m,d,b) R^(d−1) (1+|x|²)^−m. (4)
Indeed radial derivative factors 1/|ξ| bounded on the support, all derivatives through order2m of each term in (3) are bounded independently of large R, and total annulus volume O(R^(d−1)) (d=1 means O(1)). The Euclidean operator (1−Δ_ξ/(4π²))^m has derivative order≤2m, and Fourier integration by parts yields (1+|x|²)^m G_R(x) as inverse transform of that operator applied to B_R. L¹ bound gives (4).

Set ε_R=R^(−d−2) and F_R=F_0+ε_R G_R. For large R, (4) gives F_R≥(1/2)F_0>0 uniformly. It is smooth radial, integrable with polynomial decay and Fourier transform Fhat_R=Fhat_0+ε_R B_R decays exponentially outside compact support; hence belongs to stated class. Because B_R(Re_1)=−1, Fhat_R(Re_1)<0 for large R by exponential versus polynomial; Fhat_R(0)=Fhat_0(0)>0. Bochner's theorem rules out both ±F_R positive definite, since their continuous integrable Fourier densities change sign. Complete monotonicity of f would yield a nonnegative Gaussian mixture, hence positive definiteness by the standard Bernstein/Schoenberg implication; impossible. No claim that complete monotonicity and radial positive definiteness are equivalent in a single fixed dimension (usual converse requires validity all dimensions); only that this example lies outside even the larger positive-definite class in specified d.

We now prove its strict all-lattice maximum without any approximation or sampling. For any θ, put D(θ)=1−cos θ. The elementary identity e^(iθ)=e^(3iθ)e^(−2iθ) implies
 |1−e^(iθ)|≤|1−e^(3iθ)|+|1−e^(2iθ)|.
Squaring and using (a+b)^2≤2(a²+b²) gives
 D(θ)≤2D(2θ)+2D(3θ). (5)
Take any dual lattice Λ* and u. The contribution of B_R to the translated Fourier deficit is
 Σ_(ξ∈Λ*) B_R(ξ) D(2πξ·u).
For the positive 2-dilation terms, retain just the points ξ=2v for v∈Λ*; for the positive 3-dilation terms retain ξ=3v. Both maps injective and land in the lattice. Thus the entire contribution is bounded below by
 Σ_(v∈Λ*) b(|v|−R)[−D(2πv·u)+2D(4πv·u)+2D(6πv·u)] ≥0
via (5). This reindexing uses nonnegativity of each retained positive bump; no assumption about overlaps or angular commensurability. Finite supports make all these sums finite. The strictly positive transform of baseline F_0 makes its own deficit positive whenever u∉Λ: if all D(2πξ·u)=0 for basis elements ξ of Λ*, then u∈(Λ*)*=Λ, conversely otherwise some positive term. Adding ε_R times the nonnegative compensated deficit preserves strict positivity. Hence P_Λ(u)<P_Λ(0) outside Λ, as claimed. ∎

## 3. Scope and implications

Source Eq(3.12) and its sufficient positive Fourier coefficient class were already established. The exact all-lattice scalar criterion, fixed-lattice finite PSD characterization in source variables, and constructive same-dimension counterexamples provide a precise answer to the full-generality maximum-class question in a natural absolute-convergence class. The fixed-lattice Toeplitz test is standard harmonic analysis, not by itself a novel theorem. The compensating dilation construction is the distinct substantive result: the sufficient positive-definite class is strictly smaller, even among smooth everywhere-positive interactions with strict maximum at unshifted position for every full-rank lattice at every scale. No particular lattice minimizer or optimal crystal structure is claimed, and we do not assert that the same radial f works simultaneously for all d; each d has its own explicit family. No physical security/experimental claim, no external validation. Await independent audits.