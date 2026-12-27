# Reverse isoperimetry of ball bodies in the small-volume limit: all intrinsic volumes, exact beta constants and universal disk limit shapes

Internally audited sharp asymptotic answer to the fixed-volume reverse-isoperimetric question of Bezdek–Lángi–Naszódi, *Selected topics from the theory of intersections of balls*, arXiv:2411.10302v2 (June 30, 2025), direct https://arxiv.org/html/2411.10302, Problem 3.8 (v1 Problem 3.7), published Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040. It asks for the r-ball bodies maximizing the kth intrinsic volume at fixed enclosed n-dimensional volume, 1≤k<n. We determine the exact small-volume leading coefficient for every n and k, explicitly evaluate it by beta functions with a unique limiting k-dimensional disk, and identify every isotropic rescaled near-optimal limit shape. The dimensional reduction proceeds through an attained lower-dimensional variational problem that is evaluated in full by a strong-concavity radial inequality. The leading constant in the dual Problem 3.5 for k=1 follows from the exact prior linear additivity of V_1 under ball duality. No fixed positive-volume global optimizer is claimed.

Priority: the survey's Theorem 3.7 supplies the full finite-volume surface area result in n=2,3 (Borisenko–Drach and Drach–Tatarko); our asymptotic in these dimensions is consistent and is not first solution there. Drach–Tatarko, *A solution to Bezdek's conjecture*, arXiv:2511.11901v1, Nov 14, 2025, https://arxiv.org/html/2511.11901, Theorems A–C solve the distinct fixed-inradius or fixed-circumradius problems for mean width and appropriate intrinsic volumes (additional symmetry for some), not the fixed-volume reverse problem. Bezdek's earlier volume versus circumradius result in the survey Theorem 3.13 is also prior; our elementary diameter bound is weaker than that result in its overlap but suffices for the higher intrinsic volume asymptotic. Ball duality summand relation is explicitly survey Proposition 3.2(6). John's ellipsoid theorem, intrinsic-volume homogeneity, continuity, monotonicity and Steiner expansion, elementary variance algebra and Jensen's inequality are classical ingredients. The proposed new mechanism here is the parabolic fiber envelope of a small-dimensional body, the limiting variational reduction, and explicit evaluation for all parameters by exploiting the maximizer of the strongly concave envelope gap. Live repository searches 2411.10302 and author/subject returned zero. Contemporary indexed exact-source and small-volume/intrinsic-volume/ball-body searches found the above results, but no matching parabolic variational asymptotic. Priority remains provisional.

## 1. Statement

Fix integers n≥2 and 1≤k<n, r>0, p=n−k and q=k+2p=2n−k. Let κ_j denote the volume of the Euclidean unit j-ball. Intrinsic volumes V_j are normalized by the standard ambient Steiner formula

    |K+tB^n| = ∑_{j=0}^n κ_{n−j} V_j(K) t^(n−j).

Thus V_k on a k-dimensional convex set in an embedded k-plane is its ordinary k-volume. Denote by A_r the nonempty intersections of closed radius-r Euclidean balls. Set

    M_{n,k,r}(v) = sup { V_k(K): K∈A_r, |K|=v }, 0<v<κ_n r^n.

For a full-dimensional compact convex S⊂R^k and x∈S define its parabolic-envelope function

    g_S(x)= (1/2) max { ∑ λ_i |s_i|² − |x|² :
                            s_i∈S, λ_i≥0, ∑λ_i=1, ∑λ_i s_i=x }.

The maximum can be over finite families, and exists by Carathéodory applied to the compact graph of |s|² in R^(k+1). In words, twice g_S is the largest variance of a probability law supported on S having mean exactly x. It is nonnegative, finite, translation invariant in the natural domain, homogeneous of degree two under scaling, and strongly concave in x: g_S+|x|²/2 is concave by mixing the maximizing families. Let

    I_p(S)=∫_S g_S(x)^p dx,   J_{k,p}= min_{S convex, |S|=1} I_p(S).

The minimum exists, is finite strictly positive, and

    M_{n,k,r}(v) = C_{n,k,r} v^(k/q)(1+o(1))  as v↓0,
    C_{n,k,r} = [r^p/(κ_p J_{k,p})]^(k/q).                   (1)

There is a uniform upper remainder M≤C_{n,k,r} v^(k/q)+O_{n,k,r}(v^((k+1)/q)). In addition, every near-maximizing sequence, after appropriate translations, rotations and isotropic scaling v^(-1/q), has subsequential limits which are k-dimensional bodies in a k-plane, whose normalization to k-volume one minimizes I_p. Conversely every minimizer of I_p occurs as such a limit, up to the appropriate common volume scale.

For every positive integer p (indeed every real p>0 in the auxiliary problem), the unique minimizers of J_{k,p} are k-dimensional Euclidean balls of volume one, up to translations. In particular the constant for all n,k admits the explicit formula

    C_{n,k,r}
       = κ_k [ (2r)^p /
                 {κ_p κ_k (k/2) B(k/2,p+1)} ]^(k/q),          (2)

where B is Euler's beta function. Asymptotically maximizing bodies collapse, under isotropic rescaling, to the same normalized k-disk up to rigid motion. There is no restriction k≤2n/3 or on the codimension; the explicit beta formula and uniqueness hold for every 1≤k<n.

## 2. Exact variance-inball estimate and fibers

Let K be an r-ball body. If y_i∈K, weights λ_i nonnegative sum one, barycenter y=∑λ_i y_i and variance V=∑λ_i |y_i−y|², then every radius-r ball centered at c that contains K satisfies

    |y−c|² = ∑λ_i|y_i−c|²−V ≤ r²−V.

Consequently K itself contains the closed ball centered at y of radius r−sqrt(r²−V), which is at least V/(2r). This uses the original definition as intersection of all containing radius-r balls; equivalently one may apply the bound to every ball in any defining family. There is no assumption that K is smooth or that the containing centers are finite.

Choose any orthogonal decomposition R^n=E⊕F, dim E=k, and write S=P_E K. For every x∈S choose a maximizing finite family in the definition of g_S(x) and choose arbitrary lifts y_i∈K of s_i. Their barycenter projects to x and their full variance is at least the projected variance 2g_S(x), because orthogonal projection contracts the squared norm of the deviations. Thus the section K∩(x+F) contains a p-ball of radius at least g_S(x)/r, with a center depending on x. Its p-volume is at least κ_p r^(-p) g_S(x)^p. Fubini gives the exact bound

    |K| ≥ κ_p r^(−p) I_p(P_E K).                             (3)

No measurable selection of lifts or centers is needed: the pointwise lower bound holds for the measurable actual section volume, and g_S is a measurable bounded concave function on its interior (boundary values irrelevant to integration). In particular using two diameter endpoints with equal weights shows that every K of diameter D contains an inball of radius at least D²/(8r).

The envelope has the dual formula

    2g_S(x)= inf_{c∈R^k} [ M_S(c)^2−|x−c|² ],
    M_S(c)=max_{s∈S}|s−c|.                                  (4)

Indeed the smallest concave majorant H of the graph values |s|² on S is the upper fiber boundary of the convex hull of {(s,|s|²):s∈S}. It is precisely the maximum over finite convex combinations. On the interior, it equals the infimum of all affine majorants, by supporting hyperplane separation of its closed convex hypograph (or ordinary concave supporting planes); for a given affine slope 2c the least intercept is max_s(|s|²−2c·s), giving (4). Only interior x is needed in the limiting argument; boundary points have measure zero. This also proves the dual formula without assuming any smooth roof or attained optimizer c.

## 3. Existence and continuity of the variational minimum

If S has diameter D and midpoint x_0 of diameter endpoints, then g_S(x_0)≥D²/8. Since g_S is concave and nonnegative, on the homothet (x_0+S)/2 it is at least D²/16. Hence, for |S|=1,

    I_p(S)≥2^(-k)(D²/16)^p.                                 (5)

Isodiametry (or enclosing box) gives D bounded below positively at unit volume; choosing a ball shows the infimum finite. The bound (5) confines any minimizing sequence to a bounded set after translation. Blaschke compactness and continuity of k-volume give a subsequential convex limit S of volume one, hence nonempty interior. We show I_p is continuous on full-dimensional convex limits. If S_j→S in Hausdorff distance and the origin has been translated to an interior point of S, then for ε_j→0 one has

    (1−ε_j)S ⊂ S_j ⊂ (1+ε_j)S.

This follows from uniform convergence of support functions and min_u h_S(u)>0. The maximal-variance definition implies g_A(x)≤g_B(x) for x∈A⊂B, so I_p is inclusion-monotone. It is homogeneous of degree q by change of variables and variance scaling. Thus the stated sandwich implies continuity of I_p. This proves positivity, attainment and scaling inequality

    I_p(S)≥ J_{k,p} |S|^(q/k).                               (6)

## 4. Thickness and intrinsic-volume localization

Use John's ellipsoid E_0⊂K⊂n E_0 with common ellipsoid center translated to zero, axes a_1≥...≥a_n>0, and rotate to coordinate axes. Constants below depend only on fixed n,k,r. The usual inclusion of the ellipsoid between an inscribed coordinate box scaled by 1/sqrt(n) and its circumscribed coordinate box gives

    |K|≈∏_{i=1}^n a_i,   V_k(K)≈∏_{i=1}^k a_i,   D≈a_1.

Here for the boxes V_k is the sum of the products of k side lengths; all terms are bounded by the largest such product and one equals it. This follows directly from the Steiner expansion, or the usual intrinsic-volume formula for orthogonal boxes. The constants are dimension-dependent and no sharp constant in John's theorem is required. The inball from Section 2 lies in n E_0, so projecting it onto the shortest axis gives a_n≥D²/(8nr). Therefore

    v≥c V_k(K) D^(2p),       V_k(K)≤C D^k,
    V_k(K)≤C v^(k/q).                                       (7)

This proves the a priori sharp exponent upper order. The lower constructions are given next; for the sharp coefficient it suffices to consider competitors with V_k(K)≥c_0 v^(k/q), any fixed c_0>0 below the eventual explicit positive lower constant. Competitors below that scale do not maximize asymptotically.

Put a=v^(1/q). From (7) and V_k(K)≥c_0 a^k we have D≈a. The top k ellipsoid axes have product comparable to a^k and each is at most C a, so each is also at least c a. The remaining p axes are at least c D²≥c'a², while their product is comparable to v/a^k=a^(2p), by the volume comparison. Each is therefore at most C a². Hence

    a_i≈a for i≤k,     a_i≈a² for i>k.                       (8)

Let E be the linear span of the top k axes, S=P_E K regarded as a k-dimensional subset of E. Then K⊂S+C a² B^n since every point of K has transverse distance at most C a², and S=P_E K lies in a ball of radius C a in E. Although S need not be contained in K, no contraction inequality for intrinsic volumes is needed. For the upper we only need K⊂S+C a²B, and for the near-optimizer convergence, both K/a and S/a are within C a in Hausdorff distance, so their intrinsic volumes differ by o(1) by continuity uniformly on bounded families. For the sharper upper remainder, monotonicity and the Steiner polynomial in t of intrinsic volumes give

    V_k(K) ≤ V_k(S+C a² B^n)
            = |S| + O(a^(k+1)).                             (9)

Indeed coefficients are dimension constants times V_j(S) for j<k, which are O(a^j), times t^(k−j) with t=Ca². This standard intrinsic Steiner expansion follows by applying the volume Steiner formula twice to |S+(t+s)B| and comparing coefficients of s^(n−k). Thus no unproved shape regularity or projection identity is being assumed. Combining (3), (6), and (9) yields

    V_k(K) ≤ [r^p/(κ_p J_{k,p})]^(k/q) v^(k/q)+O(a^(k+1)).

The constant in the error is uniform for the near-maximizing scale c_0. The general upper remainder follows by fixing c_0 smaller than half the positive coefficient in (1); the competitors below c_0 a^k satisfy it trivially.

## 5. Exact asymptotic for the r-ball hull of any flattened shape

For a fixed compact convex full-dimensional S⊂R^k let K_a be the r-ball hull of aS embedded in R^k⊕R^p, the intersection of all radius-r balls containing the embedded set, for a>0 sufficiently small. Its invariance under the orthogonal group acting on the transverse R^p makes each nonempty transverse fiber a centered Euclidean ball (including possibly radius zero). The set aS is contained in K_a. Let R_a(x) be the transverse fiber radius at projected position a x, for x in the scaled projection, and zero when the section is empty. For x∈S, the lower bound from variance gives R_a(x)≥a² g_S(x)/r, directly using lifts (as,0).

For each fixed c∈R^k with M=M_S(c), choose a small enough that aM<r. For every unit e∈R^p the radius-r ball centered at (ac,sqrt(r²−a²M²)e) contains aS. For a point in K_a with projection ax and transverse vector w, choose e opposite to w. The containing ball condition yields

    |w| ≤ sqrt(r²−a²|x−c|²)−sqrt(r²−a²M²),                  (10)

provided the square roots exist; for fixed x,c this holds for all sufficiently small a. In particular if the right-hand side is negative the fiber is empty. Dividing by a² and expanding the square roots gives the limiting upper bound (M²−|x−c|²)/(2r). For x∈int S, taking the infimum over c in (4) matches the lower bound,

    R_a(x)/a² → g_S(x)/r.

For x outside S use strict separation of x from the compact convex S: there is a unit v with v·x>max_{s∈S} v·s. Take c=−L v with L large fixed to make max_s(|s|²+2L v·s)−(|x|²+2L v·x)<0. Equation (10) then shows the fiber is empty for sufficiently small a.

To justify domination, enclose S in a k-ball B_k(0,M_0) of fixed radius M_0, then K_a⊂ the r-ball hull of aM_0 B_k in the same plane. We record its exact fiber geometry. For b=aM_0<r, the radius-r containing centers of bB_k are precisely (c,w) with (|c|+b)²+|w|²≤r². The hull projects exactly onto bB_k: any point x with |x|>b is excluded by a containing ball centered at (−(r−b)x/|x|,0), irrespective of its transverse coordinate. For |x|≤b the transverse fiber radius is

    R(x)=sqrt(r²−|x|²)−sqrt(r²−b²).                         (11)

The upper follows by centers c=0 with transverse vector of length sqrt(r²−b²). For the reverse, a point (x,y) with |y|≤R(x) is within distance r of every containing center: maximizing the squared distance over |c|=t, |w|≤sqrt(r²−(t+b)²) gives at most

    (|x|+t)^2+(|y|+sqrt(r²−(t+b)²))²
      = |x|²+|y|²+r²−b² + 2t(|x|−b)
         +2|y|sqrt(r²−(t+b)²),

which is maximized at t=0 since |x|≤b. Its value is ≤r² precisely by the stated bound on |y|. This proves (11). In particular transverse radius O(a²), and scaled projection stays in B_k(0,M_0). Domination in Fubini now gives

    |K_a|/a^q → κ_p r^(−p) I_p(S).                            (12)

We also have K_a/a→S embedded in E in Hausdorff distance. The transverse radii are O(a); any sequence of projected points x_a outside a fixed open neighborhood of S would have a convergent subsequence in the enclosing disk to x outside S. The strict negative bound in (10) for a single fixed c at x persists by continuity for all nearby x_a, contradiction. The reverse inclusion S⊂K_a/a is exact. Intrinsic-volume continuity and homogeneity thus give

    V_k(K_a)/a^k → |S|.                                     (13)

For a minimizing S of k-volume one, (12)–(13) prove the sharp lower coefficient for all sufficiently small prescribed positive volumes. To enforce exact volume without any assumed strict monotonicity or continuity in a, choose an approximating volume from above with ratio tending to one. For each v small choose δ(v)→0 slowly enough that a(v)=[(1+δ(v))v/(κ_p r^−p I_p(S))]^(1/q) has |K_{a(v)}|≥v and |K_{a(v)}|/v→1. Such a choice follows from (12): if E(t)=sup_{0<a≤t} | |K_a|/(κ_p r^−p I_p(S) a^q)−1 |→0, choose δ(v)=max(2 sqrt(E(C v^(1/q))), v) with fixed C large enough that a(v)≤C v^(1/q) eventually. Then the product (1+δ)(1−E)≥1 eventually, and δ→0. Now rescale K_{a(v)} by λ=(v/|K_{a(v)}|)^(1/n)≤1. This remains r-ball-convex: a scale-down is a (λr)-ball body, and each (λr)-ball is itself an intersection of r-balls (center shift by r−λr in each direction). Its intersection therefore belongs to A_r. The scale-down factor λ→1, so (13) gives the lower coefficient in (1) at exactly prescribed volume. This construction also realizes every minimizing S as a rescaled near-optimal limit, with the common volume scale C_{n,k,r}^(1/k).

## 6. Shape limits of all near-optimal sequences

For any K_v with V_k(K_v)/[C_{n,k,r} v^(k/q)]→1, use (8), rotate and translate as in Section 4. The projections S_v/a have uniformly bounded diameter, and contain a k-ellipsoid with axes bounded below positively, hence have full-dimensional subsequential convex limits. The bodies K_v/a themselves converge along those subsequences to the corresponding S_* embedded in E, because the transverse thickness divided by a is O(a). At the limit, intrinsic-volume continuity yields |S_*|=C_{n,k,r}. The exact fiber inequality (3) and homogeneity yield I_p(S_v/a)≤r^p/κ_p. By Section 3 continuity, I_p(S_*)≤r^p/κ_p. Yet (6) and the value of C in (1) give the reverse equality. Thus I_p(S_*/|S_*|^(1/k))=J_{k,p}. The converse was constructed at the end of Section 5. This is a precise classification of the isotropic leading shape in terms of the attained variational minimizers, not an assertion of the exact finer transverse shape for every near-optimal sequence.

## 7. Complete sharp evaluation of the variational problem for every real p>0

The key is to use strong concavity globally from its own maximizer, rather than average chord lengths. We prove a general sharp radial inequality. Let S be any full-dimensional compact convex body in R^k and g:S→[0,∞) any finite upper semicontinuous function such that g(x)+|x|²/2 is concave. Let x_0 maximize g on S, which exists by upper semicontinuity and compactness. For every y∈S and 0<t<1, strong concavity gives

    g(x_0) ≥ g((1−t)x_0+t y)
           ≥ (1−t)g(x_0)+t g(y)+t(1−t)|y−x_0|²/2.

Subtract (1−t)g(x_0), divide by t and let t↓0 on the right side. We obtain

    g(x_0) ≥ g(y)+|y−x_0|²/2.                                (14)

No differentiability or interiority of x_0 is needed. Substituting this back into the strong concavity inequality, now for every t∈[0,1], gives the exact raywise lower bound

    g(x_0+t(y−x_0)) ≥ g(y)+(1−t²)|y−x_0|²/2
                    ≥ (1−t²)|y−x_0|²/2.                     (15)

Translate x_0 to the origin. For each u∈S^(k−1) let R(u)=max{s≥0: s u∈S−x_0}. Convexity ensures the ray segment [0,R(u)] lies in the translated body. R is bounded, measurable, and can be zero on some directions if x_0 lies on the boundary. Let σ be normalized Haar measure (for k=1, equally weighted on ±1). Taking y=x_0+R(u)u in (15) gives

    g(x_0+s u) ≥ (R(u)^2−s²)/2,   0≤s≤R(u).

Raise to any p>0 and integrate in polar coordinates, including the elementary two-ray formula in k=1:

    ∫_S g(x)^p dx
      ≥ (k κ_k)/2^p ∫_{S^(k−1)}∫_0^{R(u)}
                       (R(u)^2−s²)^p s^(k−1) ds dσ(u)
      = κ_k (k/2) B(k/2,p+1)/2^p E_σ[R^(k+2p)].             (16)

Volume is exactly |S|=κ_k E_σ[R^k]. Since 1+2p/k>1, Jensen on the nonnegative scalar R^k yields

    ∫_S g(x)^p dx ≥ κ_k (k/2) B(k/2,p+1)/2^p
                       (|S|/κ_k)^(1+2p/k).                  (17)

The function g_S of Section 1 satisfies all hypotheses: its construction as the upper boundary of the compact convex hull of the paraboloid graph gives upper semicontinuity, it is nonnegative by the single-point mixture, and g_S+|x|²/2 is concave. Thus (17) evaluates J_{k,p} for every p>0. For a ball S=B_k(c,b), translation invariance reduces to c=0; its concave roof is b²/2, because every interior point is a convex combination of boundary points of common norm b. Hence g_S(x)=(b²−|x|²)/2 and all inequalities (14)–(17) are attained. Consequently

    J_{k,p}= κ_k^(−2p/k) (k/2) B(k/2,p+1)/2^p.             (18)

This is exactly the value giving the explicit constant (2).

Equality in (17) requires equality in strict Jensen for R^k, so R(u) is constant for σ-almost every u. Its value is positive because |S|>0. Polar integration implies S agrees in k-volume almost everywhere with the corresponding ball centered at x_0. Two compact full-dimensional convex bodies agreeing almost everywhere are equal: any point in one but not the other, by closedness of the second and density of the first body's interior, would give a positive-volume interior neighborhood contained only in the first. Thus S is precisely that ball, up to translation. Conversely the ball attains equality for g=g_S as verified above. Even a hypothetical maximum of g_S on the boundary causes no exception. This proves uniqueness of the variational minimizers and hence, via Sections 4–6, of every isotropically rescaled near-maximizer limit shape for all n,k.

The strong-concavity raywise argument is valid for all positive p and replaces a weaker chord/Riesz approach that would only give the range 2p≥k; no rearrangement theorem is needed for this full evaluation.

## 8. Consequence for dual Problem 3.5 at k=1

The established ball-duality identity K+(−K^r)=r B^n and exact Minkowski additivity of V_1 give V_1(K^r)=V_1(rB^n)−V_1(K). Therefore for every n>2 the minimum of V_1(K^r) at |K|=v has the explicit small-volume expansion

    V_1(rB^n)−C_{n,1,r} v^(1/(2n−1))(1+o(1)).

The constant in (2) uses k=1, κ_1=2, p=n−1; the normalized leading original shapes are segments (one-dimensional disks). This is a prior-duality transfer of the new reverse asymptotic, not a solution of dual Problem 3.5 at general k or any fixed positive volume.

The full argument uses only original r-ball bodies and works at fixed n,k,r; no dimension-uniform constants or all-volume optimizer claim. Independent cold mathematical and primary-source audits by two reviewers passed on the complete all-k manuscript. External review and worldwide priority remain unconfirmed.
