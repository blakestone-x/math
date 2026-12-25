# Ginibre random geometric edge-count and edge-length measures have strictly positive volume-order variance at unit connection radius

Release note: this copy updates audit/provenance status of the exact original SHA-256 c7b528e7fc5a29ffc5d7a27c894e2c5f8a9be6bbcadb4d07bd28f83e28d5bebc. The mathematical argument is unchanged. Independent review receipts accompany the manuscript.

Reviewed mathematical manuscript, 25 December 2026. Two independent internal mathematical audits passed. We give a direct analytic counterexample to the illustrative assertion after Eq. (3.10) in Krishnapur–Yogeshwaran, arXiv:2411.08848v2, printed p.22 (§3.2). There the authors state that local edge-count and edge-length random measures from the unit-distance geometric graph on the standard Ginibre or Gaussian-entire-function zero process satisfy surface-order variance asymptotics (3.9), arguing from integrability of the truncated correlation. The main theorem (3.1) correctly requires hyperuniform cancellation in addition to integrability; local weighting does not generally preserve it. This candidate concerns only the explicit Ginibre examples, not the GEF case, and does not contest the main conditional covariance theorem. Earlier general local-score variance and CLT frameworks for rapidly clustering point processes (especially Błaszczyszyn–Yogeshwaran–Yukich) are credited and are not claimed afresh. The contribution is an explicit strictly positive volume-variance coefficient lower bound for the exact unit-radius examples, via a finite-rank Gram determinant argument. No accepted erratum, external verification, or definitive novelty priority is asserted. Two independent internal audits and supplemental prior screening completed.

## 1. Statement

Identify the plane with C and let P be the standard infinite complex Ginibre point process, with respect to two-dimensional Lebesgue area and correlation functions

    ρ_j(z_1,…,z_j) = π^(−j) det(k(z_a,z_b))_(a,b=1)^j,
    k(z,w)=exp(−(|z|²+|w|²)/2 + overline(z)w).

The conjugate kernel convention gives the same determinants as the usual kernel exp(z overline(w)). In particular ρ₁=1/π and ρ₂(0,u)=(1/π²)(1−e^(−|u|²)). This normalization is exactly that in [1, §2.4].

Let h:C→[0,∞) be bounded, Borel, even (h(−u)=h(u)), compactly supported. Define the stationary local-score random measure

    X_h = Σ_(x∈P) [Σ_(y∈P, y≠x) h(y−x)] δ_x.

The inner sum is over all other points, with no restriction to the observation window. This is the anchored, directed-edge convention of Eq. (3.10), rather than an undirected edge counted only if both endpoints are in the window. Changing to a variant including a self-term h(0) adds h(0) times the original Ginibre counting measure; we address this below.

Write

    a(u)=1−e^(−|u|²),
    I_h=∫_C h(u)a(u) du,     I_(h²)=∫_C h(u)² a(u) du.

**Theorem.** For every bounded Borel window W of positive area,

    lim_(L→∞) Var[X_h(LW)]/|LW| = v_h                           (1)

exists and is finite, independent of W. Its exact formula is

    v_h = 2∫ h(u)² ρ₂(0,u)du
          +4∬ h(u)h(v)ρ₃(0,u,v)du dv
          +∭ h(u)h(v)[ρ₄(0,u,t,t+v)−ρ₂(0,u)ρ₂(0,v)]du dv dt. (2)

The triple integral is absolutely convergent. Moreover

    v_h ≥ (2/π²) I_(h²) − (4/π³) I_h².                         (3)

In particular, if h is supported on the closed unit disk and is nonzero on a set of positive area,

    v_h ≥ (2/π²)(1−2/e) I_(h²) > 0.                           (4)

Thus the two statistics explicitly used in [1, Eq. (3.10)], namely h(u)=1{|u|≤1} and h(u)=|u|1{|u|≤1}, have volume-order variance, not surface-order. For the former, (4) yields the completely explicit lower coefficient 2(1−2/e)/(π e), and for the latter it yields a strictly positive explicit integral. Adding any fixed multiple of the original Ginibre counts (including a self-term) gives the same limiting coefficient.

More generally, (3) gives v_h>0 whenever I_h²<(π/2)I_(h²). By Cauchy–Schwarz this applies to every nontrivial nonnegative even bounded score supported on a Borel set D with ∫_D a(u)du<π/2. For a disk of radius r the latter integral is π(r²−1+e^(−r²)), which includes radius one. We make no universal nonvanishing claim for all larger ranges, arbitrary signed scores, other point processes or the GEF example.

## 2. Elementary covariance expansion

All factorial moment formulas below apply to bounded windows since h is bounded and supported in a fixed compact set, only points in a bounded enlarged window contribute, and 0≤ρ_j≤π^(−j) by Hadamard's inequality on the normalized Gram determinant (hence all needed local count moments exist).

Let V=LW and Y_V=X_h(V). Put g_V(x,y)=1_V(x) h(y−x). Then Y_V=Σ_(x≠y∈P)g_V(x,y), an ordered-pair statistic. Campbell's factorial moment identity gives E Y_V=∬g_V(x,y)ρ₂(x,y)dxdy. For E Y_V², classify ordered pairs (x,y),(z,w) by the number of distinct points.

When there are four distinct points the integral is ∬∬g_V(x,y)g_V(z,w)ρ₄(x,y,z,w)dx dy dz dw. Subtracting (E Y_V)² changes ρ₄ to ρ₄−ρ₂(x,y)ρ₂(z,w), since the collision diagonals have Lebesgue measure zero. With y=x+u, z=x+t, w=x+t+v, translation invariance of the Ginibre correlations and integration over x produce

    ∭ h(u)h(v)[ρ₄(0,u,t,t+v)−ρ₂(0,u)ρ₂(0,v)]
                     |V∩(V−t)| du dv dt.                     (5)

When exactly three points occur, there are four possibilities for the shared point (x=z, x=w, y=z, y=w). Anchor the shared point p and call the two remaining points p+u,p+v. The two weights become h(u)h(v), by evenness, and the density is ρ₃(0,u,v). The two anchors are p, p+u, or p+v depending on the case. Therefore integrating over p gives an intersection volume |(V−b_1)∩(V−b_2)| with b_1,b_2 each one of 0,u,v. This volume is bounded by |V| and its ratio to |V| tends to one for fixed u,v when V=LW and L→∞.

For exactly two distinct points the two ordered edges coincide or reverse. Their product is h(u)², again by evenness, and the intersection volume for the two anchor constraints is either |V| or |V∩(V−u)|. After division by |V| each factor tends to one. This accounts for the first term in (2) with multiplicity two and the second term with multiplicity four. There are no cases with one distinct point, since both ordered edges are required to have different endpoints.

For every finite displacement b, the intersection ratio |V∩(V−b)|/|V| tends to one: after scaling this is |W∩(W−b/L)|/|W|, by L¹ translation continuity of 1_W. The same holds for two displacements by shifting. Terms with two or three points are dominated by integrable bounded compactly supported functions of u and v, because of the boundedness of h and ρ_j. The four-point term (5) is dominated by a globally integrable function by the next section. Thus dominated convergence gives (1) and (2) as soon as that remaining bound is established. No boundary smoothness is needed for W.

## 3. Ginibre Gram determinant decoupling and exact overlap integral

The key bound, valid for distinct pair endpoints u,v nonzero, is

    0 ≤ ρ₂(0,u)ρ₂(0,v)−ρ₄(0,u,t,t+v)
      ≤ π^(−4) a(u)a(v) ||C(u,v,t)||_F²,                     (6)

where C is a two-by-two matrix of cross inner products between orthonormal coherent-state bases of the two point pairs. Its integrated squared norm is exactly

    ∫_C ||C(u,v,t)||_F² dt = 4π.                             (7)

We provide the proof, including the coherent-state identities, so no external spectral integral theorem or numerical integration is needed.

Let the Hilbert space be ℓ²(N₀) with inner product antilinear in its first argument. Introduce unit vectors

    ψ_z=(e^(−|z|²/2) z^n/√(n!))_(n≥0).

Their inner product is k(z,w). For a finite coherent-state linear combination define the displacement map by

    U_t ψ_b = exp((t overline(b)−overline(t)b)/2) ψ_(b+t).

The Gram matrices are preserved: substituting k(a+t,b+t) shows that the phase displayed exactly cancels the difference from k(a,b). Hence this map is a well-defined linear isometry on every finite coherent-state span, and the formulas here use only such finite spans. No full representation-theoretic extension is needed.

Choose orthonormal bases a₁,a₂ of span{ψ₀,ψ_u} and b₁,b₂ of span{ψ₀,ψ_v}. These are two-dimensional because for nonzero u (or v) the two coherent states have inner-product modulus strictly below one. The displaced basis U_t b₁,U_t b₂ spans {ψ_t,ψ_(t+v)} and is orthonormal. Let C_(ij)=⟨a_i,U_t b_j⟩. Orthonormalizing within each pair changes the Gram determinant of the four original coherent states by the product of the inverse pair determinants. Thus

    ρ₄(0,u,t,t+v)
      = π^(−4) a(u)a(v) det([[I₂,C],[C*,I₂]])
      = π^(−4) a(u)a(v) det(I₂−C*C).

The four-vector Gram matrix is positive semidefinite, so the Schur complement I₂−C*C is positive semidefinite (possibly singular if states coincide), and the singular values s₁,s₂ of C lie in [0,1]. Therefore

    1−det(I₂−C*C) = s₁²+s₂²−s₁²s₂²
      ∈ [0,s₁²+s₂²] = [0,||C||_F²],

which proves (6), including all t. The sets u=0 or v=0 have zero area and may be omitted in integration; their determinant difference also vanishes.

For the integral, direct coherent-state substitution gives

    ⟨ψ_a,U_t ψ_b⟩
       = k(a,b) exp(−|t|²/2 + overline(a)t − b overline(t)).

Consequently the product with the conjugate of ⟨ψ_c,U_tψ_d⟩ has exponent in t of the form −|t|²+(overline(a)−overline(d))t+(c−b)overline(t), times k(a,b)overline(k(c,d)). The elementary complex Gaussian integral

    ∫_C exp(−|t|²+At+B overline(t)) dt = π exp(AB)

is valid for all complex A,B: expand the two linear exponentials, apply dominated convergence using Gaussian domination by exp(−|t|²+(|A|+|B|)|t|), and use polar coordinates to evaluate ∫ e^(−|t|²)t^m overline(t)^n dt=π m!1{m=n}. The resulting expression simplifies exactly to

    ∫_C ⟨ψ_a,U_tψ_b⟩ overline(⟨ψ_c,U_tψ_d⟩) dt
       = π k(a,c) k(d,b).

Expanding finite combinations proves for arbitrary a,b in finite coherent-state spans

    ∫_C |⟨a,U_t b⟩|² dt=π ||a||²||b||².

Apply to the four unit cross pairs a_i,b_j and sum to get (7). This is the standard coherent-state displacement orthogonality, derived explicitly here.

Combining (6) and (7),

    ∫_C |ρ₄(0,u,t,t+v)−ρ₂(0,u)ρ₂(0,v)| dt
       ≤ 4π^(−3) a(u)a(v).                                  (8)

In particular integration against h(u)h(v) gives an absolutely integrable four-point covariance kernel bounded in total variation by 4π^(−3)I_h², finite by compact support. This supplies the domination required after (5). No rate of off-diagonal mixing is used.

## 4. Strict positive variance for the source examples

By (2), its second term is nonnegative because h≥0 and factorial moment densities are nonnegative. Its first is exactly (2/π²) I_(h²). Its third is nonpositive and at least −(4/π³)I_h² by (8). This proves (3).

For support in a Borel D of finite area, Cauchy–Schwarz in the measure a(u)du gives I_h²≤I_(h²)∫_D a(u)du. On D equal to the unit disk,

    ∫_{|u|≤1} (1−e^(−|u|²)) du
       =2π∫₀¹ r(1−e^(−r²))dr=π/e.

Hence (4) follows, noting e>2 and I_(h²)>0 for any such nontrivial h. For the unit-edge-count score I_(h²)=π/e exactly. For the length score h(u)=|u|1{|u|≤1},

    I_(h²)=π∫₀¹ t(1−e^(−t))dt
          = π(2/e−1/2)>0.

Thus in both cases v_h is positive. For general connection disk radius r the same integration gives π(r²−1+e^(−r²)) as asserted.

Finally, the underlying point count N_V=P(V) has variance o(|V|) along V=LW. For completeness, for Ginibre

    Var N_V = π^(−1)|V| − π^(−2)∫ e^(−|u|²)|V∩(V−u)| du,

by the standard second factorial moment identity. The intersection ratio tends to one and is bounded by one, while ∫_C e^(−|u|²)du=π. Dominated convergence gives Var N_V/|V|→0. We already established Var Y_V/|V|→v_h finite, so |Cov(Y_V,N_V)|/|V|≤√[(Var Y_V/|V|)(Var N_V/|V|)]→0. Adding h(0)N_V or any fixed scalar multiple leaves the coefficient v_h unchanged. Our counterexample is therefore unaffected by the optional self-term convention in Eq. (3.10).

Since |LW|=L²|W| in dimension two, the two examples grow as v_h|W| L², not a finite positive multiple of L. In particular the basic missing hypothesis in the source illustration is the hyperuniform cancellation of the newly weighted random measure; it cannot be inferred from the original Ginibre process being hyperuniform. The result is entirely consistent with the conditional theorem (3.1).

## 5. Prior-art and scope record

[1] M. Krishnapur, D. Yogeshwaran, Stationary random measures: Covariance asymptotics, variance bounds and central limit theorems, arXiv:2411.08848v2 (August 2026), https://arxiv.org/pdf/2411.08848v2, §2.4 Ginibre intensity/kernel, Theorem 3.1(2), §3.2 Eq. (3.9)–(3.10) and immediately following example. The text directly links integrability of the local-score covariance to claimed surface-order asymptotics for both edge functionals. Our Eq. (4) is a candidate disproof of that specific illustrative conclusion for standard Ginibre. Their covariance theorem itself assumes cancellation and is not challenged.

[2] B. Błaszczyszyn, D. Yogeshwaran, J. E. Yukich, Limit theory for geometric statistics of point processes having fast decay of correlations, Ann. Probab. 47 (2019), general variance/CLT framework and rapidly clustering determinantal examples. This is [1, Ref. 7]. General results on existence of volume-normalized variance and asymptotic normality, including nonlinear geometric score functionals, are established prior. We do not claim them; the point here is nonvanishing at the exact unit-distance model (and an explicit lower bound).

[3] Classical determinantal factorial moment formula and Gaussian coherent-state/Weyl displacement orthogonality are established prior, not claimed as new. All identities actually used are derived explicitly in §§2–3; in particular no implicit assertion about positivity of all geometric functionals enters.

Conventional indexed searches on 25 December 2026 for “Ginibre random geometric graph edge count volume variance”, “Ginibre edge length hyperuniform”, and precise Krishnapur–Yogeshwaran edge-statistic terms produced the credited geometric-statistics framework and unrelated Poisson/network results, not an exact lower coefficient or correction of the cited unit-radius example. Direct WRS catalog access is not available through current search tool; priority remains provisional, no authoritative correction or external acceptance is claimed. Both source model and exact coefficient independently checked in two PASS audits. Supplemental direct WRS text gate found no exact match; BYY Theorem 2.5 p26 existence and conditional CLT explicitly credited.
