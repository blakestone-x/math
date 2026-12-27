# Hearing a Robin box without knowing its Robin coefficient or constant potential

AI-assisted proof manuscript, 27 December 2026. Independent mathematical and priority audits required. No publication or practical validation claim.

## 1. Problem, prior, theorem

Richard S. Laugesen, *The Robin Laplacian — spectral conjectures, rectangular theorems*, https://arxiv.org/pdf/1905.07658, Theorem 3.12 printed p15 (proof p42), establishes that a planar rectangle with **prescribed nonzero** constant Robin parameter is determined by its first two eigenvalues. It explicitly remarks that no prescribed finite number suffices for Neumann rectangles. The general inverse Robin drum question is mentioned there. The present theorem is an extension in a particular geometric class, not a solution to general Robin inverse spectral geometry, and not a claim that the source explicitly asks every extension proved here.

A related recent direct primary is *Hearing the Edges: Recovering a 3D Rectangular Box from Dirichlet Eigenvalues*, Axioms 15 (2026) 284, https://www.mdpi.com/2075-1680/15/4/284, recovering Dirichlet lengths from volume/surface/third Weyl term and analyzing finite-data numerical recovery. It notes extensions to Robin conditions require additional boundary-coefficient information. The new method below addresses the exact identifiability of an unknown common Robin coefficient from exact spectral heat invariants, not a stable noisy inversion. The standard half-space Robin heat kernel is prior, e.g. Nursultanov et al., *The heat kernel on curvilinear polygonal domains in surfaces*, https://doi.org/10.1007/s40316-024-00237-4, §4.1.2 Eq4.17–18; local heat coefficients, separation of variables, and heat traces are not new.

Current exact queries for Robin unknown boundary parameter rectangular box spectral determination, unknown Robin coefficient via heat invariants, direct source and adjacent current literature found the above, inverse coefficient problems with extra boundary data, and prior Dirichlet results, no exact unknown-common-parameter all-dimensions theorem. Current GitHub code search snapshot 1cde5a871619f672c1e829208b368135c9afea9d: exact 1905.07658 and Laugesen Robin rectangle find prior repo Conjectures C/D, thin cones; Robin inverse spectral box broad search found no corresponding exact work. Priority remains provisional; cannot guarantee absence of specialized prior.

**Theorem.** Let d≥1, rectangular box Ω=∏_{i=1}^d (0,l_i), all l_i>0, with operator A=−Δ+V for unknown constant V∈R and Robin condition outward ∂_n u+αu=0 for unknown common finite α∈R on every face. The spectrum with multiplicities determines d, the unordered side-length multiset, α and V uniquely. In fact all the short-time heat-trace coefficients alone determine them. A finite number of these coefficients depending only on d suffices, although this proof does not identify the optimal or explicit number. In particular no generic spectral ambiguity exists between geometry, uniform Robin transfer and uniform bulk shift in this exact model.

Conversely no fixed number M of lowest eigenvalues determines even the unknown V and side lengths in dimension d≥2: at fixed α and one long side, vary a sufficiently short side and choose V to offset its first eigenvalue; the first M frequencies are unchanged. Even with known V and fixed nonzero α, no universal M exists in d≥3. This complements the source planar known α theorem; it does not contradict it.

## 2. Interval heat germ for both signs of Robin parameter

Write G_t(z)=(4πt)^−1/2 exp(−z²/(4t)). On the halfline x≥0 with inward condition u'(0)=αu(0), the explicit kernel is

Hα(t;x,y)=G_t(x−y)+G_t(x+y)−2α ∫_0^∞ e^(−αu) G_t(x+y+u)du.

This formula also holds α<0: Gaussian dominates exponential, and it includes the boundary bound state automatically. Direct check: all terms solve heat equation, initial delta (away from boundary), and at x=0 ∂_x of the first two cancels. Integration by parts gives ∫ e^(−αu)G'_t(y+u)du=−G_t(y)+α∫ e^(−αu)G_t(y+u)du; hence derivative equals αHα. Uniqueness of the bounded-below selfadjoint heat semigroup gives the formula. One may also verify the construction on L²: the integral correction is locally Gaussian bounded for fixed t (complete square), initial correction tends strongly to zero by boundary localization and uniform Schur bound. This avoids a positivity assumption on α.

The integral of the diagonal boundary correction on the halfline is

∫_0∞ [Hα(t;x,x)−G_t(0)]dx
= 1/4 − α∫_0∞ e^(−αu)∫_u∞ G_t(v)dv du
= −1/4 + ∫_0∞ e^(−αv) G_t(v)dv
= −1/4 + (1/2)e^(α²t) erfc(α√t).

The middle equality follows from integrating αe^(−αu) on [0,v]; valid α=0 by continuity and real signs by Gaussian domination. Thus the interval heat trace with common α at both ends has

Z_l,α(t)=l/(2√π√t)+bα(√t)+O(e^(−c/t)),    bα(s)=e^(α²s²)erfc(αs)−1/2,       (1)

for fixed l>0 and α, some c>0 as t↓0.

For completeness, rigorous flat remainder: choose smooth partition χ_L,χ_I,χ_R of unity on [0,l], with χ_L supported near left endpoint and equal 1 on a smaller endpoint neighborhood, χ_R reflected, χ_I supported in interior. Choose auxiliary smooth cutoffs ψ_j equal1 on a fixed neighborhood of supp χ_j, supported away from all boundaries except the relevant endpoint (ψ_L constant 1 near left, ψ_R similarly). Set approximate kernel K_app(t;x,y)=Σ ψ_j(x) K_j(t;x,y) χ_j(y), where K_L/K_R are respective halfline model kernels and K_I free line. This satisfies exact Robin in x, initial identity strongly on L², with residual R=(∂t+A_x)K_app for the interval V=0 consisting only of x-cutoff commutators. Derivatives of ψ_j are a positive distance from supp χ_j; thus |x−y|≥δ>0 wherever residual is nonzero. Free/halfline kernel and its x derivatives there bounded by C t^−M exp(−c/t), even α<0: reflected x+y≥|x−y|, integral with e^(|α|u) controlled by Gaussian completing square for 0<t≤1. Therefore ||R(t)||HS≤C exp(−c'/t). By Duhamel exact heat operator difference = −∫_0^t e^{−(t−u)A}R(u)du. The interval Robin form is bounded below and eigenvalues grow ≥c n²−C (compare to Neumann via endpoint trace inequality |u(0)|²+|u(l)|²≤ε||u'||²+Cε||u||² and min-max). Hence ||e^−vA||HS≤C v^−1/4 for v∈(0,1]; products of HS are trace class. Integrating gives trace norm O(e^{−c''/t}). Approximate kernel has smooth diagonal and trace equal its diagonal integral (smooth compact interval kernels trace class, or expansion in an auxiliary cosine basis by standard smoothing; the Duhamel identity also establishes trace class). On the diagonal ψ_j=1 where χ_j nonzero, so free contribution is exactly lG_t(0). Remaining left/right weighted corrections equal full halfline integral up to exp-small errors since χ_L=1 near 0 and omitted x≥δ has Gaussian decay; likewise right. This proves (1) without requiring a full interval heat kernel image series. The boundary sign in (1) is fixed by Neumann α=0 giving +1/2; α>0 expansion gives −2αs/√π as next contribution.

## 3. Heat trace germ and analytic identification

Complete orthonormal Robin interval eigenbases tensored produce eigenbasis of box, since form separates across faces; constant V shifts every sum. Consequently Z_Ω,α,V(t)=e^(−Vt)∏ Z_li,α(t). Weyl leading term (also immediate from (1)) recovers d from power t^−d/2. Normalize s=√t, define wα(s)=s bα(s), a_i=l_i/(2√π)>0, P(w)=∏(a_i+w) monic degree d. Equation (1) gives

s^d Z(s²)=F(s)+O(e^(−c/s²)),        F(s)=e^(−Vs²) P(wα(s)).      (2)

Here F is entire as function of complex s, since erfc is entire and exponentials/polynomials entire. Multiplication of interval remainders by finite powers of s or s^-1 preserves flatness. Thus all heat coefficients are precisely Taylor coefficients of F at zero. If two boxes share all short-time coefficients, their analytic germs, hence entire functions F, are identical. In particular isospectral boxes have equal F; no assumptions about exponentially small spectral contributions needed.

Evaluate F on both real half-axes. If α≠0 and αs→+∞, standard elementary erfc asymptotic e^(z²) erfc(z)~1/(√π z) as z→+∞ (by integration by parts or l'Hôpital). Hence wα(s)=−s/2+O(1), polynomial P(wα(s)) has magnitude asymptotic |s/2|^d; in particular eventually nonzero. Thus

lim_{s→sign(α)∞} log|F(s)|/s²=−V.

On opposite half-axis αs→−∞, erfc(αs)→2, hence wα(s)~2s e^(α²s²), and monic P yields

lim_{s→−sign(α)∞} log|F(s)|/s²=dα²−V.

At α=0, w0(s)=s/2 and both limits equal −V. Write L_+,L_- for positive and negative real limits. It follows exactly that

V=−min(L_+,L_-), |α|=sqrt(|L_+−L_-|/d),
α>0 iff L_->L_+, α<0 iff L_+>L_-, α=0 iff equal.

Thus unknown common Robin coefficient and uniform potential are determined by the analytic heat germ. This does not take t negative in the actual semigroup: only the uniquely defined entire continuation F recovered from coefficients is evaluated.

After identifying α,V, remove e^(−Vs²). The map wα(s) analytic nonconstant with wα'(0)=1/2, so its values near s=0 include an interval. The polynomial P is determined uniquely by F(s)e^(Vs²)=P(wα(s)); negative roots −a_i, counted with multiplicity, recover sides. Equivalently compose with local inverse of w. All sign regimes including α=0 and repeated sides are covered.

## 4. Finite heat coefficients suffice nonconstructively

For each fixed d write unknown polynomial P(w)=w^d+c_{d−1}w^{d−1}+...+c_0. Every Taylor coefficient of F(s)=e^(−Vs²)P(s[e^(α²s²)erfc(αs)−1/2]) is a polynomial in α,V,c_0,...,c_{d−1} with fixed real numerical coefficients. Consider two sets of these parameters, and polynomial differences of each Taylor coefficient, in a real polynomial ring on 2(d+2) variables. By the Hilbert basis theorem the increasing ideals generated by the first K coefficient differences stabilize at some finite K(d), since polynomial rings over fields are Noetherian. Thus equality of coefficients through that fixed index entails equality of every coefficient (evaluate ideal relations), hence equality of F and parameters by Section3 in the physical class. This is an existence statement for finite heat invariants; it supplies neither explicit optimal K(d) nor a robust analytic continuation algorithm. It is independent of parameter compactness. Heat invariants themselves generally require infinitely many spectral values for exact computation, so no contradiction with the next section.

## 5. Exact obstruction to uniform finite spectral prefix

For fixed α, denote interval eigenvalues μ_0(l)<μ_1(l)<... (simple). For l↓0, gap μ_1−μ_0→∞. Indeed scale to unit interval: μ_j(l)=l^-2 μ_j^unit(αl), form/trace continuity in αl at0; unit Neumann first gap π², giving l² gap→π². Fix long interval length L and arbitrary target prefix M. Choose all other lengths small with their first gap >μ_{M−1}(L)−μ_0(L), strict. Then first M box eigenvalues consist exactly of long-side modes j=0,..,M−1 and all other factors ground modes, plus V. This persists in an open neighborhood of the shorter lengths. If V unknown, vary any one short length continuously and offset ground energy change by V; all first M values exactly equal. Geometry changes, even if V happened to stay constant. This works in d≥2, at fixed common α including0.

If V known and α≠0 and d≥3, choose two small sides, initially distinct, and vary one while adjusting the other so their ground eigenvalue sum constant. The interval first eigenvalue is strictly monotone in l for fixed nonzero α (Laugesen source Propositions 5.1/5.4 or direct formulas below). It is continuous and has open local image. Therefore choose compensating length near original via inverse, keeping all strict gap conditions and avoiding permutation. For completeness positive α ground even cosine satisfies k tan(kl/2)=α with k∈(0,π/l); for fixed k the left increases with l, and increases with k within principal branch, so k decreases with l (or solve l=2 arctan(α/k)/k strictly decreasing k). Negative α ground cosh satisfies κ tanh(κl/2)=|α|, κ decreases with l, μ_0=−κ² increases. Thus both strict. At α=0 every ground value0 and vary smaller sides freely. This proves finite-prefix impossibility for known common α in d≥3, consistent with the source known α planar exception.

The model is exact Laplacian with constant scalar potential and one common face coefficient, not direction-dependent or spatially varying coefficients. No numerical stability, hardware data, arbitrary shapes, or general Robin isospectrality conclusion. Novelty remains pending independent prior and proof audits.
