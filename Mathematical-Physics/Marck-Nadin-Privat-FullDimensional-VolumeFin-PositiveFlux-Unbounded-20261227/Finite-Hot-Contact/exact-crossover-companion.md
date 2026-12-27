# Exact uniform finite-contact crossover coefficient on near-tiled fin columns
Two independent internal mathematical/source audits passed, 27 December 2026. Pure mathematical variational model; no hardware, manufactured geometry, pressure drop, or empirical claim.

## 1. Source, prior and theorem
Marck–Nadin–Privat, arXiv1310.2214v2 §4.3 Eq26–27, SIAM J Appl Math74 (2014)1194–1218 DOI10.1137/130941377, directly inspected. The original multidimensional model has fixed inlet temperature and lateral/outlet Robin, not finite hot contact; original outward-normal sign of Eq27 is opposite to the positive inward extraction objective considered here. Earlier ideal-temperature theorem and exact7656B finite-contact ceiling/crossover-order companion are credited. Important prior for Robin hot-side contact and variational fin modeling: *A Variational Formulation for Fins with Nonzero Contact Thermal Resistance at the Base*, Axioms12(1)54 (2023), DOI10.3390/axioms12010054, https://www.mdpi.com/2075-1680/12/1/54, directly consulted. The standard one-dimensional hyperbolic-cosine insulated-tip fin formula and scalar series conductance are prior classical mechanisms, not new engineering formulas. Distinct result here rigorously derives the exact effective coefficient in the full spatial PDE on an exact-volume many-column geometry and obtains error uniform in all positive hot conductances.

Recall B=(0,1)^{d−1}×(0,1), d≥2, V∈(0,1), k,h>0, h_r≥0, g>0, reservoir excess ΔT>0. Unit inlet and outlet fixed. For normalized temperature solve Δu=0 with k∂νu=g(1−u) on inlet, −k∂νu=h u on exposed lateral boundary, −k∂νu=h_r u on outlet. The positive inlet flux obeys Q/ΔT=min E_g over H¹(Ω), where
E_g(w)=k∫Ω|∇w|²+h∫lat w²+h_r∫out w²+g∫in(w−1)².
This exact energy identity from earlier finite-contact companion follows by testing Euler equation by u; no prescribed solid inlet temperature. The shape class has no minimum feature size.

Use the near-tiled family Ω_r of that companion: cross-section D=(0,1)^{d−1}, partition into M^{d−1} cells, r=(1−1/M)/M, δ=r, L=√r. N=M^{d−1}−1 cross cubes Q_j of side r and remaining cell trunk T of side r/2, all centered with disjoint closures. A_r=N r^{d−1}=1−O(r), τ=|T|=(r/2)^{d−1}. Ω is open union of bottom slab D×(0,δ), trunk T×(0,1), fingers Q_j×(δ/2,δ+L), top slab D×(1−b,1), b=(V−τ−(1−τ)δ−A_r L)/(1−τ)→V. For large M, δ+L<1−b. Exact volume V and connected contractible Lipschitz polyhedral solid with full fixed inlet/outlet, established in prior companion and independently checked; no geometry changes here.

Define
β=√(2(d−1)h/k),    κ=kβ tanh β=√(2(d−1)kh) tanh√(2(d−1)h/k)>0.
**Theorem.** As r→0 along that sequence, uniformly over all g>0,
Q(Ω_r)/(ΔT) = [g κ/(κ+g√r)] (1+O(√r)).
All implied constants can depend on k,h,d,V,h_r but not on g. In particular if g√r→γ∈(0,∞), then √r Q/ΔT→γκ/(κ+γ); if g√r→∞, limit κ; if g√r→0, Q/(gΔT)→1. For any fixed g>0, the sharper *absolute deficit* is
g−Q(Ω_r)/ΔT = (g²/κ)√r+O_g(r).
This exact coefficient is specific to L=√r near-tiled columns. It is not a universal geometry-unconstrained surface-budget optimum.

## 2. Sharp lower reduction, with transverse error
Let D_c=Q_j, a (d−1)-cube of side r. For f∈H¹(D_c), m=|D_c|^{-1}∫ f, scaling the unit-cube trace and Poincaré inequalities gives
∫_{∂D_c}|f−m|² ≤ C_d[r^{-1}∫_{D_c}|f−m|²+r∫_{D_c}|∇f|²] ≤ C'_d r∫_{D_c}|∇f|².
For d=2 this is interval endpoint counting and standard one-dimensional trace/Poincaré, same scaling. It follows for 0<ε<1 by |m+v|²≥(1−ε)|m|²−ε^{-1}|v|² that
h∫_{∂D_c}|f|² ≥ (1−ε)h|∂D_c|m²− C h r ε^{-1}∫_{D_c}|∇f|².
Choose ε=√r. For all sufficiently small r, C h√r≤k, hence adding the actual transverse gradient energy absorbs the trace error:
k∫_{D_c}|∇_⊥ f|²+h∫_{∂D_c}|f|² ≥ (1−√r)h|∂D_c|m².
Note |∂D_c|=2(d−1)r^{d−2}. This estimate preserves the entire separate vertical gradient energy and exact asymptotic lateral coefficient.

Apply to every cooled cross-sectional slice z∈(δ,δ+L) of each actual column, whose entire vertical side there is exposed lateral boundary. For any w∈H¹(Ω), let m_j(z) be Q_j-average on (0,δ+L) (valid restriction to actual solid). Jensen for z-derivative and inlet square, Fubini and disjoint interiors/side patches imply
E_g(w) ≥ Σ_j |Q_j| { k∫_0^{δ+L}|m_j′|² + b_r ∫_δ^{δ+L}m_j² + g[m_j(0)−1]² },
b_r=2(d−1)h(1−√r)/r.
No trace estimate at uncooled base layer z∈(0,δ); discard transverse energy there. Other solid terms nonnegative and omitted. Traces of sliced cross-sections on actual sides agree a.e. with Sobolev boundary traces, by restriction to product column and standard density or slicing; inlet average trace by same argument.

For fixed s=m_j(0), t=m_j(δ), base interval derivative energy ≥k(t−s)²/δ. On cooled interval of length L, minimize k∫|v′|²+b_r∫v² with v(0)=t and free endpoint. Unique solution v(z)=t cosh[(L−z)√(b_r/k)]/cosh[L√(b_r/k)], natural endpoint v′(L)=0; integration by parts gives minimum K_c t², K_c=√(k b_r) tanh[L√(b_r/k)]. This is standard 1D formula used here as rigorous lower comparison, not replacing the PDE by an assumed 1D model. Minimizing k(t−s)²/δ+K_c t² over all real t gives K_- s², where
K_-=(δ/k+K_c^{-1})^{-1}.
Now √r K_c=kβ√(1−√r) tanh[β√(1−√r)]=κ+O(√r); δ/k=r/k implies
K_-=(κ/√r)(1+O(√r)).
All constants depend only on fixed parameters. Finally minimize K_-s²+g(s−1)² over real s, obtaining g K_-/(g+K_-). Summing exact area gives
Q/ΔT ≥ A_r g K_-/(g+K_-).                                      (1)

## 3. Matching upper trial in actual geometry
Take a single function w_r(z) independent of cross coordinates on Ω. Let w_r=1 for 0≤z≤δ. On δ≤z≤δ+L use
w_r(z)=cosh[β(1−(z−δ)/L)]/cosh β.
Beyond z=δ+L, extend linearly from w_r(δ+L)=1/coshβ to zero over fixed η=(1−V)/4, and set zero after that. For all large M, δ+L+η<1−b. Thus extension only in trunk before top, all outlet/top traces zero, no issue with fixed outlet. This is a globally Lipschitz-in-z admissible H¹ trial for each r, continuous at interfaces, exactly trace1 on inlet.

On each finger above δ, full vertical gradient energy plus actual exposed vertical side convection is exactly
|Q_j| [k∫_δ^{δ+L}|w_r′|² + (2(d−1)h/r)∫_δ^{δ+L}w_r²]
= |Q_j| κ/√r
by the same exact cosh solution with full coefficient. On finger caps at δ+L, convective energy ≤h A_r (finite order1; tip was free in lower reduction). Exposed bottom slab ledges and sides area≤1+2(d−1)δ, temperature≤1, no gradient there. The trunk contribution over (δ,δ+L) to gradient energy is O(τ/L)=O(r^{d−3/2}), bounded since d≥2; its exposed vertical side area there O(r^{d−2}L) likewise bounded. Over linear decline interval of fixed length η, gradient O(τ/η) and exposed side area O(r^{d−2}η) bounded, including d=2. Trunk above extension and top slab identically zero. The bottom/trunk overlap is counted at most once, ignoring all contributions already bounded or zero. Thus total cold energy (all gradient and cold Robin terms) of w_r is
E_cold(w_r) ≤ A_r κ/√r+C ≤ κ/√r+C=:K_+,
with C independent r,g (can take C positive fixed). V,h_r fixed; no assumptions at uncooled or artificial cross surfaces.

Use scalar s w_r, whose inlet trace is constant s over full unit face. Exact energy bound E_g(s w_r)≤K_+ s²+g(s−1)² gives
Q/ΔT ≤ g K_+/(g+K_+),      K_+=(κ/√r)(1+O(√r)).              (2)
The scalar s is freely chosen for each g>0.

## 4. Uniform crossover and fixed-g precise deficit
Let K=κ/√r and F_g(K)=g K/(g+K). For K′/K∈[1−e,1+e] with 0≤e≤1/2,
F_g(K′)/F_g(K)=(K′/K)(g+K)/(g+K′)
lies between min(1,K′/K) and max(1,K′/K), for every g>0. Thus (1)–(2), A_r=1−O(r), and K±/K=1+O(√r) prove the relative error uniform in all g>0. Scaling by √r gives the announced crossover limits, including g√r→∞ and 0. No interchange of limit and fixed g assumption needed.

For fixed g the quantitative relative error alone would not identify the deficit coefficient, so use the sharp scalar sandwiches:
g−F_g(K_+) ≤ g−Q/ΔT ≤ g−A_r F_g(K_-)
= g²/(g+K_-)+(1−A_r)F_g(K_-).
Left lower bound is g²/(g+K_+). Since both K±=κ/√r+O(1), elementary reciprocal expansion yields g²/(g+K±)=(g²/κ)√r+O_g(r), and (1−A_r)F_g(K_-)≤g O(r). Both bounds therefore match the displayed fixed-g deficit.

## Scope and priority
The coefficient derives from genuine multidimensional lower coercive trace reduction and an actual feasible global trial, with matching error uniform in g. Existing standard finite hot contact, insulated-tip 1D fin coefficient, and series conductance all credited, particularly Axioms2023 Robin-base variational paper. Conventional exact searches finite thermal contact fin unrestricted shape fixed volume, near-tiled columns, crossover found ordinary optimization of prescribed fin profiles and parent prior, not this exact spatial uniform coefficient; specialist archive coverage incomplete. No first priority or accepted external result. No claim rate or coefficient uniform over all admissible shapes, sharp surface-budget bound, dynamic thermal system, or physical cooling validation. Constant h in arbitrarily crowded vanishing gaps is only the stipulated mathematical model.