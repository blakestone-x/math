# Optimal insulation: quantitative uncovered surface and the classical Dirichlet critical kink

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [companion-geometry-audit.md](companion-geometry-audit.md), [companion-formal-audit.md](companion-formal-audit.md). Frozen pre-status SHA-256 32a399540d1ca3f46e0dfb922c5b6f36e3d7f24f370b5812b1dffe9bd8084bfa. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). Private working paths replaced with descriptive manuscript references; no mathematical edits.

Candidate companion to frozen manuscript DellaPietra-Oliva-Robin-Optimal-Insulation-Exact-Critical-Mass-All-Minimizers-FirstOrder-SymmetryBreaking-Jump-Review-20261226.md (17587 bytes, two independent internal mathematical PASS reported by director). Treat as same research program, no separate named-solve count. Primary source Della Pietra–Oliva 2025 DOI10.1007/s00526-025-03009-2 §4 Theorem4.1 strictly separates masses but leaves equality untreated; classical Bucur–Buttazzo–Nitsch arXiv1601.02146 Theorem3.1 likewise omits equality. New statements below are a quantitative free-layer gap, disappearance of its zero-measure region at criticality, and sharp classical critical optimizer selection. The earlier qualitative fact that symmetry breaking can leave uncovered surface is not new; see classical source §3 and Bartels–Buttazzo arXiv1708.03762 remarks. Fixed positive lower thickness variant explicitly treated in Bartels–Buttazzo–Keller arXiv2410.16050 Proposition4.1; this companion's finite-β uncovered region is only where the *free* layer vanishes, i.e. imposed minimum thickness is attained, not where total effective thickness vanishes.

## 1. Quantitative surface estimate for every finite-β subcritical optimal layer

Use notation from the audited parent: B=B_R⊂R^d, d≥2, S=surface area, μ first nonzero Neumann eigenvalue, β>β_*=Rμ/(d−1), m_c=S/β_*−S/β>0; 0<m<m_c. λ=λ(m,β)>μ. Every nonnegative normalized optimizer u has trace f≥0 in L²(∂B) and uniquely optimal free-layer h=(f/c−1)_+/β, c>0 solving ∫(f−c)_+=βmc. Let V>0 be the common boundary trace amplitude of any real normalized degree-one first Neumann eigenfunction v_e. Then

surface{h=0} ≥ (λ−μ)/[β V²(1+S/(βm))²] >0.  (A)

In particular every subcritical optimal free insulating layer, not just one rearranged choice, leaves positive surface measure at its minimum allowed thickness. In the actual convective model h is the material layer; in the equivalent imposed-minimum model the total thickness is β^-1+h, still positive there.

**Proof.** Choose a normalized real v in the d-dimensional first Neumann eigenspace perpendicular in L²(B) to u, possible since d≥2. Its trace w has boundary mean zero and sup norm V; also ∫∇u·∇v=μ∫uv=0. For a signed σ close to zero, put g=f+σ w on the boundary. The normalized interior competitor is (u+σv)/√(1+σ²); it is admissible even if it changes sign, since the original Rayleigh problem permits all real u and its reduced boundary cost depends on |g|.

The reduced boundary functional G(m,g) of the parent extends to signed traces by absolute values. Its dual representation is

G(m,g)=sup_{t≥0} β∫[g²−(|g|−t)_+²]−β²m t².

Write c'=c(m,|g|), δ=c'−c. From parent scalar monotonicity estimate |δ|≤|σ| S V/(βm). For sufficiently small |σ|, c'>c/2 and g≥−|σ|V>−c' everywhere outside an a.e. null set. On this range the exact identity
g²−(|g|−c')_+²=2c'g−(c')²+(c'−g)_+²
holds even if g is slightly negative. Also ∫g=∫f. Consequently let K=S+βm; we have

G(m,g)−G(m,f)
=β[2δ ∫f−2Kcδ−Kδ²+∫((c−f+δ−σw)_+²−(c−f)_+²)].

The pointwise function P(x)=x_+² is C¹ with P'(x)=2x_+, Lipschitz constant2 for its derivative. For any real x,y,
0≤P(x+y)−P(x)−2x_+y≤ y²·1_{x≥−|y|}.
Indeed Taylor remainder upper ≤y² globally; if x<−|y| then both values and the derivative vanish. In our expression x=c−f and y=δ−σw, |y|≤C|σ| with C=V(1+S/(βm)). The linear δ terms cancel because the threshold root (3) is equivalent to ∫f−Kc+∫(c−f)_+=0. Dropping the negative −βKδ² term gives

G(m,g)−G(m,f)
 ≤ −2βσ∫(c−f)_+ w + β C² σ² surface{f≤c+C|σ|}.

Choose sign of σ so that the displayed linear term is nonpositive, and let |σ|↓0 with that sign. Bulk energy difference exactly μσ² and normalization squared 1+σ². Optimality therefore entails

0 ≤ [μ−λ+β C² surface{f≤c+C|σ|}]σ²/(1+σ²).

As σ→0 the finite surface measure decreases to surface{f≤c}, equal to surface{h=0}. This proves (A) without differentiability of h or regularity of the contact set.

At the critical approach m_j↑m_c, the parent's sharp slope gives λ(m_j)−μ ∼ β_*²U²(m_c−m_j)/(1+q²). Consequently (A) supplies a strictly positive linear-in-distance-to-critical lower asymptotic for uncovered surface, namely liminf surface{h_j=0}/(m_c−m_j) ≥ β_*²U²/[(1+q²)β V²(1+S/(βm_c))²]. Despite this, the uncovered surface tends to zero: every sequence of optimal layers has a subsequence converging strongly in L²(∂B) to h_*=(m_c/S)(1+e·ω), which is positive a.e. For any t>0, surface{h_j=0}≤surface{h_*≤t}+t^-2||h_j−h_*||². Let j→∞ then t↓0. Compact selection shows the conclusion for the full sequence, irrespective of varying directions. We claim no exact uncovered-area rate beyond the linear lower bound and vanishing upper limit, nor contact-set shape away from criticality.

## 2. Classical zero imposed minimum: full equality family and slope discontinuity

The classical insulating layer without convective boundary resistance is the source Bucur–Buttazzo–Nitsch *Symmetry breaking for a problem in optimal insulation*, arXiv1601.02146, J. Math. Pures Appl. 107 (2017), 451–463, §3, with energy

Λ(m)=min_{||u||₂=1} [∫_B |∇u|² + (∫_∂B |u|)²/m], m>0.

The optimal h is m|u|/∫|u| when trace not identically zero, interpret u²/h as zero at u=h=0. A trace-zero normalized u has gradient energy≥λ_D>λ_R(S/m), so all minimizers have nonzero trace. The positive normalized radial Robin principal r at β_* and normalized angular Neumann v_e with traces U and V are the same as parent.

Bucur–Buttazzo–Nitsch Theorem3.1 identifies m_* by Λ(m_*)=μ and strict-side radiality. Huang–Li–Li [arXiv2011.00291 Theorem1.3 Eq1.9](https://arxiv.org/pdf/2011.00291), published J. Math. Pures Appl. 168 (2022),168–191 DOI10.1016/j.matpur.2022.11.003, explicitly computes m_*μ=(d−1)S/R, i.e. m_*=S/β_*. Credit both. The following equality characterization and one-sided selection are not the existing threshold statement.

For m=m_* the full nonnegative normalized optimizer family is

u=a r+b v_e, a>0, b≥0, a²+b²=1, b≤a q_∞, q_∞=U/V;
h(Rω)=m_*/S + [b V/(β_* a U)] e·ω.

Thus again h ranges exactly over the affine ball h=m_*/S+z·ω, |z|≤m_*/S. The sharp one-sided derivatives are

Λ'_−(m_*)=−β_*²U²/(1+q_∞²),    Λ'_+(m_*)=−β_*²U².

Every subcritical approaching sequence of nonnegative normalized minimizing u converges in H¹ distance to the orbit with b=q_∞/√(1+q_∞²), and h converges in L² distance to |z|=m_*/S. Supercritical approaching sequences converge to r and uniform h. Hence the same strictly nonzero anisotropy jump m_*/√(d S) holds in the exact classical model.

**Proof.** For nonnegative u the rank-one boundary energy is now exact everywhere, not merely a lower bound. Split by spherical average as in parent (2). At m=m_* both spectral bounds equal μ; the radial candidate achieves μ, so every optimizer must be combination a r+b v_e by equality in both components. Nonnegative trace iff bV≤aU. Conversely every such combination has nonnegative trace; the negative-part Dirichlet argument applies because −Δu=μu with μ<λ_D, yielding nonnegative u in B. The optimal h follows directly, since ∫u=S aU. All amplitudes attained exactly as stated. This is not achieved by taking β→∞ in a differentiability estimate, so the possible boundary zero creates no unjustified singular interchange.

For m in a compact subinterval of (0,∞), the direct classical energy depends continuously on m and the strong L² trace. The same minimizing sequence compactness argument as parent gives strong H¹ subsequential convergence to critical minimizers and strong L² convergence of h via ratio formula (trace integral bounded away from zero along subsequences). The fixed-u derivative with respect to m is exactly −(∫|u|)²/m², jointly continuous under compact trace convergence. Apply parent's elementary one-sided min/max derivative argument (testing critical and moving minimizers) to the explicit critical family: derivative at a r+b v_e equals −β_*²U² a². Thus minimum occurs a=1, maximum a=1/√(1+q_∞²). The selection, full distance convergence and anisotropy jump follow exactly. The same positive-a.e. affine limit argument in §1 proves uncovered boundary area tends to zero along subcritical approaches in this classical case too. The finite-β quantitative bound (A) is **not** asserted at β=∞, where the boundary energy's second derivative in trace is singular.

## 3. Scope and priority

Direct prior search: classical BBN source p6 explicitly notes nonradial positive solutions away from criticality must vanish somewhere on boundary and earlier papers discuss uncovered surface; no originality claimed for qualitative classical coverage gap. Bartels–Buttazzo–Keller arXiv2410.16050 p7 Proposition4.1 strict lower-bound symmetry breaking directly credited; their lower bound guarantees total coverage, unlike the distinction here between the minimum layer and extra mass. Search phrases optimal insulation Robin eigenvalue uncovered nonradial positive measure, critical mass derivative/kink/continuum Dirichlet returned these prior works and related numerical analyses, no exact bound (A) or classical all-critical optimizer slope/one-sided selection located. Main repo DOI queries previously zero, current publication priority provisional. Both companion results are sharp structural refinements of audited source program, not evidence of real physical prototype, finite-layer correction, or general-domain shape optimum. No extra external announcement or separate solved count.
