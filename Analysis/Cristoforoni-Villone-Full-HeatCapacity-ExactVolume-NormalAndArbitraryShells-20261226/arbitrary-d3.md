# Unrestricted full-heat-capacity shell optimization collapses at an exact universal rate in d≥3

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks PASSED: [arbitrary-d3-formal-audit.md](arbitrary-d3-formal-audit.md), [arbitrary-d3-geometry-audit.md](arbitrary-d3-geometry-audit.md). Frozen pre-status SHA-256 f56bd7ecdbcfef98159d990a745cc712842295b5eaceb446513b070321ba376c. Historical candidate wording describes pre-audit state. Research priority provisional, no human peer review or full Lean formalization claim. See [priority review](priority-screen.md). 

Candidate companion, 26 December 2026. Same thermal-insulation program, not a separate named-problem count. Exact mathematical full heat-capacity model of Cristoforoni–Villone, *Symmetry-breaking and local stability of a two-phase eigenvalue problem in optimal insulation*, arXiv:2607.07218v1 (8 July 2026), https://arxiv.org/pdf/2607.07218 Eq(1.1), variational quotient pp1–2. Unlike their fixed normal-profile limit (§5.2) and local finite outer-ball stability, here the outer shape varies arbitrarily with conductivity, subject only to smooth connected enclosure and exact insulation volume. No contradiction to local stability or fixed-profile asymptotic. This complements (i) massless arbitrary-shell positive optimized thin limit and (ii) full-heat-capacity controlled normal-shell positive optimized thin limit. The latter cap matters essentially.

Classical prior used: ordinary Dirichlet Faber–Krahn, Bossel (1986)/Daners (2006) Robin Faber–Krahn for positive boundary coefficient on bounded Lipschitz domains, direct Daniel Daners primary https://www.maths.usyd.edu.au/u/daners/publ/abstracts/faber-krahn/ (and author's paper linked there), Robin eigenvalue monotonic Dirichlet limit on fixed ball. Also Cox–Kawohl–Uhlig, *On the Optimal Insulation of Conductors*, JOTA 100 (1999), pp253–263, explicitly treats conductivity/thickness vanishing under prescribed normal coating (primary indexed author PDF https://www.cmor-faculty.rice.edu/~cox/kawohluhlig.pdf ; direct PDF open unavailable during this check, no detailed theorem claim); fixed-profile thin limits fully prior. Current exact-related queries for full heat-capacity arbitrary thin-volume optimized outer domains, high contrast and shell-localized ball gave CV and neighboring fixed-domain conductivity allocation or prescribed thickness work, no equivalent sharp unrestricted asymptotic identified; not exhaustive. Distinct theorem derives from prior variational tools and previously audited massless lower, not a first-priority assertion.

## Statement

Let d≥3, K fixed bounded open convex body with C∞ boundary, m>0, and fixed β∈(0,∞] (β=∞ denotes exterior Dirichlet). Let A range over all bounded connected smooth open sets containing closure(K) in their interior, with exact volume |A\K̄|=εm. No thickness or curvature restrictions on A, no connectedness requirement on the shell itself. Define
 E_(ε,β)^A(U)=∫_K|∇U|²+ε∫_(A\K̄)|∇U|²+β∫_∂A|U|²
for finite β and U∈H¹(A), and for β=∞ take U∈H_0¹(A) and omit exterior term. Define full eigenvalue λ_(ε,β)(K,A)=inf E(U)/∫_A|U|² and unrestricted optimized infimum Λ_ε=inf_A λ_(ε,β)(K,A). This is source CV Eq1.1 with a=ε. Write ω_d=|B_1| and Λ_D=λ_1^D(B_1), the ordinary unit-ball first Dirichlet eigenvalue.

**Theorem.** In every fixed dimension d≥3, for every such K,m and β,
 lim_(ε↓0) Λ_ε / ε^(1−2/d) = Λ_D (ω_d/m)^(2/d).       (1)
In fact the upper bound Λ_ε≤Λ_D (ω_d/m)^(2/d) ε^(1−2/d) holds for every ε>0 as an infimum. Thus Λ_ε→0 in d≥3, unlike the strictly positive cap-controlled normal-shell or massless limit. Sharp constant independent of core, shape and fixed Robin β. The theorem does not classify the exact optimizers, outer shapes, or d≤2 regimes.

We use the previously audited massless arbitrary-coating bound, with the same explicit energy numerator and core-only denominator:
 E_(ε,β)^A(U)≥ λ_thin(K,m,β) ∫_K |U|²,                  (2)
uniform in A, where λ_thin is the optimized core Robin/Dirichlet thin-thickness energy of mass m. Its proof is by convex exterior normal rays, first exit, J≥1, projected boundary area and one-dimensional series resistance (see companion Optimal-Insulation-All-Convex-Cores-Arbitrary-Finite-Shell-Exact-Volume-Uniform-Lower-Thin-Limit-Strict-Ellipse-Transfer-Companion-20261226.md). For normalized u in core, Cauchy–Schwarz on thickness gives boundary energy at least (∫_∂K|u|)^2/(m+S/β), interpreting β^−1=0 at Dirichlet. Consequently λ_thin>0: otherwise a normalized sequence with ∫|∇u|²→0 would converge by Poincaré (K connected) and compactness to a nonzero constant in H¹, whose boundary integral via trace convergence is strictly positive, contradiction. Inequality (2) also trivially holds when core norm zero. This is the only use of convexity and smooth K beyond geometric construction.

## 1. Sharp upper bound by a remote almost-all-volume chamber

Choose x0∈K as origin. Fix ε>0 and any θ∈(0,1). Choose a closed ball B̄_r(z) wholly outside a large centered ball enclosing K, with ω_d r^d=θεm. Let C be the compact connected set union of K̄, B̄_r(z), and the line segment from x0 to z. Its volume is exactly |K|+θεm because the segment has zero d-volume and the bodies disjoint.

There is a bounded connected C∞ open neighborhood A0 containing C compactly with volume strictly less than |K|+εm. Indeed its open distance neighborhoods C_η are bounded and their volumes tend to |C| as η↓0, by continuity of Lebesgue measure from above for compact C. Choose η with |C_η|<|K|+εm. Construct smooth bump equal1 on a neighborhood of C and zero outside C_η, for example convolve indicator of C_(η/2) with a nonnegative C∞ kernel supported in B_(η/8), of integral1. Choose a regular value in (0,1), by Sard. Its superlevel set is smooth bounded, and take the connected component containing C (entire C lies in that component by connectedness). Boundary remains smooth; C compactly inside and volume≤|C_η|. This does not require an explicit geometric neck parametrization or outer shell star-shapedness.

Now dilate A0 about x0 by factor
 t=[(|K|+εm)/|A0|]^(1/d)>1
to form A=t A0, obtaining smooth connected enclosure with exact desired volume. Since K is convex and x0∈K, tK contains K (indeed closure contained in interior tK for t>1), so K̄⊂⊂ A. The ball tB̄_r(z)=B̄_(tr)(tz) remains wholly outside K because every point of initial ball lies at distance from x0 greater than max_{K̄}|x−x0|, and scaling t≥1 preserves that. It is compactly contained in A.

Use the first ordinary Dirichlet ball eigenfunction on B_(tr)(tz) extended by zero on the rest of A. It belongs to H_0¹(A), has all support in shell, thus no core or outer Robin penalty, and Rayleigh quotient
 ε λ_1^D(B_(tr))=ε Λ_D/(tr)² ≤Λ_D(ω_d/(θ m))^(2/d) ε^(1−2/d).
Pass θ↑1 in the infimum to get exact upper bound. Smooth connected competitors, not disconnected domains, suffice. This bound does not claim the limiting remote-ball with zero-volume neck is admissible or attained.

## 2. Uniform lower by concentrating high-level support

Put p=1−2/d>0. For any sequence ε↓0 choose admissible Aε and normalized trials Uε with energies Eε≤Λ_ε+o(ε^p). By upper bound Eε=O(ε^p)→0. We may assume Uε smooth on closure of Aε for finite β, or smooth compactly supported in Aε for exterior Dirichlet, because for each fixed smooth domain strong H¹ approximation and trace continuity approximate its Rayleigh quotient to arbitrary precision; normalize ∥Uε∥_(L²(Aε))=1. Approximation tolerance can go to zero faster than ε^p separately for each domain, no uniform extension constant required. Real-valued trials suffice by separating real/imaginary parts or positivity. They may be signed; use |Uε| below. From (2),
 ∫_K |Uε|²≤ Eε/λ_thin=O(ε^p).                             (3)
Thus nearly all full normalized mass lies in shell of physical volume εm.

Let ηε=ε^(p/2), and select a level ℓε in [sqrt(ηε/ε),2 sqrt(ηε/ε)] that is a regular value of both signed Uε and −Uε in Aε and their restrictions to ∂Aε (for Dirichlet last automatic). Sard permits such choice since smooth up to boundary and positive level interval length. Define Dε={x∈Aε: |Uε(x)|>ℓε} and Vε=(|Uε|−ℓε)_+ there. It is an admissible H¹(Dε) trial; in Dirichlet case it has zero trace on all ∂Dε, since Uε compactly supported inside Aε. For finite β, Dε is a bounded Lipschitz open set, possibly disconnected: interior level boundaries smooth by regular value; on ∂Aε the intersections of level surface and exterior boundary are transverse by regular restriction, so local intersection of two smooth halfspaces with independent normals, a Lipschitz wedge (use a smooth coordinate map with these two defining functions as first coordinates). Away from intersections boundary is smooth. On the new interior level boundary Vε=0, and on the part of outer boundary Vε≤|Uε|. No core interface issue, since we used globally smooth test approximation across K. If needed apply the Lipschitz-domain Faber–Krahn inequality componentwise; each component volume ≤ total volume and ball eigenvalues decreasing in volume. The regular levels are not chosen from an unproved eigenfunction regularity theorem.

By Markov and (3), high-level volume *inside* K is small:
 |Dε∩K|≤ℓε^−2∫K|Uε|²≤ ε Eε/(ηε λ_thin)=o(ε).
Outside K its volume bounded by εm. Hence
 |Dε|≤εm(1+o(1)).                                          (4)
The L² mass retained in Vε is near one. On shell the truncation loses at most ℓε pointwise, whence
 ||Vε||_(L²(Dε))≥||Vε||_(L²(Aε\K̄))≥||Uε||_(L²(Aε\K̄))−ℓε sqrt(εm)
 ≥sqrt(1−Eε/λ_thin)−2 sqrt(mηε)=1−o(1).                  (5)
Here Vε extended by zero on complement of Dε inside Aε for norm comparison only. In particular Dε nonempty for small ε. This proof does not assume shell or core U bounded pointwise uniformly.

For ε≤1, the coefficient of ∫|∇Uε|² in Eε/ε is 1/ε≥1 on core and 1 on shell. Truncation no increase of gradient, and new level-boundary trace zero gives, for finite β,
 Eε/ε ≥ ∫_(Dε)|∇Vε|²+(β/ε)∫_(∂Dε)|Vε|²
       ≥ λ_1^R(Dε,β/ε) ||Vε||².                          (6)
For exterior Dirichlet same inequality with Dirichlet first eigenvalue and no boundary term. At intersections of level and outer boundaries, the codimension2 edges have surface measure zero. This uses neither extension across outer boundary nor bound on its potentially huge area.

By Bossel–Daners (finite β) or classical Dirichlet Faber–Krahn, and (4), this lower eigenvalue is at least that of a ball B_(Rε) whose volume is an upper bound on |Dε|, Rε=(εm/ω_d)^(1/d)(1+o(1)). More concretely use volume εm+ε Eε/(ηε λ_thin) in the radius definition. For Robin α>0, ball energy decreases as radius increases: scale unit-ball Rayleigh quotient, gradient coefficient r^−2 and boundary α r^−1, each decreasing. This also handles components of Dε if multiple. Scaling gives
 λ_1^R(B_(Rε),β/ε)=Rε^−2 λ_1^R(B_1,β Rε/ε).
Since β fixed positive and d≥3, β Rε/ε→∞, so the last unit-ball eigenvalue tends to Λ_D. For clarity this convergence follows from increasing Robin penalty bounded above by Dirichlet tests; normalized minimizers H¹ precompact in L², traces tend to zero since penalty coefficient diverges (trace compactness/continuity on fixed ball), limit is a Dirichlet admissible trial with energy at least Λ_D. Dirichlet case directly scales by Rε^−2. Combining (5)–(6),
 Eε ≥ ε Rε^−2 (Λ_D−o(1))(1−o(1))
    = ε^(1−2/d) (ω_d/m)^(2/d) (Λ_D−o(1)).
Because Eε approximates unrestricted infimum to o(ε^p), this proves liminf for every sequence. Together upper establishes (1). ∎

## Scope

The heat capacity in the shell allows the ground-state mass to move out of the core when arbitrary geometry is permitted. An infimizing sequence can put almost all insulation volume in a nearly separate room linked by an extremely thin connector, achieving shell-scale Dirichlet energy; the lower proof exhibits concentration of spectral mass on a region of volume εm(1+o(1)) with almost all full L² norm. It does not show geometric convergence to remote ball, nor attainment, nor that every geometric shell sequence actually has such localization. For massless denominator no such mechanism; for capped thin normal shells uniform shell-mass bound precludes it. The exponent p>0 used to force (3), so d=2 or d=1 not claimed. Fixed finite β or Dirichlet only; Robin β varying with ε may produce different scale constants and is not covered. No finite-layer device performance or HVAC claim. No new named-source count; exact asymptotic in source full model arbitrary outer geometries is a distinct companion awaiting independent audits, not an accepted correction to CV's local result.