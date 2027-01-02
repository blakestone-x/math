# Local attraction under ordinary and polar projection iterations without smoothness, with sharp spectral rate

January 2, 2027. Separate companion to the sharp polar fixed-point stability theorem [P]. It gives a local dynamical result rather than a global fixed-point classification.

## 1. Statement

Let n≥3, p=n−1, B=B_2^n, and κ_d=|B_2^d|. Consider the two maps of convex bodies
 M_+(K)=ΠK/κ_p,      M_-(K)=κ_p (ΠK)°.
Both fix B, the first is homogeneous of degree p and covariance contragredient up to positive scalar, the second is homogeneous of degree −p and covariant up to positive scalar. For any full-dimensional centered symmetric K, let N(K) be its canonical normalization obtained by the unique symmetric positive-definite linear change giving volume κ_n and scalar uniform covariance. Let
 V_±(K)=N(M_±(K)),   δ(K)=||h_K−1||∞ for normalized K.
The function δ(N(K)) is invariant under invertible linear changes because two such normalized representatives differ by an orthogonal transformation, as shown below.

Define
                         q_n=3/(n+1)<1.                                (1)

**Theorem.** Given n≥3 and any fixed q with q_n<q<1, there exist dimensional constants ε,C>0 (also depending on q) such that for every normalized symmetric convex K with δ(K)≤ε, under either of the two maps
                       δ(V_±^m(K))≤C q^m δ(K)    (m≥0).                 (2)
No curvature measure absolute continuity, boundary smoothness, differentiability of the support, or positive curvature is assumed. In particular both operators have an ellipsoid as a local attractor in the Banach–Mazur topology for arbitrary convex bodies, not just in a smooth neighborhood: if d_BM(K,ellipsoids) is sufficiently small, its iterates converge to the ellipsoid class at each rate q>q_n after affine normalization. A nonsymmetric original convex body close to an ellipsoid up to translation enters the symmetric neighborhood after its first application, since both projection maps are origin-symmetric and translation invariant.

The threshold q_n is sharp in the sense of a uniform neighborhood estimate of the form (2): for any q<q_n, no fixed ε,C>0 can make (2) hold for all normalized K near B and all m. Thus every rate above the threshold works uniformly, and every rate below fails, even using smooth positive-curvature bodies. We do not assert the endpoint q=q_n bound, or the exact asymptotic ratio for every individual orbit.

If one normalizes only volume after each raw application, the following stronger geometric outcome holds in a fixed ambient coordinate system. For the polar map these volume-normalized iterates converge in Hausdorff metric to a single centered ellipsoid; for the ordinary projection map the even and odd subsequences converge to dual centered ellipsoids of volume κ_n. The respective subsequences have geometric error of order O(q^m) for each q>q_n (constants may then depend on the initial affine coordinates). We do not claim global attraction from arbitrary initial bodies far from ellipsoids; the ordinary projection operator has classical nonellipsoidal global periodic examples.

**Prior distinction.** C. Saroglou and A. Zvavitch, *Iterations of the projection body operator and a remark on Petty's conjectured projection inequality*, JFA 272 (2017), 613–630, DOI https://doi.org/10.1016/j.jfa.2016.08.015 , actual arXiv:1511.03381, develop the ordinary projection iteration under an absolutely continuous surface area measure with density sufficiently close to a constant. Subsequent work on iterations of even Minkowski valuations treats smooth neighborhoods. Their local spectral idea is standard prior and is credited. The new scope here is the arbitrary Hausdorff/Banach–Mazur neighborhood, including polytopes, both ordinary and polar maps, and the sharp uniform spectral threshold in this nonsmooth setting. Our new analytic input is the low/high harmonic compactness bound and polarity local-envelope estimates proved in [P], not the use of spherical harmonics itself.

## 2. Exact normalization and covariance

For a centered symmetric full-dimensional body L let Σ_L be the positive-definite covariance matrix of its uniform probability measure, and let
 A(L)=(κ_n/|L|)^{1/n}(det Σ_L)^{1/(2n)} Σ_L^{-1/2}.
Here the inverse square root is the positive-definite one. Then N(L)=A(L)L has volume κ_n and covariance proportional to the identity. This positive-definite normalizer is unique: any positive-definite S making SΣS scalar must be a positive scalar times Σ^{-1/2}, and the prescribed volume fixes that factor. If L'=GL for invertible G, both normalized representatives have volume κ_n and scalar covariance. They differ by H=A(L')G A(L)^{-1}; scalar covariance implies HH^T is a scalar matrix and the same volumes imply |det H|=1, so H is orthogonal. This proves the affine invariance of normalized δ. It also proves that using N after each operator is well-defined up to orthogonal equivalence on the affine classes.

If (1−cη)B⊆L⊆(1+cη)B with η→0 and fixed c, then |L|=κ_n+O(η) and Σ_L=I/(n+2)+O(η), by radial formulas or by integration between the two balls, so
 A(L)=I+O_n,c(η).
In particular the two maps M_± send a near-ball body to one in a comparable near-ball neighborhood by inclusion, homogeneity and polarity; normalization also changes it only by O(η). Thus there are δ_0>0 and a fixed C_n such that for every normalized K, δ(K)≤δ_0 implies
                      δ(V_±K)≤C_n δ(K).                                (3)
All near-sphere estimates below can be applied to any fixed finite sequence of iterates with the *same denominator* η of its starting perturbation: by (3) their distances are ≤C_n^a η for every fixed step a, and they tend uniformly to the ball as η→0. Constants in the intermediate Lipschitz/scale estimates may depend on that finite number of steps, but the final multiplicative factor in the four-pass estimate below will depend only on dimension.

We need the exact first-order action of N on L² radial limits. Suppose L_l→B, near-sphere closeness O(η_l) for η_l↓0, and r_l=(ρ_{L_l}−1)/η_l→F in L². Uniform boundedness is automatic. The radial formulas give
 |L_l|/κ_n = 1+nη_l F̄+o(η_l),
 Σ_{L_l}=I/(n+2)+η_l[n∫ F(θ) θθ^T dω(θ)−n/(n+2) F̄ I]+o(η_l).
Here ω is normalized spherical measure and F̄=∫Fdω. The second follows from ∫_L xx^T dx = (nκ_n/(n+2)) ∫ρ_L^{n+2} θθ^T dω and division by volume. Boundedness and L² convergence justify the expansions. Matrix square-root, determinant and scalar power are smooth near positive scalar identity, so
                         A(L_l)=I+η_l M+o(η_l)
for a fixed symmetric M. Under this linear transformation,
 ρ_{A(L_l)L_l}(u)=ρ_{L_l}(A(L_l)^{-1}u/|A(L_l)^{-1}u|)/|A(L_l)^{-1}u|.
The angular shift is O(η_l), whereas the rescaled radial perturbations r_l have Lip≤C/√η_l by [P, §3]; hence that shift changes r_l by O(√η_l) uniformly. The denominator is 1−η_l u^T M u+o(η_l) uniformly. Consequently the normalized radial perturbation of N(L_l) tends in L² to
                              F+u^T M u.                                (4)
By exact volume and scalar covariance normalization, the radial perturbation limit of N(L_l) has zero mean and is orthogonal to all trace-zero quadratic forms on the sphere, by the same volume/covariance calculation ([P, §6]). Since u^T M u is a sum of degree-zero and degree-two harmonics, (4) is exactly the orthogonal projection of F onto the complement of those degrees. Denote this harmonic projection by Q. For even bodies it is the projection onto degrees at least four. In particular when F already has zero low degrees, M=0 and A(L_l)=I+o(η_l). This more precise fact is used to prevent normalization errors from contaminating the late uniform estimates.

## 3. Analytic input and the signed linear limit after the first step

We recall the precise already-proved lemmas from [P] (their assumptions are the near-sphere sandwich, not smoothness). For each convex symmetric K_l within O(η_l) of B on the Hausdorff scale η_l↓0, put f_l=(h_{K_l}−1)/η_l, r_l=(ρ_{K_l}−1)/η_l, and g_l=(h_{ΠK_l}/κ_p−1)/η_l. These functions are uniformly bounded for the fixed near-sphere constant. Let R be normalized spherical Funk averaging over equators and L_tF(u)=sup_{dist(u,v)≤t}|F(v)|.

1. By [P, Lemma 2], the g_l are relatively compact in L², from the explicit low-frequency surface area estimates O(η L²), the high-frequency cap-mass estimates O(η^{p/4}L^{p/2}), spherical cosine multiplier decay L^{−(p+3)/2}, and the resulting summable dyadic tails. No density bounds on the actual surface area measures are required.
2. By [P, §3 and Lemma 3], normalized radial and support perturbations have Lipschitz constants O(η_l^{-1/2}), related by local maximum and minimum envelopes of radius O(√η_l). If either r_l or f_l converges in L² to F, the other converges to the same F: [P, Lemma 3] states the radial-to-support direction explicitly, and the reverse uses the same proof on the minimizing envelope ρ(u)=min_{v within C√η}h(v)/(u·v). In particular inf_{local} f≤r≤f. Negate the functions and apply the cited local-sup lemma, or its identical Vitali covering argument. Moreover for each fixed c, L_{c√η_l}f_l→|F| in L² when f_l→F in L²: apply that lemma to a_l=|f_l| and b_l=L_{c√η_l}f_l, since the same normalized Lipschitz bound holds.
3. Exact projection radial sandwich gives p Rr_l−O(η_l)≤g_l≤p Rf_l+O(η_l) and
                    |g_l|≤C_n R L_{c√η_l} f_l.                         (5)
The constant in the absolute estimate depends only on dimension once the actual bodies are sufficiently close to the ball (e.g. within B/2 and 2B), since it comes from the Lipschitz estimate for x^p on that fixed range. The neighborhood-radius coefficient c may depend on the fixed near-sphere constant O(η_l). For ordinary M_+, its normalized support perturbation is exactly g_l. For polar M_-, its normalized radial perturbation is −g_l+O(η_l); its support deviation is bounded in absolute value by C L_{c'√η_l}g_l+O(η_l), using the radial-to-support envelope. Since a small rotation sends one equator to a nearby one, sup_{dist(u,v)≤t} R(L_sF)(v)≤R(L_{s+t}F)(u). Thus either operator has the one-pass supremum estimate (5) up to a fixed dimensional multiplicative constant and a larger local-sup radius. 
4. The normalized Funk eigenvalue on degree 2k is
 r_{2k}=(-1)^k (1·3···(2k−1))/(p(p+2)···(p+2k−2)),
and odd modes vanish. On the even subspace of degrees≥4 the operator pR has L² norm exactly q_n=3/(p+2), attained on degree four, since subsequent absolute eigenvalues strictly decrease for p≥2.

Now consider any sequence normalized K_l→B, with δ_l=δ(K_l)>0 tending to zero, choosing η_l=δ_l for all the fixed number of steps. Write K_l^{(a)}=V_±^a(K_l) and their normalized radial/support perturbations by r_l^{(a)}, f_l^{(a)} using denominator δ_l. By (3) these are uniformly bounded for each fixed a. Input f_l^(0) need not be precompact after scaling, and we do not assume a limit. Nevertheless the first projection perturbation g_l^(0) is relatively compact by input 1. For the ordinary map its support is g_l^(0); for the polar map its radial perturbation is minus this plus Oδ_l. Input 2 gives compactness of both radial and support perturbations of the unnormalized first iterate. The linear action (4) of N then yields, after a subsequence,
 r_l^(1), f_l^(1) → F_1 in L²,
where Q F_1=F_1 and ||F_1||₂≤C_n' for an absolute dimensional C_n' by the first-step bound (3). No assumption on an initial high-frequency limit is needed.

Proceed by induction for any fixed number of steps a≥1 for this subsequence. If r_l^(a),f_l^(a)→F_a in L², input 3 and the projection sandwich give g_l^(a)→pR F_a in L². Hence the unnormalized next radial/support perturbations tend to +pR F_a for ordinary projection and −pR F_a for polar projection. Because F_a is even and has no degrees zero and two, these limits also have those degrees absent. By (4) the next normalization changes the limit by zero and its matrix is I+o(δ_l). Thus
                   F_{a+1}=± pR F_a,       QF_{a+1}=F_{a+1}.            (6)
In particular
                        ||F_a||₂≤C_n' q_n^{a−1}.                      (7)
This is a limit on a potentially arbitrary input sequence after its first step, and its bound is independent of the fixed step number. It is not a differentiability assertion in the C⁰ topology. At each late step a≥1 the next affine normalizer I+oδ_l changes its unnormalized support function by oδ_l in uniform norm (evaluate a homogeneous support at A^Tu and use the fixed outer radius). Thus it adds o(1) to its normalized support perturbation in sup norm, a fact that complements the L² recurrence.

## 4. Four-pass uniform smoothing and fixed block contraction

The remaining difficulty is to control possible fine spikes. The full kernel of R², proved in [P, §7], is a positive normalized dimensional multiple of (1−(u·v)^2)^{-1/2}. For sphere dimension p≥2 this kernel belongs to L^{4/3} in either variable uniformly (near each exceptional point the radial integral is proportional to ∫_0^ε t^{p−1−4/3}dt, finite). It follows that R² maps L¹ to L^{4/3} boundedly by Minkowski's integral inequality, and L⁴ to L∞ by Hölder. Interpolation of these two bounded maps gives R²:L²→L⁴ (interpolation parameter 2/3; reciprocal exponents 1/2 and 1/4). Applying the L⁴→L∞ bound once more,
                         ||R⁴ H||∞≤C_n ||H||₂.                       (8)
This use of four passes works uniformly also in sphere dimension two, where the R² kernel is at the critical L² endpoint.

For every late step a≥1 of the finite sequence from §3, the one-pass positive envelope estimate and the oδ_l size of its affine normalizer give
 |f_l^(a+1)| ≤ C_n R L_{c_a√δ_l} f_l^(a)+o(1) uniformly.              (9)
Here c_a depends on dimension and the fixed finite step but C_n not on it, as explained in input 3. The error from a normalizer is o(1) in normalized supports, not a fixed fraction. The same inequality covers ordinary and polar projection. In (9) take a local supremum and use the rotation-shift inequality to move it within the R average with enlarged radius. Thus composing four consecutive late passes for a fixed m≥5 yields
 |f_l^(m)|≤C_n^4 R⁴ L_{c_m√δ_l} f_l^(m−4)+o(1) uniformly              (10)
with one finite c_m and multiplicative constant independent of m (after increasing the one-pass constant once). The errors remain o(1) because only four fixed passes are combined, all averaging operators have sup norm one, and local supremum preserves this error scale. No growth of late multiplicative constants with a is hidden here.

For the fixed m, input 2 and (6) imply L_{c_m√δ_l} f_l^(m−4)→|F_{m−4}| in L². Apply (8) and then (7) to (10) to get
 limsup_l δ(K_l^(m))/δ_l = limsup_l ||f_l^(m)||∞
           ≤ C_n'' ||F_{m−4}||₂ ≤ C_n''' q_n^{m−5},                  (11)
where C_n''' is independent of this fixed m. The statement was for a subsequence chosen from any input sequence; because the last upper bound is independent of all extracted limits, (11) holds as an upper bound for the limsup of every such sequence (apply the argument to a subsequence approaching its limsup).

Given q>q_n choose an integer m_0≥5 so large that C_n''' q_n^{m_0−5}<q^{m_0}. If there were no neighborhood of the normalized ball on which
                      δ(V_±^{m_0}K)≤ q^{m_0} δ(K)                    (12)
uniformly, choose a violating sequence with δ(K_l)↓0. The preceding analysis contradicts the strict inequality of constants in (11). Thus there exists ε_0>0 for this fixed block length on which (12) holds. Reduce it if necessary so that all the first m_0 intermediate iterates remain in the preliminary small-neighborhood of (3), using its finite bound C_n^{m_0}ε_0. Each block endpoint has smaller δ and again satisfies (12), so iteration gives
 δ(V_±^{j m_0}K)≤q^{j m_0}δ(K).
For any exponent m=j m_0+b with 0≤b<m_0, apply (3) at most b times to get δ(V_±^m K)≤C_n^b q^{j m_0} δ(K)≤C q^m δ(K) with a fixed constant C depending only on n,q. This proves (2) and is an actual dynamical contraction, not merely a subsequential linearized limit.

By affine covariance of Π and its polar, normalization does not affect the raw iterates' affine class: replacing a body by any linearly equivalent one makes its next image linearly equivalent, with the contragredient transformation for ordinary projection or the direct transformation for polarity. Thus normalizing initially and after each step preserves the relevant Banach–Mazur class. An initial body within logarithmic Banach–Mazur distance ε' of an ellipsoid can be transformed to lie between B and exp(ε')B; volume/covariance normalization as in §2 then has δ=O_n(ε'), so a sufficiently small affine neighborhood enters (2). The non-symmetric case begins its symmetric iteration after one step, since the images are origin-symmetric; translation of the initial body leaves Π unchanged. The first step of a close nonsymmetric body remains close to the corresponding ellipsoid by inclusion and affine covariance. These observations prove the local attraction assertion for arbitrary convex bodies near ellipsoids, with no curvature assumption.

## 5. Geometric convergence in a fixed frame (with volume normalization only)

Let W_± denote M_± followed by scalar dilation only to volume κ_n, and set the raw volume-normalized sequence L_{a+1}=W_±(L_a) with |L_0|=κ_n. After the first step if needed we assume centered symmetry and closeness to the ellipsoid class. Choose K_0=N(L_0) and construct K_{a+1}=V_±(K_a) as above. Then K_a=A_a W_±(K_{a−1}) for a≥1 with A_a the positive covariance normalizer of W_±(K_{a−1}), of determinant one since that input volume already equals κ_n. By the near-sphere estimate in §2 and (2),(3),
                        ||A_a−I||≤C δ(K_{a−1})≤C' q^{a−1}.          (13)
The same estimate holds for the inverses, after enlarging the constant for finitely many initial steps.

Write L_a=G_a K_a with |det G_a|=1 (use the appropriate initial inverse normalizer). For a determinant-absolute-one map G,
 W_+(G K)=G^{-T} W_+(K),     W_-(G K)=G W_-(K),
by the linear covariance and the fact that volumes on both sides are already equal. Therefore for the polar map G_{a+1}=G_a A_{a+1}^{−1}; these are a convergent product of invertible matrices whose deviations from identity are summable by (13). The product and its inverse converge, and tails have norm O(q^a), by the elementary estimates for products of I+ summable errors (bounded by exp of sum of norms; Cauchy tails likewise). Thus G_a→G∞ of determinant absolute value one at geometric rate. Since K_a→B with Hausdorff distance O(q^a), it follows that L_a→G∞B at the same rate. The limit is a centered ellipsoid of volume κ_n in the original coordinate frame.

For ordinary projection the recurrence is G_{a+1}=G_a^{−T} A_{a+1}^{−1}. Composing two steps gives
 G_{a+2}=G_a A_{a+1}^{T} A_{a+2}^{−1}.
The two-step multipliers again have summable norm deviations by (13), so the even subsequence converges to a nonsingular determinant-absolute-one matrix G_even with rate O(q^a); the odd subsequence tends to G_even^{−T} by the one-step recurrence. Consequently L_{2a}→G_even B and L_{2a+1}→G_even^{−T}B=(G_even B)°, both of volume κ_n and with geometric error O(q^{2a}) (and the analogous odd exponent). This is the natural two-cycle due to contragredient affine covariance. It includes a single limit if those two ellipsoids agree in the ambient frame. For either map, the Hausdorff assertions follow directly from
 ||h_{G_a K_a}−h_{G∞B}||∞ ≤ ||G_a|| δ(K_a)+||G_a−G∞||
and the boundedness of G_a; use the appropriate parity limit for ordinary projection.

No orientation drift is suppressed in this argument: matrices are the actual positive normalizers applied at each step, and the recurrence is exact.

## 6. Optimality of the uniform rate threshold

Take nonzero even degree-four spherical harmonic Y and small τ>0. The support function 1+τY defines a smooth positively curved symmetric body because ∇²h+hI>0 for small τ. Its normalized representative K_τ=N(K) satisfies
 (h_{K_τ}−1)/τ→Y uniformly,    (ρ_{K_τ}−1)/τ→Y in L²,
since the radial/support envelope at radius O(√τ) gives the latter convergence and the first-order normalizer is I+oτ by §2 (Y already has zero mean and degree two). Near-sphere estimates apply with τ as common denominator for any fixed number of iterates. The same calculation as (6), now starting with the actual convergent initial perturbation Y, gives for each fixed m the normalized radial perturbation L² limit
                   (ρ_{V_±^m(K_τ)}−1)/τ → (±q_n)^m Y,
because the degree-four R eigenvalue is positive and p times it equals q_n. In particular its L² norm tends to q_n^m ||Y||₂, which is positive. For any body within support tolerance δ of the unit ball, the radial function is within the same δ by inclusions, so δ bounds the radial L² deviation (normalized sphere).

If (2) held for some q<q_n with fixed C and neighborhood, apply it to K_τ for every fixed m and divide by τ; let τ→0. The initial support perturbation has sup norm tending to ||Y||∞, whereas the final support sup is at least its radial L². We would obtain
                 q_n^m ||Y||₂ ≤ C q^m ||Y||∞
for every integer m, impossible as m→∞. Therefore no smaller exponential threshold is uniform on any neighborhood, even smooth. This proves the stated optimality without relying on differentiability of the operator in the nonsmooth uniform support norm.

## 7. Sources and scope

[P] B. Stone, *Sharp linear Banach–Mazur stability for polar projection fixed points and two-step returns*, separate January 2, 2027 audited theorem, immutable repository proof https://github.com/blakestone-x/math/blob/6daa3c7bebb65185dd4c5a3568e5d06927ab6748/Geometry/PettyZhangChen-PolarProjectionFixedPointSharpLinearBanachMazurStability-AllConvexBodies-TwoIterates-20270102/proof.md (blob 257509cf55df1988d841aff6b50389ebdf766250). The dynamical proof uses its near-sphere Lipschitz/envelope estimates (§3), projection harmonic compactness (§4), Vitali local-sup transfer (§5) and integrable R² kernel/rotation shift (§7). The exact classifications of Zhang (arXiv:2611.17926v1) and Chen (Hexagon 2611.00401v1) are credited in [P], but no exact fixed-point classification is needed for the local dynamics proof here.

[SZ] Christos Saroglou and Artem Zvavitch, *Iterations of the projection body operator and a remark on Petty's conjectured projection inequality*, JFA 272 (2017), 613–630, DOI https://doi.org/10.1016/j.jfa.2016.08.015 ; actual arXiv:1511.03381. Their stated curvature-density neighborhood theorem and the earlier local intersection-body iteration approach by Fish–Nazarov–Ryabogin–Zvavitch are antecedents. Oscar Ortega-Moreno, *Iterations of Minkowski valuations*, JFA 284 (2023), 109887, DOI https://doi.org/10.1016/j.jfa.2023.109887 , actual arXiv:2112.03729, Theorem 1, treats sufficiently regular homogeneous even Minkowski valuations on a smooth C² neighborhood; Ivaki's local smooth Π² rigidity is also distinct. Our own parallel December/January intersection-body work already uses the covariance gauge and actual even/odd-limit matrix strategy for the *radial Funk-power* map, which has an exact C⁰ Fréchet expansion: see immutable https://github.com/blakestone-x/math/blob/2a95753c1d284ddf727e8883e9f018033130c55e/Geometry/FishNazarovRyaboginZvavitch-IntersectionBodyActualEvenOddLimits-GeometricRates-CovarianceGauge-20270102/proof.md (blob a604416452a1ba8364cabc8502c768eb65e026b1). Those analogous intersection-body conclusions are not new here. For ordinary and polar projection bodies, the genuine obstacle is nonsmooth projection-volume nonlinearity in the uniform norm; [P]'s harmonic-band compactness and local-sup envelopes allow the new nonsmooth geometric contraction despite this. The new assertion is nonsmooth Hausdorff/Banach–Mazur attraction for both ordinary and polar projection maps with a sharp uniform threshold. We do not claim global Π attraction or a new global exact fixed-point classification. The case n=2 is excluded: the polar map has T² proportional to identity on all symmetric planar bodies, and ordinary projection is a scaled quarter rotation, so no such attraction theorem holds without additional assumptions.

Independent cold reconstruction by the discovery and prior lanes confirmed the normalization, compactness and spectral recurrence, R⁴ uniform-envelope upgrade, sharp threshold and raw-limit matrix recurrences. The actual Ortega-Moreno JFA 2023 theorem and Saroglou–Zvavitch JFA 2017 source require smoother neighborhoods. Independent current source screening at 16:23 UTC, January 2, 2027 included direct source and native AIRR/WRS title and abstract rankings (5,406 and 14,045 records respectively); no matching nonsmooth BM-neighborhood theorem was located. This is a scoped prior screen, not a claim of external acceptance.

Final independent mathematical receipts, January 2, 2027, 16:29–16:33 UTC: the combination and root lanes independently reconstructed the complete proof, particularly the exact covariance normalizer, angular shift control, first-step compactness without initial limit, four-pass uniform envelope and fixed-block contraction, degree-four sharpness, and contragredient two-step raw recurrence. Both returned HARD (no mathematical gap identified), joining the discovery and prior lane reconstructions. Source and immutable dependency pins above are exact. Proof frozen after these checks.
