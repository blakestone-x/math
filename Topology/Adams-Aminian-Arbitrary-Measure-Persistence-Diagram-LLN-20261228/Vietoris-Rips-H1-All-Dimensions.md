# Vietoris–Rips degree-one total persistence for every compact sampling law in every ambient dimension

Internally audited proof, 28 December 2026. Two independent mathematical/source audits passed; external priority and peer review remain open. Extends same-program all-measure vague persistence theorem to full weighted H1 convergence in the Rips filtration in all d≥2. This is a positive degree-one Rips case of Adams et al. Conj4.3, contrasting the ambient Čech negative result in d≥6. Do not claim all Rips homological degrees.

## 1. Theorem

Let d≥2, μ any compactly supported Borel probability on R^d, with Lebesgue decomposition μ=f dx+μ_s. Let X_1,X_2,… i.i.d. μ (duplicates regarded as one site), VR(A;t) the clique complex of the Euclidean distance-threshold graph with edges length ≤t (diameter parameter, as Adams Def3.5), homology over any fixed field F. Write D(A) for finite positive-length H1 barcode pairs. For every 0<p<d,

    n^(p/d−1) Σ_{(b,e)∈D({X_1,…,X_n})} (e−b)^p
         → c_(d,p,F) ∫ f(x)^(1−p/d) dx

almost surely and in every finite absolute moment, where c_(d,p,F)∈(0,∞) equals ∫(e−b)^p dν for the Hiraoka–Shirai–Trinh intensity-one limiting Rips H1 diagram ν per unit spatial volume. This includes all purely singular laws (limit0), mixed singular and AC, and arbitrary unbounded / vanishing AC density. In particular p=1 proves Adams et al. Conj4.3 in its degree-one Rips reading, all d≥2. For d=2 this completes all degrees i<d requested by Conjecture 4.3 (H0 already classical and H1 here); higher Rips q≥2 can be nonzero and are not claimed. For all d, H0 analogous statement is prior MST.

Primary geometric ingredient independent of probability: for any δ-separated finite A contained in a box of side L in R^d, the sum of Euclidean lengths of all strict-lune relative-neighborhood graph edges is ≤C_d (L+δ)^d / δ^(d−1). In particular for R≥δ the number with length≥R is ≤C_d (L+δ)^d/(R δ^(d−1)). This holds even for distance ties; it is not a lightness bound relative to MST or generic degree bound. We use it for long-birth control away from diagonal.

## 2. Prior and exact distinction

Adams et al. arXiv1808.01079v4 https://arxiv.org/pdf/1808.01079v4 §4 Conj4.3 and Def4.1, primary source already discussed in all-measure companion. Divol–Polonik arXiv1807.03678v5 https://arxiv.org/pdf/1807.03678v5 Thm4.3 and Remark4.5(a) establish vague/mixture law under all finite L^j density assumptions, Thm4.4 weighted convergence under Eq4.1 density bounded above/below on cube (convex extension discussed); all receive prior credit. Hiraoka–Shirai–Trinh arXiv1612.08371 Thm1.5,1.11 homogeneous limits prior. Penrose–Yukich arXiv:math/0107149 generic geometric-score weak LLN and Steele MST results are prior. Our dependency is the earlier same-program arbitrary μ vague extension (22416B original, mandatory prior editorial handled by director).

Goff, "Extremal Betti numbers of Rips complexes", arXiv0910.0040 https://arxiv.org/pdf/0910.0040 Theorem3.2 physical p3, proves linear H1 rank at EACH scale (not total number of bars). Koyama–Mémoli–Robins–Turner arXiv2307.16333v3 (18 June 2026), https://arxiv.org/html/2307.16333v3, current titled "Computation of degree-1 persistent homology on larger point-clouds using the Reduced Vietoris-Rips filtration", Theorem2.38 + Lemma5.10 gives exact positive H1 birth correspondence RNG minus MST in distinct-distance case; v1 Lemma3.2 already states it. We use only birth containment and reproduce simple any-field argument explicitly. Smith–Kurlin (2024), DOI 10.1007/s41468-024-00177-6, https://arxiv.org/abs/2202.00577, Proposition 3.1, already gives the medium-edge birth/triangle-replacement containment, cited by Koyama's Lemma 5.10 reference 34. These results and the classical generic RNG angle degree bound (Toussaint, Jaromczyk–Toussaint proximity survey) are prior, not claimed new. Distance ties can yield nonconstant degree of strict-lune RNG, so perturbation essential for barcode count. Earlier research on relative-neighborhood graph lightness often modifies RNG (localized RNG etc.) because original graph does not have uniformly bounded weight relative to MST. The distinct geometry here is absolute central-tube separation for separated sets and its use controlling high endpoints in Rips H1 vague limits.

Current targeted search "relative neighborhood graph" edge tubes/weight packing, persistent lifetime LLN arbitrary density, exact Adams source showed above and related algorithms, no direct identical tube or all-μ weighted LLN. Exact live repo source ID checked in parent: Dec24 H0 fractal phase, Dec25 ambient R4 count-only refutation; no claim VR; further current registry screen required. No first claim of prior fixed-density total theorem.

## 3. Elementary H1 birth bound (prior containment, tie care)

Define strict-lune RNG edges ab by absence of any third site c with both |c−a|<|a−b| and |c−b|<|a−b|. First assume all pairwise distances distinct. At parameter t=|a−b| exactly one new edge appears; all new higher simplices contain that edge. Therefore at most one H1 birth at this scale (one new 1-chain direction). If edge not in RNG, there is a triangle abc at exactly t whose other two edges were already present. Modulo its triangle boundary, any 1-cycle using ab is homologous to a cycle entirely consisting of previously available edges (replace ab by a→c→b with appropriate orientation). Hence map from old H1 onto new H1 surjective and no genuine positive birth. This uses actual parameter inclusion, not artificial simplexwise tie order. Thus each positive H1 birth injectively corresponds to a generic RNG edge, length equals birth.

For two incident RNG edges ax,ay with lengths ℓ_x>ℓ_y and with angle<π/3 between x−a and y−a, one has
 |x−y|²=ℓ_x²+ℓ_y²−2ℓ_xℓ_y cosθ <ℓ_x²
and ℓ_y<ℓ_x, contradiction to lune of ax. Therefore incident directions have angle≥π/3, and sphere packing bounds degree by C_d. This conclusion uses distinct incident lengths (fails for weak ties where all ℓ equal). Hence generic #positive H1 bars≤C_d |A|. For arbitrary finite A, perturb its sites arbitrarily little to obtain distinct pairwise distances (avoid finitely many nonzero polynomial equal-distance loci). Standard VR bottleneck distance ≤2 Hausdorff displacement. Every original positive-length bar survives matched to distinct positive bars under sufficiently small perturbation (there are finitely many such bars); hence same bound for arbitrary A. We apply additional generic perturbations later with quantitative displacement to preserve separation and birth/life thresholds. No degree bound asserted for degenerate RNG.

## 4. Central-tube packing for strict-lune edges (dimension-free local geometry)

Let A be δ-separated. For each RNG edge e choose central third T_e (closed segment between one-third and two-thirds points). We prove for any two DISTINCT RNG edges of length≥δ,
        dist(T_e,T_f) ≥ δ/100.                              (1)
Consequently cylindrical tubes of radius δ/250 about all central thirds (perpendicular disks times central interval) have disjoint interiors and volume (|e|/3) κ_(d−1)(δ/250)^(d−1), contained in expanded bounding box. Summing yields primary geometric length estimate. d=1 trivial consecutive edges, not needed.

**Proof of (1).** Suppose two central thirds contain p,q within distance δ/100. Without loss e=ab is longer, length l≥δ. Translate/rotate/dilate by l^-1 so a=0,b=e_1 length1; other edge f has length M≤1, and the scaled distance is ≤δ/(100l)≤.01. Project q onto axis of e and write q=t e_1+h with h⊥e_1, H=|h|≤δ/(100l)≤.01 and t∈[1/4,3/4] because p belongs central third. Thus |q|,|q−e_1|≤sqrt(.75²+.01²)<.76. Endpoints c,d of f belong to A, so each is outside at least one OPEN unit ball centered 0,e_1 (because longer edge is strict-lune RNG; shared endpoints also outside at least one on its boundary). They cannot both be outside or on boundary of the SAME ball: a segment through q inside that ball with both endpoints exterior has length at least 2sqrt(1−|q−center|²)>2sqrt(1−.76²)>1, contradictory M≤1. This chord inequality follows from orthogonal projection of center to segment line (distance to line≤distance to q) and the fact both endpoints lie beyond the two crossing points. In particular neither endpoint can be outside both balls, and after reversing f if needed c is outside ball centered e_1, d outside ball centered 0.

Write f endpoints c=q−A_0 v, d=q+B_0 v with unit direction v and A_0,B_0≥0, A_0+B_0=M≤1. As q interior both balls, distances along line to exit the two balls toward c and d are respectively

 A_min=(q−e_1)·v + sqrt(1−dist(q−e_1,span(v))²),
 B_min=−q·v + sqrt(1−dist(q,span(v))²),

from quadratic equation for |q−center±av|=1. Hence A_0≥A_min>0, B_0≥B_min>0 and
 M≥A_min+B_min=−v_1 + sqrt(1−D_1²)+sqrt(1−D_0²),           (2)
 D_1=dist(q−e_1,span(v)), D_0=dist(q,span(v)).
If v_1≤0, RHS≥2sqrt(1−.76²)>1, impossible. Thus let S=1−v_1²∈[0,1], v_1=√(1−S)>0.

First h=0 in expression (2) (t fixed and same v): D_1²=(1−t)²S, D_0²=t²S. The concavity chord inequality sqrt(1−c S)≥1−(1−sqrt(1−c))S for c∈[0,1], and sqrt(1−S)≤1−S/2, give
  −v_1+sqrt(1−(1−t)²S)+sqrt(1−t²S)
  ≥1+[sqrt(1−(1−t)²)+sqrt(1−t²)−3/2] S
  ≥1+.12 S.
The bracket is ≥(√7+√15)/4−3/2>.12 because the sum is concave in t, minimum at 1/4 or 3/4. These exact constants follow by squaring positive radicals (or √7>2.64 and √15>3.87 gives bracket>.1275).

For nonzero h, projection of e_1 perpendicular to v has length √S. Therefore D_0² differs from t²S by at most 2t H√S+H², and D_1² differs from (1−t)²S by at most 2(1−t)H√S+H². Both old and new squared distances lie in [0,.76²], on which absolute derivative of x↦√(1−x) ≤1. Thus (2), M≤1 imply
       .12 S≤2H√S+2H².
Put y=√S. If H=0 this forces y=0; otherwise y<20H because .12*20²>2*20+2 and the quadratic difference increases for y≥20H. Hence |v−e_1|≤√2 y≤29H (including H=0), 1−v_1≤y²≤400H², |h·v|≤Hy≤20H².

Estimate A_min−t: the linear part (q−e_1)·v differs from −(1−t) by ≤(1−t)(1−v_1)+|h·v|≤320H². Also D_1≤(1−t)y+H≤16H, and |sqrt(1−D_1²)−1|≤D_1²≤256H². Thus |A_min−t|≤576H². Identically |B_min−(1−t)|≤576H². Since A_0+B_0≤1 and each at least respective minimum, |A_0−t|≤576H², |B_0−(1−t)|≤576H². In turn
  |c−0|≤H+|A_0−t|+A_0|v−e_1|≤H+576H²+29H<36H
for H>0 (A_0≤1, H≤.01), and equals0 if H=0. Same bound |d−e_1|<36H. Undo scaling: both paired endpoints are within 36lH≤.36δ of original endpoints, so by δ separation they must be identical. This contradicts distinct edges. This proves (1), including shared endpoint case and H=0. No generic-position assumption in local geometry, only longer edge empty open lune; direction calculations take place in span of axis/h/v so uniform all d.

Tube summation: each edge central third length l/3; the product with perpendicular open radius δ/250 disk lies within δ/250 of that segment, hence any two such tubes disjoint by (1). All contained in box inflated by δ on each side because original line segments inside convex box. Thus
  c_d δ^(d−1) Σ_e |e| ≤(L+2δ)^d,
proving the geometric theorem. Count of edges with length≥R follows by summing at least R each.

## 5. Uniform lifetime and high-birth tails

Let A=P_n={n^(1/d) X_i}, contained in box side L_n=C n^(1/d). All positive bars have death≤diam A≤C' n^(1/d) because clique eventually full. By §3 #positive bars≤C_d n. For t>0 take maximal (t/8)-separated net of A. VR bottleneck ≤2(t/8)=t/4. Every bar of life>t matches a distinct positive bar of net, which has at most C_d(1+n/t^d) sites by box packing. Applying §3 even if net degenerate yields
       N_n(t)=#bars life>t ≤ C min(n,1+n/t^d).                 (3)

Thus for 0<p<d, normalized small-lifetime contribution ≤C ε^p for lifespan≤ε. Large-lifetime contribution from >T bounded by n^-1[T^p N_n(T)+∫_T^(C'n^(1/d)) p t^(p−1)N_n(t)dt], at most C_p[T^(p−d)+n^(p/d−1)] when T below diameter (zero otherwise). This tends uniformly small as T→∞ after limsup n. It also gives deterministic uniform bound on entire normalized p-moment by splitting t at1. Purely diagonal escape handled.

Now fix ε>0 and consider bars with lifespan≥ε and birth≥R (R≥ε). Take maximal (ε/16)-separated net B⊆A, with VR bottleneck ≤ε/8. Generically perturb B to B' with each displacement ≤ε/64, retaining pairwise separation≥ε/32 and distinct distances. VR bottleneck between A and B'≤2(ε/16+ε/64)=5ε/32<ε/4. Hence every counted bar of A matches a DISTINCT positive-length bar of B' with birth≥R−ε/4≥R/2. (Use strict smaller matching error, so no endpoint ambiguity.) All these births correspond to distinct RNG edges in B' by §3. Apply tube count in slightly enlarged box and separation δ=ε/32, threshold R/2≥δ:

  # {bars of A with life≥ε, birth≥R}
      ≤ C_d (L_n+ε)^d /[R ε^(d−1)].

For fixed ε,R and n→∞ divide by n to get limsup ≤C/(R ε^(d−1)). Thus moderate lifespans ε≤life≤T with death≥R+T necessarily have birth≥R, their normalized p-weight ≤ C T^p/(R ε^(d−1)) in limsup. Sending R→∞ then ε↓0,T↑∞ proves deterministic asymptotic uniform integrability of (e−b)^p outside compact subsets of the open persistence triangle Δ. This endpoint control does NOT follow merely from linear barcode count and a bound on the distribution of lengths; tube lemma is what excludes escape to arbitrarily high birth with bounded positive life.

## 6. Limit law

Use earlier same-program arbitrary-μ vague theorem for VR over any F: n^-1 D(P_n)→Ξ=∫ν_(f(x)) dx almost surely, ν_λ=λ (endpoint scaling by λ^-1/d)_*ν. This dependence is explicit; prior HST and Divol–Polonik credit as in §2. Uniform tail estimates above yield convergence for p-weight by continuous cutoff exhaustion of Δ. Constant c_(d,p,F) positive by HST positive-support theorem for realizable VR1 interval (any thickened isolated square in R² embedded R^d; choose small neighborhoods so cycle persists across a fixed strict radius gap, and a surrounding empty guard ball). It is finite by applying our deterministic bounds to uniform law on unit cube and monotone cutoff; no moment assertion beyond p<d. Hence

 ∫(e−b)^p dΞ
     = c_(d,p,F) ∫_{f>0} f(x)·f(x)^(-p/d) dx
     = c_(d,p,F) ∫ f^(1−p/d).

Finite by compact support and p<d. As scaled lifetimes multiplied by n^(1/d), this is the displayed original-sample normalization. Deterministic uniform bound of §5 yields convergence in all finite absolute moments by dominated convergence. On a common probability-one vague convergence event the tail estimates are deterministic for every fixed p<d, so the same event works for the whole power range as well. No empirical unweighted barcode count law for singular μ is claimed in this note, nor critical p=d.

## Conclusion

Full degree-one Rips case of source's total-persistence scaling, arbitrary compact measure and all subcritical powers. Explicit geometry of disjoint central RNG tubes supplies missing high-birth control and is also independent proximity-graph length estimate. Prior generic RNG size/birth correspondence and homogeneous/regular-density limit laws fully credited. Distinct from ambient Čech case; no higher Rips q, no first claim of Goff's fixed-scale result, no external acceptance or publication. Independent audits required.


[Full empirical lifetime CDF for arbitrary compact AC laws](Vietoris-Rips-H1-Empirical-Lifetime-CDF.md): weak finite-measure limit, universal bar count and continuous lifetime marginal, completing the degree-one Rips versions of Conjectures 6.1–6.2. Classical RNG and prior vague law credited. No claim for singular unweighted laws or higher Rips degrees.


[High-degree Vietoris–Rips counterexamples](Vietoris-Rips-High-Degree-Counterexamples.md): robust long-lived matching joins and induced-matchings give one compact AC law with divergent normalized total persistence in every h≥3, h<d, in d≥4, and additionally H2 for d≥9. This refutes the literal universal scaling conjecture for Rips itself, consistent with the positive H1 theorem. Goff's static Betti constructions fully credited; no bounded-density or remaining low-dimensional H2 claim.
