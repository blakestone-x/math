# Real Gaussian matrix products: exact operator-norm small-ball leading constants through one logarithm, and all-shell existence via resolved angular measures

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical/source checks, [energy-audit.md](energy-audit.md) and [geometry-audit.md](geometry-audit.md). Frozen pre-status proof SHA-256 12d62ed269640a6a7abb67668db4f0a51cb3a30b09e5d28a1884c10909317585. Historical candidate wording is pre-audit; internal mathematical audit now complete. No external peer review or first-priority claim. See [priority review](priority-screen.md) for explicit prior theorem credits.

Candidate, 26 December 2026. Target Jiahua Tian, *Small-ball asymptotics of Gaussian matrix products: Open Fermi shells and the Grassmannian*, arXiv:2611.22414v1, https://arxiv.org/pdf/2611.22414. Source §8.3, p48, identifies the real operator-norm leading constant as open for n,N≥2. Source Theorem C(iii) provides only the two-sided order in the real case. Complex constants are already calculated in Theorem A, and real Frobenius constants for closed shells and a single logarithm in Theorem D; all are explicitly credited. Our result gives the exact real operator-norm coefficient for every size vector with q≤1 (including all two-factor cases) and establishes a positive exact coefficient with a resolved-angular-measure expression for every q. The explicit Frobenius coefficient at q≥2, source Conjecture E, is not claimed here. Left to Solve has separate reductions toward that conjecture, including merged PR #146789, https://github.com/lefttosolve2/open-math-agents/pull/146789, and later proof modules. These concern the Frobenius conjecture, not the operator-norm problem addressed here. Conventional exact-source and indexed specialist searches did not locate our operator-norm evaluation; comprehensive priority remains provisional. Exact live repo source-ID and exact-title gates zero at freeze. No publication approval or independent audit yet.

## 1. Model and result

Let A_j be independent real standard Gaussian d_j×d_{j-1} matrices, N≥1, all d_j≥1, and P=A_N···A_1. All norm thresholds below are **squared**. Put n=min_j d_j. As in Tian's Definition 2.1, remove one occurrence of n from the size multiset and subtract n from remaining entries to obtain offsets ν_j, j=1,…,N. Fill the n lowest energies of the integer ladders ν_j,ν_j+1,…, one occupation per ladder level. Let n_L be the number of occupied energies equal to L, μ the number of ladders reaching the last occupied level L_F, and h=n_{L_F}. Then

 q=h(μ−h),   C=n(n+1)/2+Σ_L L n_L,   λ=C/2.

Tian proved

 P(||P||_F²≤ε) ~ κ_R ε^λ(log(1/ε))^q

where κ_R>0, and gave a closed Gamma product (Theorem D and Eq(8)) when q≤1. We write G_R for the exact real ratio

 G_R=Γ(1+C/2) [∏_{a=0}^{n−1} Γ(1+a/2)] / [∏_L Γ(1+(n+L)/2)^{n_L}].      (1)

**Theorem A.** For q=0 or 1,

 P(||P||_op²≤ε) ~ κ_R G_R ε^{C/2}(log(1/ε))^q.                         (2)

This includes all two-factor cases, all closed shells for any number of factors, and the entire single-logarithm regime. The source's known κ_R is the explicit finite product in Eq(8) at β=1 in these cases, multiplied by (1); no additional unknown constants. If n=1, ||P||_op=||P||_F identically and the source's classical vector-chain coefficient holds for every q, which is prior rather than new. Examples using source Table 1:

- d=(2,2,2): C=3, q=0, κ_R=π/6, G_R=3π/8, real operator coefficient π²/16.
- d=(2,2,3): C=4, q=1, κ_R=1/16, G_R=4/3, real operator coefficient 1/12.
- d=(3,3,3): C=7, q=1, κ_R=1/(105π), G_R=35/12, real operator coefficient 1/(36π).

**Theorem B.** For all size vectors (any q), there exists κ_{R,op}∈(0,∞) with

 P(||P||_op²≤ε) ~ κ_{R,op} ε^λ(log(1/ε))^q.

The coefficient can be represented exactly by the weighted Frobenius leading measure on the projectivized directions of the product under any real principalization of its entry ideal. More precisely there exists a probability law η of the normalized singular-value vector (s_i(P)/||P||_F)_{i≤n}, arranged decreasingly, in the small-Frobenius-ball limit, such that

 κ_{R,op}=κ_R ∫ t_1^{−C} η(dt),                                      (3)

where t_1 is the largest normalized singular value. In particular κ_R≤κ_{R,op}≤n^{C/2}κ_R. This is not a closed Gamma evaluation at q≥2. We do not assume or claim Conjecture E. The law η arises from critical-divisor angular weights, and in q≤1 it also admits a concrete elementary uniform Ferrers-ball description below.

## 2. A matrix ball volume with nested column spaces

Consider finite-dimensional real matrices X having n columns, with column i restricted to W_i, where W_1⊂…⊂W_n are nested Euclidean subspaces in a common output space, dim W_i=k_i. The matrix subspace V consists of every such independent column choice and is equipped with Frobenius-induced Lebesgue measure. Orthogonal changes of output basis identify this with a column-staircase (Ferrers) matrix pattern; ordinary rectangular matrix-ball volume is a classical Hua beta integral. A convenient generalized nested-column integral follows elementarily. For β=1 (real) or β=2 (complex with usual real Lebesgue measures), C=Σ_i k_i,

 Vol_V{||X||_op≤1}=π^{βC/2} ∏_{i=1}^n Γ(1+β(n−i)/2)/Γ(1+β(n−i+k_i)/2).    (4)

Indeed let X_i denote the first i columns and D_i=I−X_i X_i^*. Integrate columns in reverse order. At stage i all earlier columns lie in W_i, so D_{i-1} preserves W_i and is identity on W_i^⊥. The strict unit operator-norm inequality is D_i>0. Given preceding admissible columns, substitute x_i=(D_{i-1}|_{W_i})^{1/2}y with y∈W_i, ||y||<1. Then

 D_i>0 iff ||y||<1,
 det D_i = det D_{i-1}(1−||y||²),
 dx_i = (det D_{i-1})^{β/2}dy.

The determinant equality follows from rank-one update, and the real Jacobian of a positive Hermitian square root uses β real coordinates per field coordinate. Hence integrating a weight det(D_i)^γ over x_i multiplies by

 π^{β k_i/2} Γ(1+γ)/Γ(1+γ+β k_i/2)

and leaves weight det(D_{i-1})^{γ+β/2}. This is the ordinary radial beta integral in a Euclidean ball of dimension βk_i. Starting from γ=0 for i=n and iterating proves (4). Empty (dimension zero) columns also satisfy the step with integral factor 1. Boundaries where ||=1 have measure zero since radial scaling is continuous and nonconstant norm on V. No unknown matrix integration assumptions. The Frobenius unit ball in this same space has volume π^{βC/2}/Γ(1+βC/2).

We use (4) for a nested subspace arising from Tian's zero-stratum normal directions. Their proof sorts the sizes via width-permutation invariance (source [23], Ipsen–Kieburg, *Weak commutation relations and eigenvalue statistics for products of rectangular random matrices*, Phys. Rev. E 89, 032106 (2014), §III.B; Tian Appendix A), which preserves the complete nonzero singular-value law over both fields. Thus we may take n=d_0≤d_1≤…≤d_N and ν_j=d_j−n. Fix a minimizer e=(e_j) of the occupation energy in source Lemma 2.2, so ladder j contains e_j lowest states and Σe_j=n. Put r_j=n−Σ_{i≤j}e_i, bar r_j=d_j−r_j.

By source Proposition 2.9 there is the zero-product rank stratum S_e with rank(A_j···A_1)=r_j, codimension C, and generic points in source Lemma 7.1. Let P_j=A_j···A_1, V_j=im P_j, F_j=ker P_j, and G_j=F_j⊖F_{j-1}. Source Lemma 7.1 gives a normal slice whose derivative images are independently

 M_j δ_j N_j Π_{G_j},  j=1,…,N,

where δ_j varies over all maps from a space of dimension e_j to V_j^⊥ of dimension bar r_j, N_j is invertible on G_j, and M_j is injective at generic points. In the target, W_j:=im M_j is nested: source Eq(15) writes M_j=B_N···B_{j+1} with B_{j+1} mapping V_j^⊥ into V_{j+1}^⊥, so W_j⊂W_{j+1}. The field dimensions are dim W_j=bar r_j. Orthogonal bases of the successive input blocks G_j (dimensions e_j) give exactly the nested column space of (4), with k_i=bar r_j for each of the e_j successive columns of block j. The total C=Σe_j bar r_j is source codimension. This space is independent of the base point up to left and right orthogonal transformations, so the ratio of its operator and Frobenius volumes is fixed.

For the i-th column within block j, write i=Σ_{ell<j}e_ell+u, 1≤u≤e_j. Then

 n−i+k_i = n+ν_j+e_j−u.

As u runs over that block these arguments are n plus the occupied ladder energies, in reverse order. Thus (4) gives the ratio, for β=1, exactly (1), independent even of the minimizer e. For β=2 it reproduces known Theorem A Eq(7), because ∏_{a=0}^{n−1} Γ(1+a)=S_n in source notation. This is a consistency check, not a new complex result. Classical related matrix beta integral methods are discussed by Neretin, *Matrix beta-integrals: an overview*, arXiv:1411.2110, §2; the above nested-column derivation is self-contained.

## 3. Closed shells: local asymptotics and global localization

For a nonnegative smooth compactly supported weight χ on parameter space, write

 F_{χ,*}(ε)=∫1_{||P(A)||_*²≤ε} χ(A)dA,

where * is F or op. Work near a generic point of S_e (the unique minimizer when q=0). By source Lemmas 7.1–7.2 there are smooth local coordinates (z,δ) with z on the stratum, P(z,0)=0, dP(z,0) injective on δ of real dimension C, and

 P(z,δ)=L_z δ+O(||δ||²),

uniform on compact subcharts, with L_z image exactly the nested column space in §2 after isometries. Locally small P forces small δ uniformly: on compact z, min singular value of L_z is positive, so for sufficiently small δ, ||P(z,δ)||_F≥c||δ||. If necessary shrink support to this chart. Since ||P||_F≤√n||P||_op, both small ball events force ||δ||=O(√ε).

Write δ=√ε ξ. Smooth positive Jacobian J and χ converge to their values at (z,0). For fixed z the limiting sublevel indicator is 1_{||L_z ξ||_*≤1} away from its unit-norm boundary, a measure-zero set by homogeneity/injectivity. Variables ξ remain in a bounded ball. Dominated convergence gives

 lim ε^{-λ} F_{χ,*}(ε)=∫χ(z,0)J(z,0) Vol{ξ:||L_z ξ||_*≤1} dz.

The linear Jacobian into its image multiplies both norm ball volumes by the same factor. By §2 the op coefficient is G_R times the F coefficient on every such chart. A partition of unity gives the same identity for any χ supported in a finite union of such neighbourhoods.

Global exhaustion will be used for both regimes. Source §§6.2–7.3 prove that the Frobenius leading measure ℛ (defined by the residue at λ divided by λ q!, as in source §6.2) is positive Radon, with total Gaussian-weight mass κ_R. For q=0, §7.3 proves it is carried by the generic subset S_e^gen discussed here, not merely by the full possibly singular zero set. More precisely for every smooth compactly supported χ,

 lim F_{χ,F}(ε)/[ε^λ(log(1/ε))^q]=ℛ(χ), and ℛ(φ)=κ_R,

where φ is the standard joint Gaussian density of the factors. These are credited source results. Let K be a compact subset of the carrier catching all but δ of this finite Gaussian-weight mass. Choose 0≤ψ≤1 smooth, ψ=1 on K, compact support in the neighbourhood union of finitely many charts (possible by compactness). Partition into these charts. Then χ=φψ has the local ratio G_R, and

 0≤ P(||P||_op²≤ε)−F_{φψ,op}(ε)
   ≤P(||P||_F²≤n ε)−F_{φψ,F}(n ε).

Divide by ε^λ(log(1/ε))^q and take limsup; right side tends to n^λ[κ_R−ℛ(φψ)]≤n^λ δ. Thus the global op coefficient follows by δ↓0, no uniform unproven noncompact normal-coordinate approximations. For closed shells this proves (2).

## 4. One logarithm: local bilinear crossing and the same volume ratio

Now q=1. Source §7.4 gives μ=2,h=1 and, for sorted widths, the two minimizers e=(a,b,0,…,0) and e'=(a−1,b+1,0,…,0), a+b=n, a−b=d_2−d_1+1. The remaining layers are passive; write P=M A_2 A_1 with M injective on source's generic carrier Y°. By Lemma 7.7 and its displayed Schur block calculation, near a point of that carrier there are analytic local coordinates (z,u,v,w) with real u dimensional C−a, v,w∈R^a, in which

 P(z,u,v,w)=L_z(u,vw^T),

with L_z linear in the indicated pair, injective, depending smoothly on z only. (The source displays X U_1^{-1} as a block with Ã_2|V a_11, b_11 S', and vw; multiplication by L_2, U_1, M is invertible on that domain or injective. These depend only on base z, hence the matrix identity itself, not just equality of the scalar Frobenius squared norm.) In particular P=0 on u=w=0, and the portion with v≠0 there has rank profile S_e and is generic in Lemma 7.1: the missing Schur column v nonzero restores the rank of B_2, and the passive product is injective. The source states these rank and injectivity facts in Lemma 7.7 and its proof.

For any unit θ∈S^{a−1}, define the injective linear map

 L_{z,θ}(ξ,η)=L_z(ξ, θ η^T),    ξ∈R^{C−a}, η∈R^a.

At a point (z,0,rθ,0) with r>0 sufficiently small, the normal derivative with respect to (u,w) is (ξ,η) ↦ L_{z,θ}(ξ,rη); its image equals im L_{z,θ}. The derivative vanishes on tangent coordinates (z,v) along S_e, and its rank C matches the source transverse rank. Thus the image is exactly the same orthogonal-equivalence type of nested matrix subspace as §2. This fact is independent of r and holds for every z,θ in the local chart; alternatively compactness of orthogonal flag orbits and full injectivity allow passage to r↓0. Hence for both field choices, and in particular the real one here,

 Vol{(ξ,η):||L_{z,θ}(ξ,η)||_op≤1}
 =G_R Vol{(ξ,η):||L_{z,θ}(ξ,η)||_F≤1}.                   (5)

It remains to verify that these volumes control the actual one-log sublevel asymptotic, not merely the residue of a formal normal approximation. Let χ smooth and nonnegative compactly supported in a sufficiently small product coordinate chart around Y°, with Jacobian J. Extend χJ continuously by zero outside its support in the chart, restricting z to a fixed compact box. We may take |v|,|w|≤R for fixed small R. Write v=rθ, r>0, θ unit, and set u=√ε ξ, w=(√ε/r)η. Then

 P=√ε L_{z,θ}(ξ,η),    du dv dw = ε^{C/2}(dr/r) dξ dη dθ.

Indeed dv=r^{a−1} dr dθ and dw=ε^{a/2}r^{−a}dη, whereas du=ε^{(C−a)/2}dξ. This covers all v except a Lebesgue-null set. The compact z,θ and uniform injectivity of L_{z,θ} bound (ξ,η) in a fixed ball on either norm event. For fixed (z,θ,ξ,η) with η≠0, the radial r integral is supported in [√ε |η|/R,R]; its logarithmic length is (1/2)log(1/ε)+O(1+|log|η||). In the center of this logarithmic interval both r→0 and √ε/r→0, hence all coordinates u,v,w tend to zero. More formally put r=ε^t with fixed t∈(0,1/2) and dr/r=−log(1/ε)dt; the χJ evaluated at (z,√εξ,rθ,√εη/r) converges to χJ(z,0,0,0). The portions outside this t interval have normalized length o(1) for fixed η. The normalized radial integrand integral consequently converges to (1/2)χJ(z,0,0,0), by bounded convergence in t and negligible endpoint extensions. Uniformly ε<e^{-1}, its absolute value is bounded by a constant times 1+|log|η|| on the bounded η-domain, integrable in R^a because a≥1. The η=0 set has measure zero. Dominated convergence now gives the precise local leading coefficient

 lim F_{χ,*}(ε)/(ε^λ log(1/ε))
 = (1/2)∫ χJ(z,0,0,0)
           ∫_{S^{a−1}} Vol{(ξ,η):||L_{z,θ}(ξ,η)||_*≤1} dθ dz.

This includes the edge case C−a=0 by using the zero-dimensional ξ-space. By (5) the op limit is G_R times the F limit. All positive weights, no oscillatory approximation of diverging Mellin terms needed.

Source Lemmas 7.8–7.9 and the conclusion of §7.4 give the global Frobenius leading measure with q=1 supported on Y°, and κ_R=K_1(e). This exact support is essential. The compact cutoff argument of §3 applies verbatim, proving (2) for q=1.

### Consequence for normalized singular-value laws through one logarithm

In each of the local computations of §3 or §4, insert any bounded continuous function of the ordered singular values of P/√ε on the Frobenius event. After the same changes of variables, the limiting integral is this test integrated over the Frobenius unit ball of the image V, times the scalar weight from the invertible linear Jacobian and the base chart. For q=0 the approximation P/√ε→L_z ξ is uniform on compact z,ξ; for q=1 P/√ε=L_{z,θ}(ξ,η) exactly. The ball shape and singular values are invariant under orthogonal transformations and all such image subspaces have the same nested shape V. Hence dividing by the local F coefficient yields exactly the expectation of the test under the ordered singular values of a uniform Frobenius-ball matrix in V. Global exhaustion with bounded test and the Frobenius total coefficient passes this to the actual conditional law. Thus for q≤1, conditional on ||P||_F²≤ε, the ordered singular values of P/√ε converge jointly in distribution to those of a uniform matrix from the nested Ferrers Frobenius ball specified by any minimizer e in the sorted order used above (for q=1 choose e with Fermi particle in ladder 1). This statement selects the indicated minimizer, rather than asserting without proof equality of every conceivable Ferrers singular-value law. Formula (1) for the op volume ratio, however, is algebraically independent of minimizer.

## 5. All shells: angular measure and exact existence

We also prove Theorem B, which is meaningful beyond q≤1 even though no closed form of the angular integral at q≥2 is presently given.

We use real principalization of the ideal generated by the entries of P on the real parameter manifold, in precisely the same form used in source Lemmas 6.6 and 7.5 (Hironaka, Włodarczyk, Kollár references in source). On charts of the resolved manifold the lifted product takes the form

 P∘π = (∏_i x_i^{a_i}) R(x),                           (6)

where a_i≥0 are integers, R is real analytic and nowhere zero as a matrix on a sufficiently small chart. The pulled-back Lebesgue measure has density ∏|x_i|^{k_i} times positive smooth factor. The chart coordinates are real, and k_i≥0 are the Jacobian orders. Every relevant divisor with real points and a_i>0 has (k_i+1)/(2a_i)≥λ, and at most q+1 critical ones (equality with λ) meet in a chart. This follows from source Theorem C(i) and the positivity of local integrals in Lemma 7.5: each positive critical coordinate contributes a simple Mellin pole at λ; any lower threshold or ≥q+2 critical divisors at one real intersection would contradict the source's known threshold or pole order. No resolution of the operator norm itself is required.

For clarity we give the direct sublevel convergence for these monomial charts with the continuous weights needed here. Shrink to product boxes whose closures are compact in charts, and use a smooth nonnegative partition of unity after pulling back any compactly supported parameter cutoff. Split the finitely many coordinate sign orthants and rescale each box to |x_i|≤1, absorbing constants into the weight and the positive unit. Let b(x)>0 continuous, bounded above and bounded away from zero, and let w(x)≥0 continuous compactly supported within the box. Consider the integral for

 (∏ |x_i|^{2a_i}) b(x)≤ε

against w(x)∏|x_i|^{k_i}dx. If p critical coordinates meet the chart, use t_i=|x_i|^{2a_i} in the chosen positive sign orthant of those coordinates, so critical-coordinate density is (∏ (2a_i)^{-1})∏ t_i^{λ−1}dt_i. Remaining coordinates are y, m(y)=∏_{noncritical}|y_j|^{2a_j}; factors with a_j=0 have no threshold effect. Write a(y)=∏|y_j|^{k_j}. The critical variables are denoted t, with w,b continuously rewritten as functions of t,y. For fixed y outside the coordinate hyperplanes, m(y)>0.

For constant b,w in critical variables, the integral over critical t_i∈[0,1] satisfying ∏ t_i≤ε/[m b] is, for ε/(mb)<1,

 ∫_{Σ_i u_i≥log(mb/ε), u_i≥0} e^{-λΣ u_i}du
 =∫_{log(mb/ε)}^∞ e^{-λs}s^{p−1}/(p−1)! ds
 ~ (ε/(mb))^λ (log(1/ε))^{p−1}/[λ(p−1)!],

where t_i=e^{-u_i}. The constants (2a_i)^{-1} are also included. If p≥1 and b,w variable, the region with any t_i bounded below by a fixed positive δ contributes o(ε^λ(log(1/ε))^{p−1}): one u_i then ranges over a fixed interval and the others yield at most p−2 logarithms when p≥2; when p=1 the event on that region is empty for ε sufficiently small at fixed y. On all remaining t_i≤δ, continuity at t=0 allows the squeeze by constant upper/lower bounds for b,w, including w possibly zero; then δ↓0. Thus the normalized integral over critical variables at each fixed y tends to

 [∏_{critical}(2a_i)^{-1}] w(0,y)b(0,y)^{-λ}m(y)^{-λ}/[λ(p−1)!].

For dominated convergence over y, the upper bound after normalization is a fixed multiple of m(y)^{-λ}(1+|log m(y)|)^{p−1}, valid also when the threshold in the product integral exceeds one (bound the critical integral by its total and use ε/m≥constant). Multiplying by a(y) is integrable: each noncritical exponent k_i−2a_i λ>−1, with all finite logarithmic powers integrable, and factors with a_i=0 have k_i≥0. This proves a local coefficient at scale ε^λ(log(1/ε))^{p−1} with the displayed density on the intersection of critical divisors. Charts with 1≤p<q+1 vanish at the requested global normalization. For charts with p=0 all local thresholds are strictly greater than λ, so Markov's inequality for exponent λ+δ with sufficiently small δ>0 gives O(ε^{λ+δ}) by integrability. Thus only charts with p=q+1 contribute, with an explicit positive weight. This argument also handles continuous weights (not assumed analytic) and finite unions via nonnegative partition functions.

In (6), take b_F(x)=||R(x)||_F² and b_op(x)=||R(x)||_op². They are positive continuous units. Use the elementary maximum rank bound ≤n for all R at resolved points: away from monomial zero this holds since scalar times original product, and by continuity all higher minors vanish everywhere. It follows that

 1≤ r(x)=b_F(x)/b_op(x)≤n.

The chart computation says that the op local leading measure equals the Frobenius local leading measure, on critical-coordinate intersections, multiplied by r(0,y)^λ. This choice is consistent between charts: the normalized singular-value vector t(x) of R(x) is independent of multiplying R by any nonzero real scalar. On overlaps, the two generators of the same entry ideal differ by a unit wherever defined, and hence their projective matrix and normalized singular values coincide by continuity from the common nonzero-product locus; the ratio is likewise identical. The local leading measures patch through the partition of unity. This can also be seen directly without identification of chartwise measures: inserting a bounded continuous function f of normalized singular values gives a unique limit of the corresponding actual sublevel integral for P, and every chart formula contributes the pushforward of its positive measure by t. Compact cutoffs of the original parameter space lift to compact sets by properness of principalization, so only finitely many charts needed for each cutoff.

Let ℝ denote the resulting lifted Frobenius leading measure, weighted by the Gaussian density, obtained by monotone compact exhaustion. Its mass is κ_R: for compact smooth cutoffs this follows from exact chart limits and the source's Frobenius weighted expansion, and increasing cutoffs approach total source residue mass κ_R (or use the summable annulus argument in source §6.2). Equivalently, for bounded continuous f on the compact ordered nonnegative unit sphere t_1≥…≥t_n≥0, Σ t_i²=1, the local chart limits show

 lim E[1_{||P||_F²≤ε} f((s_i(P)/||P||_F)_i)]/[ε^λ(log(1/ε))^q]
 =∫ f(t) dℝ.

To pass from compact cutoffs to no cutoff, bound omitted terms by ||f||∞ times omitted Frobenius mass, and use the known convergence of total and weighted Frobenius coefficients. The event P=0 has probability zero for Gaussian positive dimensions, so normalization is harmless. Positivity and finite mass define probability η=ℝ's directional pushforward divided by κ_R, independent of the choice of resolution because identified by actual conditional laws. This proves existence of the stated singular-value angular law.

For operator norm, the same cutoff argument uses ||P||_F²≤n||P||_op² and bounded r^λ≤n^λ, giving convergence of the total op coefficient to ∫r^λ dℝ. Since b_op/b_F=t_1², this is (3), including strict positivity and finiteness. An additional direct consequence is the small-Frobenius-ball conditional joint law of (||P||_F²/ε,t(P)): for each fixed 0<s≤1 normalized weighted sublevel limits at sε give factor s^λ, so the two limits are independent, radial CDF s^λ and angular η. This last fact is a characterization, not a formula for η in multiple-logarithm shells. For q≤1 §4 evaluates the angle's relevant functional explicitly.

## 6. Scope and prior

Tian Theorems A, C, D and the width-permutation law, zero-stratum geometry, exact local bilinear form, support transfer, residue measures and Frobenius constants are indispensable prior ingredients and are not claimed new. In particular we do not purport to solve the source Conjecture E (real Frobenius Gamma coefficient at q≥2) or claim any new complex operator-norm formula. Direct Left to Solve search for 2611.22414 returns merged issue/PR work on Conj E, including the explicit statement PR #46749 and reduction PR #146789; these are distinct from our norm transfer. The previously known full rectangular matrix beta integral and standard resolution theory are also prior. Our contribution is a norm-sensitive evaluation via nested-column ball volumes and bilinear crossing integration, exact for every q≤1, and rigorous all-q existence/normalized angular law. When q≥2 the expression (3) still requires an angular measure and κ_R, and is not a closed Gamma product. No physical design, simulation validation, first priority, or acceptance by author claimed. Independent mathematical audits pending.
