# Exact eventual arity threshold for smallest enclosing-ball volume to be an n-distance

Mathematical manuscript, 26 December 2026. Two independently assigned cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 6f1a2838c2723e1372e4fed8cd129986d42e03a77c30f1ced6730f17b26d5c9a.

## 1. Source and exact prior scope

G. Kiss and J.-L. Marichal, *Nonstandard n-distances based on certain geometric constructions*, arXiv:2110.06807v2, published Beiträge Algebra Geom. 64 (2023), https://arxiv.org/pdf/2110.06807v2, §6 final bullet, asks whether for q≥2 and n≥3−2^{1−q} the q-dimensional volume of the smallest Euclidean enclosing ball of n points in R^q defines an n-distance, with best simplex constant (n−2+2^{1−q})^{-1}. For clarity an n-distance here is symmetric, nonnegative, vanishes precisely on constant tuples, and satisfies the simplex inequality D(x_1,...,x_n)≤Σ_i D(x_1,...,x_{i−1},z,x_{i+1},...,x_n) for all tuples and z. The other axioms are automatic for enclosing-ball volume, so only this inequality is at issue. The source formula and n-distance property are already disproved in the high-dimensional regime.

Prior explicitly credited: Z. He, *Smallest enclosing ball volume: dimension-dependent counterexamples and the sharp three-point simplex constant*, WRS-P003541, 5 December 2026, as indexed at https://worldresearchstate.com/research/browse/2026-12/170/ . The prior exact title and identifier are directly confirmed from this listing; its underlying full manuscript was not accessible on the direct version link in the current session. Hence no claim of first counterexample, first sharp n=3 constant, or exhaustive priority. The present distinct target is an exact eventual **all-arity transition** at a growing threshold, and the exact coefficient in growing and subcritical arity ranges, not the known fixed n=3 question. Direct source-ID live repo search had only the December24 separate MST simplex coefficient paper, which also credits the above WRS prior and separate line-count and enclosing-ball radius work. Conventional exact topic and source searches found no explicit all-arity threshold result; the full WRS comparison remains unavailable, and priority is conditional. Do not count this as a second first solution of the source conjecture.

## 2. The theorem

For integer q≥2 and n≥2, let R(x_1,...,x_n) denote the radius of the smallest Euclidean ball. Let K_{q,n} denote the optimal unrestricted ratio
R(x_1,...,x_n)^q / Σ_{i=1}^n R(x_1,...,x_{i−1},z,x_{i+1},...,x_n)^q
over nonconstant tuples and arbitrary common replacement z. Multiplying by the q-dimensional unit ball volume cancels. This ratio is allowed to exceed one when volume fails to be an n-distance.

Define for real u>2
B_q(u)=u(1−1/(u−1)^2)^{q/2},
and define the integer
N_q=min{n≥3:B_q(n)≥1}.

For every sufficiently large q, enclosing-ball volume on R^q is an n-distance **if and only if n≥N_q**, across every integer n≥2 without upper restriction in n. Moreover
N_q ∼ sqrt(q/log q).
For every fixed C>1, for all sufficiently large q (depending on C) and every integer 3≤n≤C sqrt(q/log q),
K_{q,n}=1/B_q(n),
attained by the regular (n−1)-simplex and replacement at its circumcenter. This includes the exact transition and all subcritical arities ≥3. No uniqueness classification is asserted, and no exact ratio is asserted beyond this range. The threshold nevertheless applies to all larger n.

## 3. Universal lower bound from support weights

Normalize a nonconstant tuple by translating its minimal enclosing-ball center to zero and dividing by its radius R>0. All normalized sites have norm at most one and the radius is one. There are weights w_i≥0 with sum one such that w_i>0 implies |x_i|=1 and Σ_i w_i x_i=0. Indeed, zero must belong to the convex hull of the points on the unit sphere: otherwise the finite hull is strictly separated from zero, and moving the center a sufficiently small distance toward that separating direction strictly decreases the maximum distance to the sphere points while the finitely many interior points retain slack, contradicting minimality. Choose convex-combination weights, permitting zero weights and duplicate labels. Each w_i≤1/2, since w_i|x_i|=|Σ_{j≠i}w_j x_j|≤1−w_i whenever w_i>0.

Write R_i for the radius of the normalized tuple with label i replaced by any point z. The remaining original labels are always contained in its enclosing ball, independently of z. Their support weights can be normalized by 1−w_i>0. The weighted mean of these remaining labels is −w_i x_i/(1−w_i), with unit squared norm on every label with positive retained weight. For any candidate center c_i of their enclosing ball, the weighted mean of squared distances to c_i is at least their weighted variance, by completing the square. Since each distance is at most R_i if c_i is the center of the replacement ball, it follows that
R_i²≥1−w_i²/(1−w_i)^2=(1−2w_i)/(1−w_i)^2 .
If w_i=0, the full unit support certificate survives and the bound R_i≥1 is valid. This argument treats repeated original points and z coinciding with any site without change.

Define
f_q(w)=((1−2w)/(1−w)^2)^{q/2} for 0≤w≤1/2, and f_q(w)=0 for 1/2≤w≤1.
It is continuous, nonincreasing. The fundamental uniform reduction is
Σ_i R_i^q ≥ Σ_i f_q(w_i),   w_i≥0, Σ_i w_i=1.                 (1)

## 4. Tangent inequality and exact equality

For q>2, f_q is continuously differentiable through 1/2, with zero derivative there from both sides. On (0,1/2), logarithmic differentiation and then differentiation once more give
f_q'(w)=−q w f_q(w)/[(1−w)(1−2w)],
f_q''(w)=q f_q(w)[(q+2)w²−1]/[(1−w)^2(1−2w)^2].
Thus f_q is concave on [0,w_*] and convex on [w_*,1], where w_*=1/sqrt(q+2). Convexity on the latter closed interval, including the constant-zero portion, follows by the derivative's continuous monotone extension.

For t∈[w_*,1/2) let ℓ_t(w)=f_q(t)+f_q'(t)(w−t). Convexity gives f_q≥ℓ_t on [w_*,1]. On [0,w_*], f_q−ℓ_t is concave, so it is nonnegative if the two endpoint values are nonnegative. The right endpoint is already covered; the left endpoint condition is precisely
ℓ_t(0)=f_q(t)[1+q t²/((1−t)(1−2t))] ≤ 1.                    (2)
Whenever t=1/n satisfies (2) and t≥w_*, summing the global tangent support over the weights in (1) gives
Σ_i R_i^q ≥ n f_q(1/n)= B_q(n).                               (3)
No assumption that the weights are close to equal is made. This is sharp for 3≤n≤q+1: take a regular (n−1)-simplex centered at zero with vertices x_i satisfying |x_i|=1, x_i·x_j=−1/(n−1) for i≠j. Its minimal ball is the unit ball by equal-weight weighted variance. Replace any one site by zero. The other n−1 vertices have center c_i=−x_i/(n−1), and common radius sqrt(1−1/(n−1)^2). This is their minimal ball by the same weighted variance identity with equal retained weights. The center-to-zero distance 1/(n−1) is no larger than that radius because n≥3; consequently adding zero does not change the ball. Each replacement thus attains (3); the original ratio is precisely 1/B_q(n).

## 5. Asymptotic validity of the tangent condition and exact all-arity threshold

Fix C>1 and set n_C(q)=floor(C sqrt(q/log q)). For large q, n_C≥3, n_C≤q+1 and t_C=1/n_C≥w_* because n_C/sqrt(q+2)→0. Also t_C→0 with q t_C²∼(log q)/C². Since f_q(t_C)=(1−(t_C/(1−t_C))²)^{q/2},
log f_q(t_C)=−(q/2)(t_C/(1−t_C))²(1+o(1))=−(log q)/(2C²)(1+o(1)).
Hence ℓ_{t_C}(0)=q^{-1/(2C²)+o(1)} O(log q)→0, so (2) holds at t_C. As t varies over [t_C,1/3], the intercept has derivative −t f_q''(t)≤0 by convexity. Thus (2) holds for **every** t=1/n with 3≤n≤n_C, not just asymptotically equi-sized n. Therefore (3) and its regular simplex attainment give the exact coefficient for the whole claimed range.

The real function B_q(u) is strictly increasing for u>2: u increases and the positive factor in parentheses strictly increases. For any fixed a>0, let n(a,q)=floor(a sqrt(q/log q)); then as q→∞,
log B_q(n(a,q)) = log n(a,q) + (q/2)log(1−1/(n(a,q)−1)^2)
                 = [1/2−1/(2a²)+o(1)]log q.
For any a<1 this tends to −∞, and for a>1 to +∞. Hence N_q exists between these respective arities for all large q and N_q∼sqrt(q/log q). In particular N_q≤n_C for each fixed C>1 and large enough q. At arity N_q, (3) proves the exact simplex inequality, since B_q(N_q)≥1. At arities 3≤n<N_q, the regular simplex fits R^q (as n≤q+1 for large q) and gives violation since B_q(n)<1. At n=2, two opposite sites with z their midpoint give normalized replacement radii 1/2 each, sum 2^{1−q}<1, hence violation.

It remains to prove why all arities n>N_q satisfy the inequality even beyond the tangent range and the ambient dimension. For any such tuple apply (1) with n weights, and partition the n labels into exactly N_q nonempty groups (arbitrary). Let u_j be the total weight in group j. Because f_q is nonnegative and nonincreasing on [0,1], each f_q(u_j) is at most the sum of f_q(w_i) over its nonempty group. Thus
Σ_{i=1}^n R_i^q≥Σ_{i=1}^n f_q(w_i)≥Σ_{j=1}^{N_q} f_q(u_j)≥N_q f_q(1/N_q)=B_q(N_q)≥1.
The second to last inequality is the global tangent support at t=1/N_q, and works for u_j up to one because f_q was extended constantly by zero. This does not require the grouped weights to be geometric support weights, or to lie below 1/2. Undo normalization, multiply by unit-ball volume, and the all-arity equivalence is proved.

An equivalent asymptotic approximation is N_q∼sqrt(q/W(q)), where W(q)e^{W(q)}=q, since W(q)∼log q. The exact integer threshold itself is the elementary monotone test B_q(n)≥1, with no numerical root approximations required. This replaces the conjectured fixed arity-three onset by a diverging transition. It also determines the exact optimal coefficient in the entire stated high-dimensional arity band, not merely one counterexample family.

## 6. Boundaries and priority

For q=2 the source's positive planar result is separate prior, and the present eventual theorem does not claim a finite onset dimension q0 or exact small-dimensional classification. No claim that regular simplexes maximize the ratio for arbitrarily large n or when n>q+1. The WRS title explicitly claims sharp three-point and dimension-dependent counterexamples; this work gives the additional all-arity eventual threshold and growing band under the comparison limitations identified in §1. Full manuscript prior may contain further results not visible in the title; provisional priority only. Two independent cold mathematical audits passed; the full earlier WRS manuscript remains unavailable, so priority is expressly conditional.
