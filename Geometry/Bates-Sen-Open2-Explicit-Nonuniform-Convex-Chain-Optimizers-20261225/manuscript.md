# Explicit unique nonuniform convex-chain limit curves: solution of Bates–Sen Open Problem 2, exact inverse family and quantitative stability

Release note: this copy updates audit/provenance status of the exact original SHA-256 17731aff40d24504d858a0e72fb0723f824e4a1f33f112164eb0e343a432788d. The mathematical argument is unchanged. Independent review receipts accompany the manuscript.

Reviewed mathematical research, December 25, 2026. Two independent internal mathematical audits passed. Exact source Erik Bates and Arnab Sen, *Longest convex chains with i.i.d. points*, arXiv:2608.09105v2, https://arxiv.org/html/2608.09105v2 , §1.5 problem 2 asks for nonuniform sampling densities whose unique maximizing curve can be computed explicitly. We solve this for every positive continuous density depending only on the horizontal coordinate, including the inhomogeneous exponential density in their Figure 3. We also characterize exactly which curves are obtainable from this class (a partial sufficient-family answer to their separate inverse problem 4), and give an explicit deterministic stability estimate. Their Theorems 1.1–1.4 and Proposition 2.1 supply the probabilistic limit theorems and constant-density optimizer; these are prior. Their Proposition 2.12 already implies uniqueness for our densities (constant as functions of the vertical coordinate). Our contribution is the explicit optimizer, value, inverse formula and stability, not first uniqueness or the underlying probabilistic law. Independent internal audits and direct prior gate completed; priority provisional.

## 1. Exact theorem

Write T={(x,y):0≤y≤x≤1}. Adopt the authors' class F of continuous convex g:[0,1]→[0,1] with g(0)=0. Every such curve satisfies 0≤g(x)≤x by convexity and g(1)≤1. A positive continuous function p:[0,1]→(0,∞) defines a probability density on T by p(x,y)=p(x) when ∫_0^1 x p(x)dx=1. Positive scalar normalization does not change any maximizer.

Let

    S=∫_0^1 sqrt[p(u)/(1−u)] du,
    J_p(g)=∫_0^1 [p(u)g''(u)]^(1/3) du,

where the second derivative is defined Lebesgue-a.e. as in the source. Then S is finite positive and the exact unique maximizer is

    g_p(x)= S^(-1) ∫_0^x (x−u) sqrt[p(u)] (1−u)^(-3/2) du     (0≤x≤1).       (1)

In particular g_p(1)=1, its right initial slope is zero, its interior second derivative is sqrt[p(x)]/[S(1−x)^(3/2)], and its terminal left slope is infinite. Its maximum value is exactly

    J_*=S^(2/3).                                                           (2)

For p continuous positive on [0,1] this gives an explicit quadrature for the unique curve, applicable to every such density, not just a special example.

For stability let δ=1−J_p(g)/J_* for any g∈F. Then 0≤δ≤1 and

    ||g−g_p||_∞ ≤ 3δ + 2 sqrt(3δ).                                         (3)

This bound is independent of the particular p except for its use in defining δ. It may be replaced by its minimum with 1. In particular θ-separated functions have strictly positive explicit relative deficit (e.g. δ≥θ²/48 for 0<θ≤1, since a smaller δ makes the right side <θ).

## 2. Proof, including nonsmooth competing curves

For any g∈F the nondecreasing right derivative d_g(x)=g'_+(x) on [0,1) is finite at every x<1, and its initial value s=g'_+(0) is finite and nonnegative. Indeed each g(x)/x lies in [0,1], and its nondecreasing dependence on x gives these bounds at zero. Let μ be the nonnegative Stieltjes measure of the increasing derivative on (0,1), with μ((0,x])=d_g(x)−s for x<1. Its ac density is the a.e. second derivative g''. This follows from the standard derivative/measure identification for monotone functions, with possible atoms and Cantor component retained. Integrating the convex function's a.e. derivative and using Tonelli yields, for every x<1,

    g(x) = sx + ∫_(0,x) (x−u) μ(du).

The endpoint x=1 follows by continuity and monotone convergence. Thus

    s + ∫_(0,1) (1−u) μ(du) = g(1) ≤ 1.                                   (4)

Let a(u)=(1−u)g''(u)≥0 and π(u)=sqrt[p(u)/(1−u)]/S. Then π integrates to one, and ∫a≤1 by (4), including singular derivative cases. The objective can be written as

    J_p(g)/S^(2/3) = ∫_0^1 a(u)^(1/3) π(u)^(2/3) du
                    = ∫ t(u)^(1/3) π(u) du,    t=a/π.                    (5)

Hölder with exponents 3 and 3/2 gives the upper bound (∫a)^(1/3)≤1. Equality requires ∫a=1 and a proportional to π a.e., hence a=π exactly. By (4) equality of ∫a with one also forces s=0, g(1)=1, and μ to have no singular part (the positive weight 1−u has strictly positive value on every u∈(0,1)). Therefore g is uniquely determined by (1). Conversely the integral in (1) is finite up to x=1 because its dimensionless kernel has integrable bound sqrt[p(u)/(1−u)], is convex/nonnegative by its positive second derivative, and is continuous on [0,1] by dominated convergence. At 1 its value is one by definition of S. Convexity and endpoints make g_p(x)≤x, so it belongs to F. Its initial slope zero follows by differentiation on [0,1); its terminal slope diverges by the positive lower bound on p and integrand (1−u)^(-3/2). It has a=π and gives equality, proving (1)–(2).

For stability use z=t^(1/6)≥0. The nonnegative function

    φ(t)=(t+2)/3−t^(1/3)
         =(z²−1)²(z²+2)/3

satisfies φ(t)≥(sqrt(t)−1)²/3, because

    (z+1)²(z²+2)−(z²+z+1)² = 2z+1≥0.

Subtracting (5) from one yields exactly δ=(1−∫a)/3+∫φ(t)π. Hence

    1−∫a ≤ 3δ,    ∫(sqrt(a)−sqrt(π))² ≤ 3δ.

Cauchy–Schwarz gives ∫|a−π|≤2 sqrt(3δ), using ∫a≤1 and ∫π=1. The endpoint curvature identity (4) bounds s+∫(1−u) μ_sing(du) by 1−∫a≤3δ. For each x≤1, set k_x(u)=(x−u)_+/(1−u), u<1. This kernel takes values in [0,1]. Subtracting (1) from the representation of g gives

    |g(x)−g_p(x)| ≤ s + ∫ (1−u) μ_sing(du) + ∫|a−π|,

which proves (3). For δ<θ²/48 with θ≤1 the right side is less than θ²/16+θ/2≤9θ/16<θ, proving the stated separation deficit. This is a deterministic estimate only, not a fluctuation theorem.

## 3. Inverse characterization among horizontal densities

A curve g∈F is obtainable as the unique maximizer for some positive continuous horizontal density p precisely when it has g(0)=g'_+(0)=0, g(1)=1, is twice continuously differentiable on (0,1), and the function

    w(x)=(1−x)^(3/2) g''(x)

extends to a strictly positive continuous function on [0,1]. Here the initial slope condition prevents a hidden affine term, and twice continuous differentiability prevents a hidden singular second derivative. Necessity follows immediately from (1). For sufficiency integrate g'' using the initial slope and continuity on [0,1] (g'' is bounded near zero by the assumed extension). Then g(1)=∫_0^1 w(u)/sqrt(1−u)du=1. Define

    p(x)= w(x)² / ∫_0^1 u w(u)² du.                                       (6)

It is positive continuous and normalized on T. In (1) the ratio sqrt p/S equals w, because the integral of w/sqrt(1−u) is one. Thus g_p=g. The normalized density is unique within the horizontal family, because all p giving this optimizer must obey p(x) proportional to w(x)².

This also exhibits genuinely two-coordinate densities for which the same optimizer is uniquely computable: choose any continuous r:T→(0,1] with r(x,g_p(x))=1 for all x, and let tilde p(x,y)=p(x)r(x,y)/Z, Z=∫_T p(x)r(x,y)dxdy. The objective for every competitor is at most Z^(−1/3)J_p(g); g_p attains this upper bound and no other g can, by uniqueness for p. For example r=exp(−a[y−g_p(x)]²), a>0, is continuous and bounded below. Such density modifications do not address inverse problem 4 for arbitrary target curves outside the exact horizontal family.

## 4. Concrete example and probabilistic consequences

The source's uniform density on T is p≡2. Then S=2sqrt2, giving g_p(x)=(1−sqrt(1−x))² and J_*=2, precisely the already known formula, recovered not claimed new.

Their simulated density in Figure 3 is p(x)=16e^(−4x)/(1−5e^(−4)). Its normalization follows directly from ∫_0^1 x e^(−4x)dx=(1−5e^(−4))/16. With c=16/(1−5e^(−4)) and A=∫_0^1 e^(2t²)dt, S=2sqrt(c)e^(−2) A via t=sqrt(1−u). Thus

    g_p(x)=[∫_0^x (x−u)e^(−2u)(1−u)^(-3/2)du]/[2e^(−2)A],
    J_*=[2sqrt(c)e^(−2)A]^(2/3).

These are explicit quadratures, with A expressible by the classical imaginary error function if desired. In particular the computed optimizer is not the uniform parabola, since its weighted curvature profile is proportional to e^(−2x), not constant.

The source's Theorem 1.1 then identifies the leading almost-sure and L^r size coefficient of the longest convex chain as (α/2) S^(2/3), with α their still unknown uniform constant; Theorems 1.2 and 1.3 give the corresponding unique limit curve, respectively for near-longest chains and the rare event that all sampled points form a convex chain. Their Theorem 1.4 supplies exact logarithmic probability coefficient 27 J_*³/4=27 S²/4 in their normalizing factorial formula. None of these probabilistic limit theorems is claimed new; the contribution supplies explicitly the previously unknown optimizing curve and functional value for every horizontal density (and the dominated two-variable family). Their separate question 1 (whether α=3), question 3 (finiteness of all maximizer sets), and fluctuation questions remain untouched.

## 5. Prior and scope

E. Bates and A. Sen, arXiv:2608.09105v2, §1.1 definition of F, Eq.(1.3) weighted geometric functional, §1.5 questions 2 and 4, Proposition 2.1(a) exact uniform formula, Proposition 2.12 concavity of p in y yields uniqueness, Theorems 1.1–1.4 and Figure 3, all independently read in primary source. Hölder, basic convex derivative measures and Cauchy–Schwarz are classical ingredients, not new theory. Conventional exact-source and horizontal-density searches found the original paper and summaries, no matching explicit family; a supplemental direct WRS title and full-text gate found no matching result; see separate gate receipt. Prior qualitative separation Proposition 2.15 credited. This is a prospective full affirmative answer to the literal existence question 2, an exact inverse characterization restricted to horizontal densities and a quantitative stability supplement, not an unconditional solution of the other questions. No external peer review or machine formalization asserted.

**End reviewed manuscript.**
