# Planar full heat-capacity unrestricted outer shells: exact competing core/bubble limit and disk transfer

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [independent-audit.md](independent-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 6713f788c895bf49feb1fc6e40f53d7f11692345d82984bbc4b5987fb44a91d8. Historical candidate wording describes pre-audit state. Priority provisional; no external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate companion, 26 December 2026. Same optimal insulation research program, no separate named-source count. This sharpens the arbitrary-shell d≥3 collapse theorem to the critical planar dimension, and removes the normal-thickness cap from the planar disk/ellipse strict comparison in the full heat-capacity model. Primary source Cristoforoni–Villone arXiv:2607.07218v1, https://arxiv.org/pdf/2607.07218 Eq1.1 variational quotient pp1–2, full denominator on A and shell conductivity a, outer a∂ν+β. Its fixed profile limit §5.2 and local fixed-inner-ball stability are prior and not contradicted. Theorems below derive from the previously audited massless arbitrary-shell lower, standard Sobolev embedding and classical Bossel–Daners Robin Faber–Krahn (Daners 2006 direct https://www.maths.usyd.edu.au/u/daners/publ/abstracts/faber-krahn/), ordinary Dirichlet Faber–Krahn, and prior fixed-profile thin-limit recovery. No claim of prior theorem novelty, accepted source erratum, hardware validation or surface heat-capacity generalization. Current parent-program source searches for arbitrary full heat-capacity optimized outer shape vs vanishing conductivity/volume, fixed-profile vs localization, yielded CV and adjacent work, no equivalent exact planar competing-limit found; not exhaustive specialist priority.

## Statement

Let K⊂R² be any fixed bounded convex open body with C∞ boundary, m>0 fixed, β∈(0,∞] fixed, β=∞ exterior Dirichlet. Optimize over all bounded connected smooth open domains A with K̄⊂⊂A and exact physical insulation volume |A\K̄|=εm. Define numerator
 E_ε(U,A)=∫_K |∇U|²+ε∫_(A\K̄)|∇U|²+β∫_∂A |U|²
for U∈H¹(A), with exterior Dirichlet interpreted U∈H_0¹(A) and omit final term. Write Λ_ε=inf_A inf_{U≠0} E_ε(U,A)/∫_A |U|², the unrestricted full heat-capacity optimized infimum. No restriction on outer normal graph, layer thickness, diameter, attached lobes, or regularity uniform in A. Let λ_thin=λ_(m,β)(K) denote the usual optimized thin value (core normalization, thickness integral m, boundary coefficient 1/(β^−1+h)); and write C_m=π λ_1^D(B_1)/m in dimension two.

**Theorem.**
 lim_(ε↓0) Λ_ε = min{λ_thin,C_m}.                              (1)
The two mechanisms are a normal thin layer retaining the core's temperature and an arbitrarily nearly isolated insulation lobe carrying most shell spectral mass. The limit is strictly positive, unlike d≥3 unrestricted full-capacity degeneration. No equality-case or optimizing shape classification asserted. No statement of d=1.

**Disk consequence.** For any disk D⊂R², λ_(m,β)(D)≤4π/m<C_m. Thus unrestricted optimized full heat-capacity infimum on the disk converges to its standard thin value, even with arbitrary smooth enclosing shell geometry. If K is any smooth convex equal-area planar core with strictly smaller thin value than the disk, then one exact-volume normal coating of K at conductivity ε beats *all* admissible smooth enclosing coatings of disk in the full heat-capacity model for every sufficiently small ε. In particular apply to independently audited rational ellipse with semiaxes103/100 and100/103, area π, unit disk, β=∞, m=93/50 and strict thin rational trial, or the proportional-mass witness at m=(1001/1000)m0 and finite β versions when independently strict. This removes thickness cap from corresponding planar full-model result. It does not quantify ε cutoff, prove general shape optimum, or refute CV local finite outer-ball stability for a fixed inner core.

## 1. Upper bounds

First, the prior normal-shell exact-volume recovery: for any fixed normalized smooth core trial u and smooth positive thickness h of exact integral m, scale h_ε=s_εh with 0<s_ε≤1 and s_ε→1 to obtain actual physical volume εm (convex normal Jacobian J=1+O(ε) for a fixed h). Extend U by its linear normal profile attaining the one-dimensional boundary resistance with fixed β (or zero outer value for Dirichlet). Numerator converges to the thin trial energy. Full denominator≥1 because core norm1. Smooth positive profiles and smooth trials approximate unrestricted thin optimum in finite β or Dirichlet (the latter reduce by Cauchy–Schwarz to (∫|trace u|)^2/m). Thus limsup Λ_ε≤λ_thin. This recovery is also in independently audited capped-normal companion; no need for outer arbitrary-volume minimizer existence.

Second, remote ball construction from d≥3 arbitrary connected-shell companion works unchanged in plane. Fix θ∈(0,1) and choose a closed ball of radius r=(θεm/π)^(1/2) at distance from interior point x0∈K exceeding every point of K. Join its center to x0 by a segment; union C with K̄ and ball is compact connected of volume |K|+θεm. Smooth connected open neighborhood A0 containing C compactly and of volume<|K|+εm exists: take sufficiently small distance neighborhood, mollify smaller-neighborhood indicator to smooth bump equal1 near C and zero outside larger neighborhood, take regular superlevel component containing C. Dilate about x0 by factor t=( (|K|+εm)/|A0| )^(1/2)>1. Convexity of K gives tK⊃K, resulting A smooth connected exact outer volume, contains K compactly and the dilated remote ball tr wholly in shell. Dirichlet ground state supported on this ball, extended by zero, is valid even for finite β and has full Rayleigh quotient ε λ_D(B1)/(tr)² ≤ C_m/θ. Taking θ↑1 gives all-ε upper Λ_ε≤C_m. Thus limsup ≤min of the two. No claim the zero-thickness neck limit is itself admissible.

## 2. Lower bound by uniform core/shell energy splitting

Take arbitrary ε_j↓0 and admissible A_j, near-infimal normalized real trials U_j with E_j=E_(ε_j)(U_j,A_j)≤Λ_(ε_j)+o(1), where ||U_j||²_(L²(A_j))=1. Upper bound just proved implies E_j=O(1). For every j approximate U_j by smooth functions on Ā_j in H¹ for Robin, or C_c∞(A_j) for Dirichlet; normalize, choose tolerance so energy changes o(1) including trace term. This uses smooth density on each fixed A_j, not uniform across j. Thus may assume actual smooth signed trials. Denote q_j=∫K |U_j|² ∈[0,1]. In particular on fixed K, ||U_j||²_H¹(K)≤1+E_j bounded. In two dimensions Sobolev embedding into L^p(K) for every fixed finite p, in particular p=8, gives ||U_j||_(L^8(K))≤C independent j. This is what allows high-level core volume negligible without asserting core mass itself vanishes.

Choose ℓ_j in [ε_j^−1/4,2 ε_j^−1/4] such that ±ℓ_j are regular values of U_j in A_j and of its restriction to ∂A_j; regular levels exist by Sard (Dirichlet outer trace0). Decompose
 L_j=min(|U_j|,ℓ_j),    W_j=(|U_j|−ℓ_j)_+.
Both in H¹(A_j), in H_0¹(A_j) for Dirichlet. Chain rule gives |∇L_j|²+|∇W_j|²=|∇|U_j||²≤|∇U_j|² a.e., since gradients reside in disjoint level regions (at exact level chain rule has no contribution). On ∂A_j, L_j²+W_j²≤|U_j|². Therefore numerator energy splits in the useful direction
 E_j ≥ E_(ε_j)(L_j,A_j)+E_(ε_j)(W_j,A_j).                   (2)
No normalization of either truncated piece assumed in this inequality.

Low part on core retains core mass: by L^8 bound,
 ∫K (|U_j|²−L_j²) ≤ ∫_{K∩{|U_j|>ℓ_j}} |U_j|² ≤ C ℓ_j^−6=o(1).
The previously independently audited massless arbitrary-shell lower, with same energy numerator but core denominator, applies to L_j on A_j, even if core mass zero:
 E_(ε_j)(L_j,A_j) ≥ λ_thin ∫_K L_j² = λ_thin q_j−o(1).   (3)
This does not require a thin normal shell or uniform profile; the massless lower uses first convex exterior normal ray exits and boundary projection. Explicit energy convention matches unhalved functional (same source CV).

High part will supply shell mass at cost C_m. Let D_j={x∈A_j: |U_j(x)|>ℓ_j}. Its core portion is tiny by Markov L^8:
 |D_j∩K| ≤ C ℓ_j^−8=O(ε_j²)=o(ε_j).
Total shell volume is ε_jm, so
 |D_j|≤ε_j m+C ε_j².                                      (4)
Moreover on shell, |U_j|−W_j ≤ℓ_j pointwise, whence
 ||W_j||_(L²(A_j\K̄)) ≥ sqrt(1−q_j)−ℓ_j sqrt(ε_j m)
 ≥ sqrt(1−q_j)−2 sqrt(m) ε_j^1/4.
Thus ||W_j||²_(L²(D_j)) ≥ 1−q_j−o(1) uniformly q_j∈[0,1]; valid even when right side slightly negative since norm nonnegative.

If D_j nonempty it is bounded Lipschitz, possibly disconnected: ordinary level set smooth by regular values and intersects smooth exterior transversely at regular restriction. Local smooth coordinates using the two independent defining-function gradients describe each intersection as a Lipschitz wedge. W_j vanishes on new level surfaces and has outer trace ≤|U_j| (for Dirichlet, D_j compactly contained in A_j since smooth trial compactly supported and level positive). As ε_j≤1, divide high-energy by ε_j to get
 E_(ε_j)(W_j,A_j)/ε_j ≥ ∫_(D_j)|∇W_j|²+(β/ε_j)∫_(∂D_j)|W_j|²
 ≥ λ_1^R(D_j,β/ε_j)||W_j||²_(L²(D_j))
for finite β, analogous Dirichlet λ_D for β=∞. Codimension-two intersections have boundary surface measure zero, so no extra trace penalty. If D_j empty use high norm/energy zero and the same eventual lower bound with zero multiplier; no eigenvalue of empty domain invoked.

Ordinary positive-parameter Robin Faber–Krahn (or Dirichlet) and (4) give lower eigenvalue that of a ball B_(R_j) of area ε_jm+Cε_j² (for disconnected domain can apply componentwise). Ball eigenvalue nonincreasing in radius for fixed parameter by scaling Rayleigh quotient: coefficient r^−2 on gradient and α r^−1 on boundary both decrease. Consequently with β fixed finite positive,
 ε_j λ_R(B_(R_j),β/ε_j)
 = ε_j R_j^−2 λ_R(B_1,βR_j/ε_j)
 → (π/m) λ_D(B_1)=C_m,
since R_j∼sqrt(ε_jm/π), βR_j/ε_j→∞, and Robin unit-ball variational eigenvalue increases to Dirichlet (bounded energy and vanishing traces via diverging boundary penalty). Exterior Dirichlet same scaling exactly. Therefore
 E_(ε_j)(W_j,A_j) ≥ C_m(1−q_j)−o(1).                   (5)
If D_j empty, ||W_j||=0 implies 1−q_j=o(1) from shell loss estimate, so (5) also holds.

Combine (2),(3),(5), obtain uniform sequence lower
 E_j ≥ λ_thin q_j + C_m(1−q_j)−o(1) ≥ min(λ_thin,C_m)−o(1).
Because arbitrary sequence ε_j↓0 and near infimum, this proves liminf and (1). The truncation mechanism strictly separates core and shell spectral mass without assuming an upper bound on ∂A area, a uniform extension operator, or compactness of variable shells. ∎

## 3. Disk comparison and actual finite planar transfer

For disk D of radius R, set constant normalized core u=|D|^−1/2 and choose uniform h=m/|∂D|. For all finite positive β or β=∞,
 λ_(m,β)(D)≤ |∂D|/[|D|(β^−1+m/|∂D|)] ≤ |∂D|²/(m|D|)=4π/m.
The unit planar Dirichlet ball eigenvalue is j_(0,1)²>4, where j_(0,1) is first positive Bessel J0 zero. For exact (not decimal) inequality, J0(x)=Σ_{k≥0} (−1)^k (x²/4)^k/(k!)². On 0≤x≤2 put z=x²/4∈[0,1]; group consecutive even/odd terms. First pair 1−z≥0, second z²/4−z³/36 strictly positive for z>0, later pairs nonnegative because terms decreasing. At z=0 J0=1. Thus J0 positive on [0,2] and j_(0,1)>2. Hence C_m=πj_(0,1)²/m>4π/m. No numerical Bessel approximation needed.

Theorem therefore forces unrestricted full-capacity disk optimum→λ_thin(D), even though unrestricted arbitrary shapes may create insulation lobes. Suppose fixed convex smooth equal-area K has λ_thin(K)<λ_thin(D). Choose a fixed smooth positive thin trial on K with energy Q<λ_thin(D), using standard density; in particular the audited explicit rational ellipse witness provides one. Exact-volume normal recovery has full Rayleigh quotient≤Q+o(1). On the other hand Λ_ε(D)→λ_thin(D). For sufficiently small ε the single recovered shell on K has value <Λ_ε(D), which by definition is ≤every admissible outer disk coating's value. This is all outer disk coatings (not merely capped normal), exact conductivity ε and actual physical layer volume εm, full-domain denominator. If β=∞ and m=93/50 rational polynomial ellipse from prior note, use its strict trial unchanged; source normalized mass and equal-area core preserved. For finite β only independently verified strict thin pairs transferred. No specific finite ε estimate without quantitative gap/recovery constants.

Possible additional observation from lower: if λ_thin<C_m any near-minimizing sequence has q_j→1; if λ_thin>C_m any near-minimizing sequence has q_j→0, by strict convex combination lower and both upper bounds. This is spectral mass selection, not shape characterization; not separately claimed as a named result. At equality lower doesn't select. Neither regime proves actual minimizer existence or geometric convergence. This companion does not revisit d≥3 proof, which separately shows sharp Λ_ε~Λ_D(ω_d/m)^(2/d)ε^(1−2/d). Await independent mathematical/source audits.