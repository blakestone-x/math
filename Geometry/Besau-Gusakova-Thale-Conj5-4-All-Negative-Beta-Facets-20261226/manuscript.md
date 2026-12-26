# Block-beta polytopes: full negative-parameter facet and all-face orders via elementary weighted economic cap covering

Independently internally audited theorem, 26 Dec 2026. Three independent exact mathematical audits passed on frozen proof SHA256 93b26f22004976599bd381f2d9c02adf77092cf3ceb487b0fab9c120c5d10106. Separate extension of exact block-beta vertex/wet-part proof 18136B SHA7a2bd67551380967a1bb422e0d0fbadb57411dd46950925d7c872e96f00fe09d; that paper's previously excluded negative-β high-dimensional facet case is addressed here by a different method. No first-priority/external review claims.

## 1. Statement, source, notation

Besau–Gusakova–Thäle *Random polytopes in convex bodies: Bridging the gap between extremal containers*, arXiv:2411.19163v1, §5 Conjecture 5.4 (https://arxiv.org/html/2411.19163v1): extend facet result Theorem1.1 and Corollary1.2 to all β_i∈(−1,∞). Section5 lines1040–1044 identifies unbounded beta density in negative range as current obstacle. The distinct Conj5.2 asks expected all face orders using facet order; companion vertex estimate already settles that in β≥0 but did not claim negative-β facets. This note supplies the missing facet upper bound for all β>-1, using a packing argument rather than weighted section-density estimates.

K=∏_{i=1}^m B_2^{d_i}, d_i≥1, d=Σd_i≥2. μ product probability measure whose i-th independent block density is proportional to (1−||y_i||²)^{β_i}, β_i>-1. P_n hull of n iid points from μ. Write
 a_i=β_i+(d_i+1)/2, δ_i(x)=1−||x_i||, T(x)=∏δ_i(x)^{a_i},
 r_i=(β_i+1)/a_i∈(0,1], r=min r_i, q=# {i:r_i=r}.
All constants depend only on fixed parameters. Companion proof establishes
 F(t):=μ{T≤t}≍t^r(log(1/t))^{q−1} as t↓0,
 E f_0(P_n)≍g(n):=n^{1−r}(log n)^{q−1}.
It also establishes Efron weighted missed mass and ordinary Lebesgue missing-volume orders, all β>-1, by direct local enclosure. Those estimates are used here as proved inputs; no duplication counted.

**Theorem.** For every β_i>-1 and every j=0,...,d−1,
    E f_j(P_n)≍n^{1−r}(log n)^{q−1}.
In particular the negative-parameter facet assertion of Conjecture5.4 holds in all fixed dimensions, and Conjecture5.2 all face comparability extends to full density range. This does not identify exact leading constants, variance or CLT, any singular law at endpoint β=−1, or asymptotics with dimension varying. Poissonization order transfers directly as in companion (source Conj5.7); no separate novelty.

## 2. Product cap dimensions and a canonical interior center

Any nonempty cap of K can be described by block directions u_i unit, nonnegative weights w_i=||u^{(i)}|| where at least one w_i>0, and height h≥0:
    C={y∈K : Σ_i w_i D_i(y_i)≤h}, D_i(y_i)=1−⟨u_i,y_i⟩.
Here choose arbitrary u_i for w_i=0; normal normalization immaterial. Height h measured from support plane in normal direction. Each D_i∈[0,2]. At h=0 cap mass0, and no sample from absolutely continuous μ lies on supporting boundary of K. We consider h>0, including any cap covering all K, though such cap cannot be empty of samples.

Define d_i^cap = min(h/w_i,1) with convention =1 for w_i=0 (to avoid confusing dimension, denote this number b_i from now on). Source Lemma3.2 and companion block projection computation give, also directly by product bounds,
    μ(C)≍∏ b_i^{a_i}.
Indeed C⊂∏{D_i≤h/w_i}, while ∏{D_i≤min(h/(m w_i),2)}⊂C (zero weight imposes none), and single-block marginal cap heights have mass comparable min(height,1)^{a_i}; replacing height h with h/m alters constants only. This argument uses no unbounded density upper pointwise at boundary.

Choose an associated center x with
    δ_i=min(h/(4m w_i),1/2), x_i=(1−δ_i)u_i
for w_i>0, and δ_i=1/2 when w_i=0. Thus all δ_i∈(0,1/2], each comparable b_i (constants depend only on m), T(x)≍μ(C), and
    Σ_i w_i δ_i ≤ h/4.                                           (1)
Let A_i(x)=δ_i u_i u_i^T + √δ_i(I−u_i u_i^T), positive symmetric radial/tangential stretch. (1D tangent subspace zero.) A_x direct sum across blocks.

**Cap inclusion.** There is fixed L>0 such that
    C ⊂ x + A_x closed B_2^d(0,L).                               (2)
Indeed D_i(y_i)≤min(h/w_i,2)≤4m δ_i for w_i>0; if zero weight D_i≤2=4δ_i. Relative radial coordinate of y_i−x_i is 1−D_i(y_i)−(1−δ_i)=δ_i−D_i(y_i), so scaled abs ≤1+4m. Tangential norm squared ≤1−⟨u_i,y_i⟩²=2D_i−D_i²≤2D_i≤8mδ_i. Hence |A_i(x)^−1(y_i−x_i)|≤sqrt((1+4m)^2+8m), and sum squared over m gives constant L.

Conversely any point of K∩(x+A_x B(0,η)) for η≤1 has D_i≤(1+η)δ_i, so total≤2Σ w_iδ_i≤h/2<h. This is strict cap interior containment:
    K∩(x+A_x B(0,1))⊂{Σ_i w_iD_i<h}.                           (3)
The margin allows packing representatives whose ellipsoids intersect those of x.

## 3. Tiny ellipsoid geometry and overlap comparison

Let centers x in interior with all δ_i(x)≤1/2. Define original radial axes u_i=x_i/||x_i|| (well-defined since radius≥1/2), and A_x as above. Fix ε>0 sufficiently small, to be chosen at end of overlap bound; always ε≤1/8. Tiny ellipsoid
    E_x=x+A_x B_2^d(0,ε).
For z∈E_x, in each block z_i=x_i+δ_i α u_i+√δ_i b with |α|,||b||≤ε, b⊥u_i. Exact identity
    1−||z_i||²=δ_i[(2−δ_i)−2(1−δ_i)α−δ_iα²−||b||²].
Bracket lies between absolute c,C>0 uniformly for 0<δ_i≤1/2 and ε≤1/8, e.g. 1/2 and 3 suffice. Thus E_x⊂int K and
    c_0 δ_i(x) ≤ δ_i(z) ≤ C_0 δ_i(x)                              (4)
with c_0=1/4,C_0=3 safe, because δ_i(z)=(1−||z_i||²)/(1+||z_i||) and denominator ∈[1,2]. Consequently T(z)≍T(x), density block factors ≍δ_i(x)^β_i even for negative β, and det A_x=∏δ_i(x)^{(d_i+1)/2}. Integrating over full tiny ball of fixed volume yields
    c_ε T(x) ≤ μ(E_x) ≤ C_ε T(x).                               (5)
These constants may depend on ε and model but independent x, shell, cap.

For any fixed a>0, not necessarily small, the enlarged ellipsoid F_x(a)=(x+A_x closed B(0,a))∩K has mass
    μ(F_x(a)) ≤ C_a T(x).                                       (6)
Indeed its block points satisfy D_i(y_i)≤(1+a)δ_i(x) in radial direction u_i, so bound by product cap mass. This remains true if (1+a)δ_i>2 (cap then whole ball), since such δ_i≥2/(1+a) allows constant factor. No need to bound density pointwise on enlarged ellipsoid.

**Overlap lemma.** There exists C_1<∞ uniform over all such centers and all ε∈(0,1/8] with E_x∩E_y≠∅, such that
    ||A_x^-1 A_y||_op, ||A_y^-1 A_x||_op ≤ C_1,
    ||A_x^-1(y−x)||, ||A_y^-1(x−y)|| ≤ (1+C_1)ε.                 (7)
Proof. Let z∈E_x∩E_y. By (4) in each block, δ_i(y)/δ_i(x)∈[1/K_0,K_0] for K_0=C_0/c_0=12. Write δ=δ_i(x), δ'=δ_i(y), u=x_i/||x_i||, v=y_i/||y_i||. Since ||A_i(x)||_op=√δ and ||A_i(y)||_op=√δ', intersection gives ||x_i−y_i||≤ε(√δ+√δ')≤(1+√K_0)ε√δ. Both center radii≥1/2, so normalized directions satisfy ||u−v||≤4||x_i−y_i||≤C_2 ε√δ. The Lipschitz bound follows by adding/subtracting x_i/||y_i|| and reverse triangle norm estimate; use min radii≥1/2.

For any unit vector w in this block, radial component of A_i(y)w along u has magnitude
 |⟨u,A_i(y)w⟩| ≤ δ' + √δ' ||(I−vv^T)u||
                 ≤ K_0 δ + √(K_0δ) ||u−v||
                 ≤ (K_0+ C_2√K_0/8) δ.
Tangential norm ≤||A_i(y)w||≤√δ'≤√K_0√δ. After applying A_i(x)^−1 the normalized radial/tangent norms are bounded by fixed constants, yielding uniform op bound. Symmetry gives reverse; block direct sum uses max block bound. For intersection z=x+A_x p=y+A_y q with ||p||,||q||<ε, A_x^-1(y−x)=p−A_x^-1 A_y q and reverse gives second estimate. This includes d_i=1, where tangent projections vanish. Thus (7) holds.

In particular
    E_y ⊂ x+A_x B(0,(1+2C_1)ε),
    x+A_x closed B(0,L) ⊂ y+A_y closed B(0,L'),                (8)
with L'=(1+C_1)ε+C_1 L (increase to fixed value independent ε≤1/8 if desired). Choose ε sufficiently small that (1+2C_1)ε≤1/2, possible since C_1 uniform for all ε≤1/8. Fix this ε permanently. Equations (3),(8) imply: for any cap with associated center x and any y whose tiny ellipsoid intersects E_x, E_y lies strictly inside that cap; cap lies in F_y(L'). This is the robust covering property required for empty-cap counting.

## 4. Dyadic packing and deterministic economic cover

For j=0,1,2,... let t_j=2^−j and center shell
    S_j={x∈int K : all δ_i(x)≤1/2, t_j/2 < T(x) ≤ t_j}.
Every cap center from §2 belongs to a shell. In each shell choose a maximal pairwise disjoint family of tiny open ellipsoids E_y with centers y∈S_j; call its center set Y_j (empty if shell empty). Such finite maximal family exists by greedy selection: each E_y has mass≥c_ε t_j/2 by (5), so no more than 2/(c_ε t_j) disjoint sets; continue until no further disjoint candidate, at most that finite number. The choices depend deterministically on K and μ (not samples); no measurable selection over random data needed. Maximality gives E_x intersecting some E_y for every x∈S_j, including candidate already chosen.

By (4), every z∈E_y has T(z)≤C_3 T(y)≤C_3 t_j, fixed C_3. Disjointness and mass lower bound give
    |Y_j| ≤ C μ{T≤C_3 t_j}/t_j
          ≤ C' t_j^{r−1}(1+log(1/t_j))^{q−1}.                  (9)
The last step uses companion F(t) order near0, and extends across finitely many coarser shells by enlarging constant (for C_3 t_j≥1 measure≤1). The family is countable union of finite shell packings.

For any cap C with h>0, take associated x and shell S_j, choose y∈Y_j intersecting E_x. From §3:
    E_y ⊂ strict interior of C,     C ⊂ F_y(L'),
    μ(E_y)≥c t_j,                 μ(F_y(L'))≤C t_j.            (10)
The mass lower uses (5), upper (6). Thus every cap is bracketed by two deterministic sets associated to a representative, with count of representatives controlled by wet mass. This is a direct product-beta weighted economic cap cover; classical Macbeath/economic cap methodology credited, but no general weighted theorem invoked. Crucially the mass estimates use beta cap probabilities and uniform local anisotropic density, and remain valid for negative β even if density blows up at the boundary. The enlarged set need not itself be a cap, which is irrelevant to counting.

## 5. Expected facets upper bound via empty caps and occupancy

For n≥d+1, P_n full-dimensional simplicial a.s. by absolute continuity. Each facet has exactly d sampled vertices, and there is a supporting hyperplane through them whose outward open side contains no sample point. Its corresponding closed cap C of K intersects that hyperplane at the facet vertices and has h>0 a.s. (samples interior). Use cover (10). No sample point lies in E_y, since E_y strictly inside the empty side (strict margin proved). All d facet vertices belong to F_y(L'). Therefore, writing I for a d-element subset of sample indices, each facet contributes to at least one pair (y,I) with y in countable shell-family, every point with index in I lying in F_y(L'), and every point with index outside I avoiding E_y. We drop the additional requirement that chosen d points also avoid E_y; this only increases count. Distinct facets correspond distinct index sets a.s., so deterministic inequality
    f_{d−1}(P_n) ≤ Σ_{j≥0} Σ_{y∈Y_j} Σ_{I⊂[n], |I|=d}
          1{ X_i∈F_y(L') all i∈I; X_i∉E_y all i∉I }.
No need to canonically assign cap to representative, because every facet counted at least once. Countable sums permit Tonelli. The event factors over disjoint sample indices by independence (F_y, E_y fixed; possible overlap between them irrelevant). Its probability exactly μ(F_y)^d (1−μ(E_y))^(n−d). By (10) upper ≤(C t_j)^d exp(−c(n−d)t_j), using 1−u≤e^−u. Thus for n≥2d,
    E f_{d−1}(P_n) ≤ C n^d Σ_{j≥0} t_j^{d+r−1}(1+log(1/t_j))^{q−1} e^(−c' n t_j). (11)

For α=d+r−1>0, dyadic sum on right ≤C n^−α(1+log n)^{q−1}. To verify choose J=ceil(log₂ n), so t_J∈(1/(2n),1/n]. For j=J+l (l≥0), t_j≤n^-1 2^-l, logfactor≤C(1+log n)^{q−1}(1+l)^{q−1}; omit exponential and sum convergent ∑2^(-α l)(1+l)^{q−1}. For j=J−l (1≤l≤J), t_j≤n^-1 2^l, n t_j>2^{l−1}, logfactor≤C(1+log n)^{q−1}; sum ∑2^(α l)e^(−c'2^{l−1}) finite. Therefore (11) gives
    E f_{d−1}(P_n) ≤ C n^{1−r}(log n)^{q−1}=Cg(n).
This is the missing uniform negative-β facet bound.

The matching lower for every j from companion vertex theorem: each simplicial j-face has j+1 vertices, each vertex belongs to at least one j-face, so f_j≥f_0/(j+1); upper f_j≤binom(d,j+1)f_{d−1} by j-face contained in some simplex facet. Expected f0≍g(n), hence all face numbers now have matching order for every β_i>-1. Source Conj5.4 in full (its Theorem1.1 facet and Corollary1.2 conclusions), and Conj5.2 all-parameter extension. In dimension1 blocks all yield r_i=1 etc, no singularity exception. Ordinary missing-volume and weighted mass already proven separately. Constants may diverge with parameters tending to endpoints, not claimed uniform.

## 6. Prior and audit scope

Primary source arXiv2411.19163v1 §3 Lemma3.2 already provides weighted product cap content bounds (we derive needed simple projection/product version), §5 Conj5.4 explicitly negative beta facet extension. Classical economic cap covering of Bárány–Larman, *Convex bodies, economic cap coverings, random polytopes*, Mathematika 35 (1988) 274–291, cited by source, motivates general packing methods. We do not claim original cap-cover concept. New candidate specific use of tiny radial/tangent ellipsoid packings across product-depth shells, strict cap-center margin and weighted occupancy bound gives matching expected facet order without weighted slice density. Companion prior screening source-ID and conventional searches found no equivalent block-beta result; updated exact negative-beta searches required. No denied archive bypass. No novelty assurance or exact constant. Three independent exact audits verified overlap geometry and cap-center margin, dyadic shell packing, and expected indicator combinatorics. Conventional negative-beta source searches found no matching result; priority remains provisional.

The companion vertex lower, wet-depth and missing-volume results are available in the adjacent Conjecture 5.2 packet. Together they establish the entire stated all-beta order theorem without assuming the source facet theorem. The independent audit also gives a short standalone depth/vertex-lower derivation.
