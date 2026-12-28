# Freedman–Headrick Conjecture A.3: smooth Riemannian maximum-flow sets can be discontinuous in L∞
Internally audited mathematical proof, 28 December 2026. Two independent mathematical/source audits and director reconstruction passed. External review and priority remain open. Complete counterexample to the literal set-valued assertion, not a refutation of existence of a continuous selection or of Riemannian max flow-min cut.

## Primary source and priority
Michael Freedman and Matthew Headrick, Bit threads and holographic entanglement, Communications in Mathematical Physics 352, 407–438 (2017), DOI10.1007/s00220-016-2796-3, arXiv:1604.00354v3 (19 Jan 2017), https://arxiv.org/abs/1604.00354 and https://arxiv.org/pdf/1604.00354, Appendix A.4 pp30–32, Conjecture A.3 on printed p31/PDF page32. The conjecture specifies a continuous family of metrics on a manifold with non-outward pointing boundary mean curvature, fixed relative homology class x∈H_(d−1)(M,C;Z)/torsion, C allowed empty, and asserts Lipschitz continuity of the convex set Kτ of maximum flows as subsets of the pointwise L∞ Banach space of vector fields. The preceding network Lemma A.2 explicitly uses Hausdorff distance and both inclusions. The conjecture is not merely a selection assertion. The source notes a difficulty controlling local augmenting flows and argues disjoint minimizing cuts are suggestive; our example has disjoint parallel minimal cuts and constant optimal value, yet the full maximum-flow sets are not even continuous.

Direct latest abstract v3 and full PDF accessed, no later version. Current live repository blakestone-x/math exact arXiv 1604.00354 code search zero. Ordinary searches exact Conjecture A.3, bit threads/max flows/L∞/Hausdorff counterexample, Freedman–Headrick continuity and calibration, and site-restricted WRS/Diderot/Left to Solve exact and title aliases found no matching counterexample; source and derivative reviews repeat conjecture, not proof. Direct live Diderot (326 preprints), Left to Solve (18,738 open problems), WRS archive (13,537 papers) reachable; checked indexed site searches, although WRS direct JSON and parameter search unavailable via web tool in this turn. Independent source and indexed specialty registry searches found no matching prior; live WRS and Diderot archive landing pages checked, WRS JSON inaccessible via ordinary search. This is not exhaustive historical priority. Backus arXiv2501.00974 Theorem 1.2 and §4.2 concerns topological max-flow min-cut and discretization, not this solution-set stability assertion. General calibration, divergence-free flux and Lp norm interpolation are classical and not claimed novel. No claim that the conjecture was never independently addressed.

## Theorem
For each d≥2 there are a compact connected oriented smooth d-manifold M with boundary, a fixed integral homology class and a C∞ one-parameter family of C∞ metrics gτ (even analytic in the parameter), with fixed totally geodesic boundary, such that:
(i) the maximum flux value is exactly 1 for every sufficiently small τ≥0, and K0 consists of one smooth vector field;
(ii) liminf_(τ↓0) d_H,L∞(Kτ,K0)>0, even restricting to smooth flows;
(iii) for every 1≤p<∞, d_H,Lp(Kτ,K0) is of exact order τ^min(1/2,1/p). All Lp spaces and Hausdorff comparisons use the fixed metric g0 and volume. These are equivalent to using gτ for comparisons with uniform constants, but fixing a Banach space makes the assertion unambiguous. Thus finite-p exponents quantify the instability; none is Lipschitz at τ=0.
(iv) there nevertheless exists a smooth continuous (indeed Lipschitz) selection of maximizers throughout τ≥0. No claim is made about arbitrary manifold selection.

## Proof, geometry and maximum flux
Take M=[0,1]×T^(d−1) with each circle R/Z, coordinates x,y=y1,y2,..., and metric
 gτ=dx²+bτ(x)²dy²+Σ_(j≥2)dy_j²,   bτ(x)=1+τ f(x).
Choose smooth f:[0,1]→[0,1] vanishing on collars of both endpoints and equal to 1 on a nonempty open interior interval I. Take τ near 0, positive or negative, so bτ positive. Since gτ agrees with g0 on the collars, the boundary mean curvature is zero. Let C=∅, A and B the two boundary tori, and class x_h=[{s}×T^(d−1)] with normal +∂x. Its flux for smooth divergence-free field V is
 Φ(V)=∫_(T^(d−1)) bτ(s)V^x(s,y) dy,
 independent of s by divergence theorem. For bounded weak divergence-free fields this identity holds a.e. s by distributional divergence tested against smooth functions of x; it defines the same conserved flux via normal weak trace. Only upper and lower on this cross-sectional flux are needed, also valid for source pointwise smooth class. For τ≥0, collars bτ=1 and |V|_gτ≤1 force Φ(V)≤1. The smooth field Wτ=bτ^(-1)∂x has |Wτ|≤1 and divergence=0 since bτ volume factor cancels, and flux 1. Consequently maximum value=1 and Wτ∈Kτ. This also directly demonstrates a calibrating flow and that every collar cross section is minimal in the class, independent of any topological max flow theorem. At τ=0 every cross section has b=1; any maximum V must satisfy ∫V^x=1 with V^x≤1, hence V^x=1 a.e. on each a.e. cross section. The norm bound forces every transverse component zero. K0={∂x}, for continuous fields pointwise or bounded fields modulo null sets.

## Smooth concentrated-defect construction
Fix a smooth cutoff a(x)∈[0,1] supported in I and equal to1 on a nonempty subinterval I0. Let χτ(y) be a smooth periodic bump with 0≤χτ≤1, support interval length ≤τ/4 and equal1 on subinterval length τ/8. Existence follows by scaling a fixed smooth compact bump in a fixed coordinate chart of the circle. Put mτ=∫χτ≤τ/4 and hτ=−(χτ−mτ)/2. Then hτ has mean zero, −1/2≤hτ≤τ/8, and equals −(1−mτ)/2 on the subinterval. Periodic primitive Hτ(y)=∫_0^y hτ(t)dt satisfies ||Hτ||∞≤∫|hτ|≤τ/4. Define smooth flux density
 F^x=1+a(x)hτ(y),  F^y=−a'(x)Hτ(y),  F^(others)=0,
 Vτ=F/bτ.
Then div_gτ Vτ=bτ^(-1)(∂x F^x+∂y F^y)=0. Integrating F^x over the unit torus gives exactly 1, so it has maximum flux if norm-feasible. Off supp(a) and derivative, Vτ=Wτ feasible. On I, bτ=1+τ. Its norm squared is
 |Vτ|_gτ²=(F^x/(1+τ))²+(F^y)²
 ≤((1+τ/8)/(1+τ))²+||a'||∞² τ²/16≤1
 for all sufficiently small τ>0, since the first term has negative linear derivative −7/4 at zero while second O(τ²). Here F^x≥1/2, allowing this bound without absolute sign concerns. On I0×{χτ=1}×T^(d−2), the field has axial component
 Vτ^x=(1−(1−mτ)/2)/(1+τ)≤(1/2+τ/8)/(1+τ)≤1/2
 and transverse component zero because a'=0. Thus pointwise |Vτ−∂x|_g0≥1/2 on a positive-measure region of volume |I0|τ/8. This proves d_H,L∞≥1/2 and d_H,Lp≥(1/2)(|I0|τ/8)^(1/p) for all finite p. No discontinuities or nonsmooth flows are used. Width of defect shrinks, amplitude does not.

## Exact finite-p phase
Since K0 singleton, Hausdorff distance equals sup_(V∈Kτ)||V−∂x||_p. For every V and τ≥0, gτ≥g0 implies |V|_g0≤1 and u=V^x≤1. The flux constraint gives ∫_T u=1/bτ(x) for a.e. x. Therefore
 ∫_M(1−u)dxdy=∫_0^1(1−1/bτ(x))dx≤τ,
 |V−∂x|_g0²=|V|_g0²+1−2u≤2(1−u).
Consequently ||V−∂x||_2≤√(2τ), uniformly. Unit volume yields same upper for p≤2. For p≥2, |V−∂x|≤2 gives ||V−∂x||_p^p≤2^(p−2)||V−∂x||_2²≤2^(p−1)τ. For p≥2 this matches concentrated-defect lower.

For 1≤p≤2 choose a second smooth maximizer
 Uτ=bτ^(-1)∂x+(√τ/2)a(x)∂y.
The added transverse field depends only on x, so divergence remains zero; flux=1. On supp a, b=1+τ, so norm squared ≤(1+τ)^(-2)+(1+τ)²τ/4≤1 for small τ, since derivative at zero −2+1/4<0. Off support it is Wτ. On I0 the g0 transverse component has amplitude √τ/2, independent of y. Thus ||Uτ−∂x||_p≥(|I0|)^(1/p)√τ/2, matching upper. The result includes p=2 and qualitative L∞ failure. Wτ itself satisfies ||Wτ−∂x||∞≤τ; its existence explicitly preserves continuous selection in this example. The contradiction is to full solution-set Lipschitz/continuity, not to min-cut value regularity or entropy identities.

## Remarks
The concentrated-defect mechanism spends the small extra axial cross-section capacity across a broad majority of channels (positive h of order τ) to permit a finite axial decrease on a thin strip (negative h of order one); a small transverse compensator ensures exact divergence. This reveals why the finite-dimensional network argument cannot control every continuum maximizer in pointwise norm even with constant max-flow value. The broad transverse perturbation instead shows square-root response, a separate effect of the curved Euclidean norm constraint. All metric and flow constructions are explicit elementary smooth functions, apply to all d≥2, and use no simulation or additional physical assumptions. A closed torus analog also works by taking x periodic and f zero on a nonempty interval, but the cylinder has exactly the boundary conventions of the source. No universal finite-p continuity upper bound for arbitrary manifold metrics asserted. No claim of lower semicontinuity failure, only full Hausdorff upper inclusion failure. Two independent mathematical/source audits and director reconstruction verified the exact smooth family, field norm bounds, flux and finite-p estimates. External scrutiny and priority remain open.

[Standalone three-page paper (PDF)](Maximum-Flow-Set-Counterexample.pdf) · [LaTeX source](Maximum-Flow-Set-Counterexample.tex).
