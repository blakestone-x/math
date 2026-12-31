# The exact even-field triangular almost-Kakeya minimum and the sharp odd-field second-order density

## Abstract

Bukh and Chao proved the sharp leading density of almost-Kakeya sets over finite fields and explicitly left the second-order gap between their lower bound and the standard construction over odd fields. We resolve the second-order gap for the full class of triangular maps, allowing completely arbitrary coordinate functions rather than polynomials. We determine the exact finite-field minimum in this class in every dimension over even fields, and in ambient dimension three over odd fields. The argument uses conditional fibre sizes, their exact averaged first moments and an integer-product inequality; the exact three-dimensional refinement tracks triple collisions of planar line families. The unrestricted second-order problem remains open.

## 1. Primary source and scope

B. Bukh and T.-W. Chao, *Sharp density bounds on the finite field Kakeya problem*, Discrete Analysis 2021:26, DOI 10.19086/da.30707, arXiv:2108.00074v2, https://arxiv.org/pdf/2108.00074v2 . Theorem 1 and its stronger almost-Kakeya version, Theorem 1′ in §3 (PDF p.3), state that every set containing a line in each direction (b,1) with b in F_q^{n−1} has size at least q^n/(2−1/q)^{n−1}. In §4 (PDF p.8) the authors compare, for odd q, the standard almost-Kakeya upper construction of size q((q+1)/2)^{n−1} with their general lower bound. The respective expansions at fixed n are

    2^{-(n−1)}q^n[1+(n−1)/q+O_n(q^{-2})],
    2^{-(n−1)}q^n[1+(n−1)/(2q)+O_n(q^{-2})].

They explicitly ask about closing this gap. The result below is a partial answer on a large structural class, not an answer for arbitrary almost-Kakeya sets.

For historical context, K. Slavov, *An algebraic geometry version of the Kakeya problem*, Finite Fields Appl. 37 (2016), 158–178, DOI 10.1016/j.ffa.2015.09.005, arXiv:1410.3701, proposes the image inequality q³/4−O(q^{5/2}) for (s,x,y)↦(s,sx+f(x,y),sy+g(x,y)), with fixed polynomials over a base finite field. Bukh–Chao already proves that conjecture, and more, since this image contains the designated complete line for every nonhorizontal direction. No new first-order bound, first resolution of Slavov's conjecture, or new quadratic upper construction is claimed.

## 2. Triangular maps

Fix an integer d≥1 and let F be a finite field of order q. For arbitrary functions

    f_i:F^i→F,  i=1,...,d,

define the triangular almost-Kakeya set

    K_f={(s,sx_1+f_1(x_1),...,sx_d+f_d(x_1,...,x_d)):
            s,x_1,...,x_d∈F} ⊆ F^{d+1}.

The terminology uses triangularity only of the offsets f_i; the scalar s is common to all coordinates. For each fixed x, varying s gives an entire line of direction (1,x), so after coordinate reordering these sets are precisely a subclass of the almost-Kakeya sets in the primary source. We impose no regularity, polynomial degree bound or common base field. One can also allow a common invertible linear change of the x and target coordinates (a change of basis putting the offset map into triangular form), since that preserves the cardinality of this image.

**Theorem 1.** Let m=floor(d/q) and θ=d/q−m. For every such map and every prime power q,

    |K_f| ≥ 2^{-d}q^{d+1} 2^m(1+θ) ≥ 2^{-d}q^{d+1}(1+d/q).     (1)

For even q the first bound is attained for every d; it is the exact minimum.

For odd q and every fixed d, the minimum over this structural class consequently has the sharp expansion

    min_f |K_f| = 2^{-d}q^{d+1}(1+d/q+O_d(q^{-2})).        (2)

In particular the Bukh–Chao second-order gap is closed for arbitrary triangular maps, with the same second-order coefficient d as the standard odd-characteristic construction. This does not assert (1) for nontriangular maps.

### 2.1. A conditional fibre weighting

For fixed s and an input prefix x_{<i}=(x_1,...,x_{i−1}), consider the map

    H_{s,x_{<i}}(u)=su+f_i(x_{<i},u),   u∈F.

For an input x, let a_i(s,x) be the size of the fibre of this map containing x_i. Thus a_i is an integer between 1 and q and depends only on s and x_1,...,x_i.

For any fixed output (s,z_1,...,z_d), consider its preimages organised as a rooted tree of compatible input prefixes. At a prefix of depth i−1, the number of possible children consistent with z_i is either zero or exactly the quantity a_i attached to each of those children; the number is the fibre size of H_{s,x_{<i}} over z_i. Give the root weight 1 and each child a fraction 1/a_i of its parent's weight. Whenever there are children their weights sum to their parent's weight; when there are none the weight is lost. Consequently the sum of weights of preimages at depth d is at most 1. It follows, by summing separately over outputs, that

    |K_f| ≥ Σ_{s,x} ∏_{i=1}^d 1/a_i(s,x)
          = q^{d+1} E ∏_{i=1}^d a_i^{-1},               (3)

where the expectation is over independent uniform s,x_1,...,x_d. This argument allows distinct prefixes to produce the same output and does not assume injectivity of intermediate coordinates.

For each fixed prefix x_{<i}, summing a_i over s and x_i counts ordered pairs u,v having H_{s,x_{<i}}(u)=H_{s,x_{<i}}(v). Diagonal pairs u=v occur for all q choices of s. Each ordered pair u≠v satisfies this equality for exactly one s, since (u−v)s=f_i(x_{<i},v)−f_i(x_{<i},u) specifies s uniquely in the field. Therefore

    Σ_{s,u} a_i(s,x_{<i},u) = q²+q(q−1),
    E a_i=2−1/q.                                        (4)

For comparison, joint convexity of ∏a_i^{-1} gives Bukh–Chao's weaker 1/(2−1/q)^d bound in this special class directly. The integer nature of the fibres improves the next term.

### 2.2. Integer-product inequality and exact even-field attainment

For arbitrary positive integers a_1,...,a_d,

    ∏_{i=1}^d (2/a_i) ≥ 1+Σ_{i=1}^d(2−a_i).             (5)

To see this, put m=Σa_i. If m≥2d+1 the right side is nonpositive. Otherwise d≤m≤2d and put r=2d−m. Among positive integer tuples of that fixed sum, the product ∏a_i is maximized by a tuple whose entries differ by at most one: replacing a,b with a+1,b−1 when b≥a+2 strictly increases their product. The balanced tuple has exactly r ones and d−r twos. Thus ∏(2/a_i)≥2^r≥1+r, proving (5) in all cases.

For the sharper statement, each positive integer a satisfies a≤2^{a−1}, with equality exactly at a=1,2 (by induction from a=2 and strictness at a=3). Hence

    ∏(2/a_i) ≥ 2^R,  R=Σ_i(2−a_i) ∈ ℤ.

The piecewise linear interpolation J of the function r↦2^r at all integer r is convex: its consecutive slopes are 2^r, strictly increasing. By (4), E R=d/q, and by Jensen's inequality,

    E ∏(2/a_i) ≥ E J(R) ≥ J(d/q)=2^m(1+θ).

The weaker lower 1+d/q follows directly from (5), proving both inequalities in (1). If the first inequality in (1) is an equality, the preceding inequalities force each a_i∈{1,2} at every input and R∈{m,m+1} at every input (only m if θ=0), since strict slope changes make the supporting linear segment of J have exactly these contact integers, or only m at an integral mean using any supporting slope strictly between adjacent slopes. Also, equality in (3) requires full weight 1 at every nonempty output fibre tree. These are necessary conditions, not a classification of all functions achieving equality.

If q is even, choose elements c_1,...,c_d∈F with multiplicities as balanced as possible: each field element occurs m or m+1 times, with exactly d−qm elements occurring m+1 times. Use the separable functions f_i(x_≤i)=x_i²+c_i x_i. For fixed s, let r_s=#{i:c_i=s}. Then u↦u²+(s+c_i)u is an additive map, bijective when c_i=s (the square map), and otherwise has kernel of size 2, since u(u+s+c_i)=0 has precisely two distinct roots. Its image size is respectively q or q/2. The fixed-s product image consequently has size q^d2^{−d}2^{r_s}. Summing over slopes and using their balanced multiplicities gives exactly q^{d+1}2^{−d}2^m(1+θ). Thus the first lower bound in (1) is sharp for all d and all even q, without any bound on d relative to q. This is an exact minimum among triangular offset maps. The shifted-square upper construction and block balancing are explicit antecedents in the recent Munim Technologies manuscript, *Kakeya sets over small finite fields*, https://github.com/munimtechnologies/kakeya-small-fields , §§3–4 and §8. The exact cardinality lower bound is the contribution here.

For odd q take the standard separable offsets f_i(x_≤i)=x_i². For every s, completing the square transforms u²+su into a translate of the squares in F, whose image has size b=(q+1)/2. Thus |K_f|=q b^d. Its expansion proves (2). The standard upper construction is credited to the literature as reported directly by Bukh–Chao §4.

## 3. Exact odd-field minimum in dimension three

Assume now that q is odd and d=2. Write b=(q+1)/2 and p_0=(q−1)/2.

**Theorem 2.** For every choice of f_1:F→F and f_2:F²→F,

    |K_f| ≥ q b²,                                        (6)

with equality for f_1(x)=x² and f_2(x,y)=y². Thus q((q+1)/2)^2 is the exact minimum among triangular almost-Kakeya sets in F³ over every odd field.

### 3.1. Weighted planar collision lemma

Let g:F→F be any function; for every s∈F write M_s=|{su+g(u): u∈F}|. For each nonempty fibre of u↦su+g(u) write its size as r. Define

    P_s=Σ_fibres binom(r,2),    E_s=Σ_fibres binom(r−1,2),
    D_s=b−M_s.

Pair counting, as above but using unordered distinct input pairs, gives

    Σ_s P_s=binom(q,2)=q p_0.

For each s the identity binom(r,2)−binom(r−1,2)=r−1 and Σr=q yield

    M_s=q−P_s+E_s,    P_s−p_0 = D_s+E_s.               (7)

If D_s>0, its integrality and the inequalities

    E_s ≥ Σ_fibres (r−2)_+ ≥ q−2M_s = 2D_s−1 ≥ D_s

hold. The first uses binom(r−1,2)≥r−2 for r≥3 and zero for smaller r. Hence on such slopes the collision surplus P_s−p_0 is at least 2D_s. Since total surplus and deficit of P_s−p_0 balance, and any negative P_s−p_0 has magnitude at most (−D_s)_+ by (7), we conclude

    Σ_s (−D_s)_+ ≥ 2 Σ_s (D_s)_+.                       (8)

Let w_s∈[0,1] be arbitrary weights. Since M_s≤q, we have (−D_s)_+≤p_0. Using (8),

    Σ_s w_s D_s
      ≤ Σ_s (D_s)_+ − (1/2)Σ_s (−D_s)_+
            + Σ_{s:w_s<1/2}(1/2−w_s)(−D_s)_+
      ≤ p_0 Σ_{s:w_s<1/2}(1/2−w_s).

Equivalently,

    Σ_s w_s M_s ≥ b Σ_s w_s
             −p_0 Σ_{s:w_s<1/2}(1/2−w_s).             (9)

This bound holds for every function g and every weight assignment; no independence between the weights and g is necessary.

### 3.2. Applying the weighted lemma to triangular fibres

Write H_s(x)=sx+f_1(x), and a(s,x) for the size of its fibre containing x. Let w_s(x)=1/a(s,x). For each fixed x, apply (9) to g_x(y)=f_2(x,y), with precisely these possibly nonuniform weights. Write M_s(x) for the image size of y↦sy+f_2(x,y).

For fixed (s,z_1), the second-coordinate outputs attainable in K_f are the union of the images for all x with H_s(x)=z_1. If this fibre has size a, their union has size at least the average of the a image sizes. Thus

    |K_f| ≥ Σ_{s,x} w_s(x) M_s(x)
          ≥ b Σ_{s,x} w_s(x)
             −p_0 Σ_{s,x:w_s(x)<1/2}(1/2−w_s(x)).      (10)

Let E_s^(1) be the first-map excess as in §3.1, and put E^(1)=Σ_s E_s^(1). For each first fibre of size a, Σ_{x in fibre}w_s(x)=1, so by (7) and total pair counting,

    Σ_{s,x} w_s(x) = Σ_s |H_s(F)| = q b+E^(1).

The exceptional weight loss in (10) is exactly

    Σ_s Σ_{first fibres a≥3} (a/2−1)
       = (1/2)Σ_s Σ_{a≥3}(a−2)
       ≤ E^(1)/2,

using binom(a−1,2)≥a−2. Therefore

    |K_f| ≥ b(qb+E^(1))−(p_0/2)E^(1)
          = qb²+(b−p_0/2)E^(1) ≥ qb².

Here b−p_0/2=(q+3)/4>0. The square construction attains the bound, proving (6). As a necessary condition for equality, E^(1)=0. In particular, all first-map fibres have sizes at most two; since q is odd and total pair counting is exact, each s then has precisely p_0 double fibres and one singleton. No full classification of the equality functions f_1,f_2 is asserted.

## 4. Scope, prior, and limitations

The leading Bukh–Chao result already applies to ALL almost-Kakeya sets, even those not triangular or polynomial; our conditional weighting is only a new way of addressing their second-order question in the triangular class. The exact three-dimensional result (6) is likewise only for this structural class. For even q, the balanced shifted-square construction above attains the exact stronger bound in every dimension. No unrestricted second-order result, exact odd-field minimum in higher dimensions, or uniqueness of the triangular extremizers is claimed.

Bukh–Chao arXiv:2108.00074v2 §3 Theorem 1′ and §4 provide the general almost-Kakeya leading bound and the explicit odd-field second-order question. Slavov arXiv:1410.3701 provides the earlier polynomial image conjecture, already resolved by Bukh–Chao. The recent Munim Technologies manuscript, https://github.com/munimtechnologies/kakeya-small-fields , §§3–4 and §8, develops shifted-square block balancing, one-coordinate pair counting, and entropy-product/quotient bounds. These constructions and methods are antecedents; the exact cardinality minimum for arbitrary triangular offsets in even fields and the odd-field lower refinements are the distinct results here.
