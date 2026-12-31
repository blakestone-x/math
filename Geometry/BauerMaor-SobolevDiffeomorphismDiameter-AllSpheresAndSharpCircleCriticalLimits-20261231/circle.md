# Both critical continuity limits for Sobolev diameters of the circle, and sharp growth at the upper endpoint

Blake Stone — 31 December 2026

## 1. Source and main theorem

Martin Bauer and Cy Maor, *Can we run to infinity? The diameter of the diffeomorphism group with respect to right-invariant Sobolev metrics*, Calculus of Variations and Partial Differential Equations 60 (2021), 54, DOI 10.1007/s00526-021-01918-6, arXiv:1910.04834v3, https://arxiv.org/pdf/1910.04834v3, establish in Theorem 3.1 that for 1<p<∞ the diameter of the identity component of Diff(S¹) is zero for s≤1/p, positive finite for 1/p<s<1+1/p, and infinite for s≥1+1/p. Their Question 3.2 (printed p.10) asks whether the diameter tends to zero and infinity from the intermediate range at its respective endpoints. Their Remark 3.7 suggests controlling subcritical Sobolev embedding constants to prove the upper limit; Remark 3.11 (printed p.15) asks whether displacement energies of intervals are uniformly bounded at the upper critical exponent. We resolve both limits and the latter question, with sharp orders at the upper endpoint.

Identify S¹ with R/Z and write D_{s,p} for the diameter in their right-invariant length metric. For fixed 1<p<∞,
  lim_{s↓1/p} D_{s,p}=0,
  c_p ε^{-1/p} ≤ D_{1+1/p−ε,p} ≤ C_p ε^{-1/p}       (0<ε≤ε_p),     (1)
with positive constants that can also depend on the fixed chart norm convention. At the critical upper exponent s_c=1+1/p, for sufficiently small δ>0 the displacement energy defined in source Definition 2.4 and considered for I_δ=(0,1−δ) in Proposition 3.10 obeys
  c_p (log(1/δ))^{1/p} ≤ E_{s_c,p}(I_δ) ≤ C_p (log(1/δ))^{1/p}.     (2)
The first assertion is qualitative; no lower-end rate is claimed. We work with their unnormalized Gagliardo (Slobodeckij) norms Eqs. (2.1)–(2.3), using a fixed chart family and partition of unity throughout variation of s. No claim is made for rescalings of the norm by constants depending on s or for p=1.

## 2. Uniform norm comparisons and right-invariant length

The length of a smooth path φ_t of orientation-preserving diffeomorphisms is ∫||u_t||_{s,p} dt, where u_t=∂_tφ_t∘φ_t^{-1}. Piecewise smooth paths give the same infimum by reparametrization with smooth endpoints. Write |g|_s=d_s(Id,g). Right invariance and symmetry imply |g^{-1}|_s=|g|_s and |g h|_s≤|g|_s+|h|_s. In particular
  |f|_s ≤ 2|C|_s+|C f C^{-1}|_s.                         (3)
This uses no left-invariance or conjugation-invariance.

For noninteger s=k+σ with 0<σ<1 the Euclidean source norm is ||u||_{W^{k,p}}+[D^k u]_{σ,p}, with
  [v]_{σ,p}^p=∫∫ |v(x)−v(y)|^p/|x−y|^{1+σp} dx dy.
For integer s it is the ordinary W^{s,p} norm. Under scaling u_r(x)=r u(x/r), 0<r≤1,
  ||u_r||_{W^{s,p}(R)} ≤ r^{1+1/p−s}||u||_{W^{s,p}(R)}.       (4)
Indeed the homogeneous top derivative or difference term scales exactly as displayed, while lower derivative terms scale by powers at least as large. This is the source Lemma 2.3. Translations preserve Euclidean norms.

We need circle-to-local-chart constants uniform as s varies in a compact subinterval of either (0,1) or (1,2). In arclength coordinates, chart transitions are translations/reflections, so this can be verified directly. For a fixed chart with compact support margin and a vector field represented there by a compactly supported function w extended by zero to R, its global circle norm satisfies
  ||w||_{s,p;S¹} ≤ C ||w||_{W^{s,p}(R)}.                       (5)
The constant is uniform on such compact s intervals. Indeed the finitely many chart terms are translations/reflections of smooth fixed cutoffs multiplying w. For σ in a compact subinterval of (0,1), the product inequality follows from
 |(χ v)(x)−(χ v)(y)|≤||χ||∞ |v(x)−v(y)|+|v(y)| min(2||χ||∞,||χ'||∞|x−y|),
and integration of h^{-1−σp} min(1,h)^p, uniformly finite on that interval. For s∈(1,2), apply this also to χ v' and χ'v using the product derivative rule. The lower fractional norm [v]_{σ,p} is uniformly bounded by C||v||_{W^{1,p}} from the same difference estimate with translations: ||Δ_h v||_p≤min(2||v||_p, |h| ||v'||_p). These observations handle cutoffs arising at chart overlaps, with finitely many lifts and fixed support margins. They prove (5) for the exact fixed source norm, not just an s-dependent unspecified equivalence.

Conversely for s=1+σ in the same compact range, denoting the periodic Gagliardo seminorm (with circle distance in its denominator) by [·]_{σ,p;S¹}, we have
  ||u'||_{L^p(S¹)}+[u']_{σ,p;S¹} ≤ C ||u||_{s,p;S¹}.          (6)
To see this, express u'=Σ(ρ_j u)' in flat arclength coordinates for the source fixed partition of unity. Each summand is supported compactly within a chart and extends by zero. Choose a fixed distance h_0>0 smaller than its support margin and chart radius. For any ordered pair of points at circle distance<h_0 at which at least one summand is nonzero, both have lifts in that same chart, with Euclidean difference equal to circle distance (choose h_0 also <1/2). The corresponding integral is bounded by a fixed multiple of its Euclidean full seminorm. Pairs at greater distance are bounded directly by a fixed constant times its Lp norm to the pth power. Summing by the seminorm triangle inequality proves (6) with uniform constants. For a fixed smooth compactly supported path, the Euclidean path length and circle path length are continuous in s inside either interval: pointwise Gagliardo integrands are continuous in s and bounded by integrable difference bounds using the uniform C^1 norms of the relevant derivatives, the fixed compact supports, and σ confined away from 0 and 1. Dominated convergence in time then gives length continuity.

The source Definition 4.4 and Proposition 4.6 establish uniform fragmentation on S¹: for two fixed proper open geodesic arcs covering S¹, every element of its identity component is a product of at most a fixed K of diffeomorphisms respectively supported within one of those arcs. Choose arcs with closures contained in larger arclength charts (e.g. antipodal centers and common radius between 1/4 and 1/2). Any orientation-preserving map supported in one such arc extends by the identity in a real coordinate to a compactly supported increasing diffeomorphism of R; it has a smooth compactly supported isotopy via linear interpolation of its lift and the identity, since derivatives remain positive. Thus no local-isotopy qualification is needed in dimension one. It suffices throughout to bound |f|_s uniformly over f supported within each one of these fixed arcs.

## 3. The lower critical limit: uniform cheap compression from critical vanishing

Put s_0=1/p. We use the classical vanishing theorem of Jerrard–Maor (*Geodesic distance for right-invariant metrics on diffeomorphism groups: critical Sobolev exponents*, Ann. Global Anal. Geom. 56 (2019), 351–360, arXiv:1901.04121v2, DOI 10.1007/s10455-019-09670-z) for W^{s_0,p} on Diff_c(R) and on Diff_+(S¹), or equivalently the one-dimensional predecessor Bauer–Harms–Preston, ARMA235 (2020)1445–1466, arXiv:1805.04401. Bauer–Maor cite these results in Theorem 3.1. The critical vanishing is pointwise in endpoints; turning it into a uniform diameter assertion requires the following construction.

Fix a fragment-support arc A. In a larger arclength chart with center coordinate x=0, fix a small interval B=[−r,r]. Its exact radius r will be chosen below. Choose once a smooth compactly supported increasing diffeomorphism η of R that equals x/2 on [−1,1] and is the identity outside a larger interval; for example the time-log2 flow of −x χ(x) with a smooth cutoff χ=1 on [−1,1]. Given any tolerance ζ>0, by critical vanishing choose a smooth path η_t in Diff_c(R) from Id to η of W^{s_0,p} length <ζ. This path has common compact support in some [−L,L] with L≥1 (this is the compactly supported smooth-path convention of the source's diffeomorphism group). Its support is not assumed contained in [−1,1] or a fixed chart. Choose r∈(0,1] small enough that [−rL,rL] lies with margin inside the larger circle chart. This can be done after the cheap path has been selected.

For j≥0 let r_j=r 2^{-j} and let η_{j,t}(x)=r_j η_t(x/r_j), extended by identity to the circle. Its Eulerian velocity is r_j times the old velocity at x/r_j. The endpoint η_j equals x/2 on [−r_j,r_j]. By (4),(5),
  length_s(η_{j,t}) ≤ C r_j^{1+1/p−s} length_s^R(η_t).
Choose a fixed neighborhood of s_0 contained strictly in (0,1), on which 1+1/p−s≥1/2. The chart margin can be chosen fixed independently of r (by requiring rL at most half the larger-chart radius); thus C is independent of the particular path and r. The geometric series gives
  Σ_{j≥0}|η_j|_s ≤ C_0 length_s^R(η_t)
with C_0 uniform in this s range, in r, and in ζ. By continuity of the fixed η_t's length, the right hand side is <2 C_0 ζ for all s>s_0 sufficiently close to s_0. This neighborhood may depend on the chosen path, as needed for a limit argument.

Now choose a fixed circle diffeomorphism Ψ mapping A by exact positive affine scaling in that chart onto the open interval with closure B=[−r,r], identity outside a larger arc. Such a smooth increasing map exists by integrating a positive smooth derivative, prescribed constant on A and adjusted on its complement, or by a smooth radial compression flow; it fixes the chart center. It is independent of the fragment f to be bounded. Critical circle vanishing and continuity of the length of a fixed arbitrary cheap path to Ψ imply |Ψ|_s<2ζ for all s>s_0 sufficiently close. Here Ψ may depend on r and ζ, which causes no issue: it is fixed before taking s↓s_0.

Define C_m=η_{m−1}∘...∘η_0∘Ψ. On A this map is exactly affine onto 2^{-m} B, since every intermediate image lies in the next exactly linear region. The total right-invariant length bound gives |C_m|_s ≤ |Ψ|_s+Σ_j|η_j|_s < (2+2C_0)ζ uniformly in m and f, for s sufficiently close. For any particular f supported in A, the map C_m f C_m^{-1} is identity outside C_m(A) and equals an affine shrink of the fixed Ψ f Ψ^{-1} inside. This follows because f(A)=A and C_m is one-to-one; both outside and inside have the stated formulas. Choose any fixed smooth compactly supported real-coordinate path for Ψ f Ψ^{-1} (linear interpolation works), with finite length at s. Its 2^{-m} rescaling gives a path to C_m f C_m^{-1}, and (4),(5) show its length tends to zero as m→∞ for each fixed s and f. The support of the rescaled path stays inside the fixed chart for all sufficiently large m.

Apply (3), then send m→∞. For all fragments f the bound |f|_s≤(4+4C_0)ζ results, even though their individual rescaled-path lengths before taking m→∞ are not uniformly bounded. This order of limits is important: the inequality for each f is obtained before taking a supremum. Repeat for the finitely many support arcs and take the intersection of their s neighborhoods. Uniform fragmentation yields D_{s,p}≤K C_1 ζ. As ζ>0 was arbitrary, this proves lim_{s↓1/p}D_{s,p}=0. No quantitative critical-vanishing rate or uniform compact-support localization theorem was assumed.

## 4. Sharp upper-end lower bounds from dyadic means

Put s=1+σ, σ=1/p−ε with ε≥0. Choose a small fixed ε_p>0 so that σ stays in a compact subset of (0,1). Let v=u' for a circle vector field u in flat arclength coordinates. For a short positively oriented arc I=[a,a+r], extend the arc to I_j=[a,a+2^j r] until the first j=J with length in [r_0/2,r_0] for a fixed small r_0≤1/4, whenever r<r_0/2; for r≥r_0/2 directly estimate its average by ||v||_p times a fixed constant. In the first case let K_j=I_{j+1}\I_j be the adjacent interval of length 2^j r. Comparing means by Jensen gives
 |v_{I_j}−v_{I_{j+1}}|≤ C(2^j r)^{σ−1/p} e_j^{1/p},
 e_j=∫_{I_j×K_j}|v(x)−v(y)|^p/d(x,y)^{1+σp} dxdy.
Indeed the mean difference is half the difference of the means on I_j and K_j; their lengths are equal and d(x,y)≤2^{j+1}r on their union. The e_j domains are pairwise disjoint because their second-coordinate intervals K_j are disjoint. Hence Σ e_j≤[v]_{σ,p;S¹}^p. The last mean on I_J is bounded by C||v||_p independently of r. Telescoping and Hölder for the disjoint energies yield, for ε>0,
 |v_I| ≤ C||v||_p+C r^{-ε}(Σ_{j≥0}2^{-εp' j})^{1/p'}[v]_{σ,p;S¹}
        ≤ C ε^{-1/p'} r^{-ε} ||u||_{s,p;S¹},
where p'=p/(p−1) and (6) was used. At ε=0 the same argument with J≤C(1+log(1/r)) gives
 |v_I|≤ C(1+log(1/r))^{1/p'} ||u||_{s_c,p;S¹}.
Multiplying by r yields the two arc-endpoint velocity estimates
 |u(a+r)−u(a)|≤C ε^{-1/p'} r^{1−ε}||u||_{s,p;S¹},       (7)
 |u(a+r)−u(a)|≤C r(1+log(1/r))^{1/p'}||u||_{s_c,p;S¹}.   (8)
Their constants are uniform for 0<ε≤ε_p. All arcs are understood with the positive real lift, and no wrapped differences enter the short-arc integrals.

Let φ_t be any path from identity to a map that expands a given positively oriented arc of length δ<r_0/2 to length at least r_0. Such maps exist by choosing an increasing smooth derivative of appropriate mass on the arc. Lift the moving endpoints continuously so their difference r(t) stays in (0,1); r(0)=δ, and r'=u_t(φ_t(b))−u_t(φ_t(a)). Stop at the first r=r_0. For subcritical ε>0, (7) gives |(r^ε)'|≤C ε^{1/p} ||u_t||_s until that time. Integrating,
 |φ_1|_s≥(r_0^ε−δ^ε)/(C ε^{1/p}).
Take δ↓0 for each fixed ε. Since r_0^ε is bounded below positively for ε≤ε_p, this proves the lower bound in (1). The path may shrink the arc before expanding; the absolute derivative estimate and integrated endpoint difference remain valid.

At ε=0, the antiderivative of 1/[r(1+log(1/r))^{1/p'}] is −p(1+log(1/r))^{1/p}. Thus (8) gives a lower bound
 |φ_1|_{s_c} ≥ c[(1+log(1/δ))^{1/p}−(1+log(1/r_0))^{1/p}].    (9)
If φ_1 displaces I_δ=(0,1−δ), then φ_1(I_δ) is contained in its complementary closed arc of length δ; the image of the complementary oriented arc of length δ has length at least 1−δ, since the whole circle map has degree one. Its endpoints must therefore pass the short-arc threshold r_0. Inequality (9) holds for every displacing map and path, yielding the lower bound in (2) for small δ. This answers the boundedness question in Remark 3.11 negatively.

## 5. Matching upper growth by multiscale exact affine contractions

Choose a smooth compactly supported real function F with F(x)=x for |x|≤1. Set U_i(x)=2^{-i}F(2^i x), i≥0. For any finite scalar coefficients a_i and σ in the same compact range as above, including ε=0, we prove
 ||Σ_i a_i U_i||_{W^{1+σ,p}(R)}
       ≤ C (Σ_i |a_i|^p 2^{-ε p i})^{1/p}.                  (10)
Write f_i=U_i'=F'(2^i x). The elementary translation bounds are
 ||f_i||_p≤C 2^{-i/p}, 
 ||Δ_h f_i||_p≤C 2^{-i/p} min(1,2^i |h|).
For 2^{-k-1}≤h≤2^{-k} with k∈Z, multiply the second estimate by h^{-σ}. Put b_i=|a_i|2^{-εi}, extended by zero to all other integer indices. Then the resulting bound on h^{-σ}||Δ_hΣ a_i f_i||_p is
 C Σ_i b_i K(k−i),
 K(m)=2^{-(1−σ)m} for m≥0, and K(m)=2^{σ m} for m<0.
The factor from the endpoints of the h interval is absorbed uniformly. This follows by substituting σ−1/p=−ε and separating i≤k from i>k. The ℓ¹ norm of K is bounded uniformly because σ is away from 0 and 1. Since the real Gagliardo integral equals 2∫_0∞ (h^{-σ}||Δ_hΣ a_i f_i||_p)^p dh/h, splitting into these dyadic intervals and applying the discrete Young inequality proves the seminorm part of (10). For the Lp terms of the function and derivative use ||U_i||_p≤C 2^{-i(1+1/p)} and ||f_i||_p≤C2^{-i/p}; Hölder with b_i and the summable factor 2^{-σi} gives their bound by C||b||_{ℓp}. This proves (10) directly from the source Slobodeckij norm, with no unproved norm equivalence at a varying order.

Fix a larger arclength chart around 0 and take a sufficiently small fixed r>0 so all rU_i(x/r) supports compactly lie in it. For stage j, choose weights a_i≥0 for 0≤i≤j, Σ a_i=1, minimizing the right hand side of (10). Hölder achieves the exact minimum with a_i=2^{ε p' i}/S_j where S_j=Σ_{i=0}^j2^{ε p'i}; the norm is S_j^{-1/p'}. (Indeed Σ a_i^p2^{-εpi}=S_j^{1−p}.) Consider the circle vector field
 V_j(x)=−r Σ_{i=0}^j a_i U_i(x/r)
in that chart, extended by zero. On |x|≤r 2^{-j}, every summand equals x/r; hence V_j(x)=−x exactly. Its time-log2 flow η_j maps the full interval [−r2^{-j},r2^{-j}] by the exact affine factor 1/2 onto the next interval. By (4),(5),(10), its length is bounded by C S_j^{-1/p'} uniformly in j and ε. In using (4) on the fixed r scale we used that the exponent 1+1/p−s=ε is nonnegative, so r^ε≤1.

For ε>0 the sum of all stage costs satisfies
 Σ_{j≥0} S_j^{-1/p'} ≤ C_p ε^{-1/p}.                       (11)
For j≤1/ε, S_j≥j+1 and the sum of (j+1)^{-1/p'} up to that index is O(ε^{-1/p}). For j>1/ε, the geometric formula or the last floor(1/ε) terms show S_j≥c_p ε^{-1}2^{ε p' j}; hence the remaining sum is at most C ε^{1/p'}Σ_{j>1/ε}2^{-ε j}≤C ε^{-1/p}. At ε=0, S_j=j+1, so the sum through J−1 is O(J^{1/p}). All stages are smooth fixed compact coordinate flows, independently of target diffeomorphisms.

To bound the circle diameter, for each fixed fragmentation arc A choose a smooth fixed circle compression Ψ taking it affinely onto (−r,r) in a chart. A fixed smooth path to Ψ has uniformly bounded lengths for s in the compact neighborhood of s_c (which lies in (1,2)). Now C_m=η_{m−1}...η_0 Ψ exactly shrinks A onto (−r2^{-m},r2^{-m}), and |C_m|_s≤C+C_p ε^{-1/p} by (11). For any f supported in A, use the same conjugation and shrinking-path argument as Section 3, now with scale exponent ε>0, sending m→∞ for each fixed ε and f. This yields |f|_s≤C_p ε^{-1/p}, uniformly, and uniform fragmentation proves the upper bound in (1).

For the critical displacement upper bound, a fixed finite composition of J stages at ε=0 maps the interval of radius r exactly to radius r2^{-J}, with length O(J^{1/p}). Its inverse has the same right-invariant distance bound. Align the center of the complementary small arc of length δ by a rotation of uniformly bounded critical cost (constant-speed smooth rotation, bounded parameter). Choose the smallest J with 2r 2^{-J}≤δ, so J=O(log(1/δ)). The inverse contraction maps that arc to a set containing the interval of radius r. Compose with a fixed smooth orientation-preserving circle map expanding this last interval to an arc of length, say, 3/4. Thus a map Ψ_δ of cost O(1+J^{1/p}) sends the complementary δ arc to an arc of length at least 3/4. The image Ψ_δ(I_δ) is an open arc of length at most 1/4. A half-turn T moves it disjointly from itself. Therefore Ψ_δ^{-1} T Ψ_δ displaces I_δ and has distance at most 2|Ψ_δ|_{s_c}+|T|_{s_c}≤C(log(1/δ))^{1/p} for small δ, using only the group triangle inequality. This proves the upper bound in (2), closing the critical displacement question as well.

## 6. Prior and scope

Source details were directly consulted in the latest preprint v3 February 11 2021, corresponding to the published DOI above: source Theorem 3.1, Question 3.2 and Remarks 3.7, 3.11, exact norm Eqs. (2.1)–(2.3), Lemma 2.3 scaling, Proposition 4.6 fixed-cover fragmentation, and the expansion/displacement tricks in Lemma 3.8 and Proposition 3.10 are explicit antecedents. Jerrard–Maor critical geodesic vanishing and Bauer–Harms–Preston's one-dimensional precursor are used as prior theorems. The new mechanism is a geometric-series uniformization of these cheap pointwise paths and the explicit optimally weighted dyadic contraction at the upper endpoint; the matching lower uses the disjoint dyadic mean differences. We do not claim the first finite diameter in the intermediate circle regime or the first infinite critical diameter, both already in Theorem 3.1. Targeted current and historical searches for author, source ID, Question 3.2 and diameter endpoint continuity found the original paper and separate immersed-curve completeness research, no exact match; own exact source ID and independent raw WRS/AIRR registry checks gave no matches for these endpoint questions. Independent targeted current/historical screening also found no exact solution.