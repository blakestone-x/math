# Anti-diagonal singular density and exact finite-parameter identifiability in the joint q-Demazure critical permuton

Release note: this copy changes only verification-status sentences of exact audited original SHA-256 8df64a75ad62a131f0d50ba96a5ad6402c0e21882ad724a576531dbf725fd859. The mathematical proof is unchanged. See attached independent audit receipts.

Reviewed mathematical companion, 25 December 2026. Two independent internal mathematical audits passed. This note is an additive consequence of the integral-series formula in the frozen parent theorem `Morales-Panova-Petrov-Yeliussizov-Tikhonov-Joint-Near-One-Q-Demazure-Exact-Two-Parameter-Critical-Kinetic-Permuton-Linear-Integral-Solution-Review-20261225.md`, 27,806 UTF-8 bytes, SHA-256 638daf30dfb5602b0c34291a1d0624abacec7d80b3e29569a76c4127b68facc7. No change to the parent proof; the current additional statement received independent mathematical review, with two internal PASS receipts. Earlier exact q=1 anti-diagonal atom e^−a is credited to the separate nonreduced Bessel companion. For η>0 the singular density is not constant in general.

The parent theorem defines a deterministic finite-parameter permuton μ_(a,η) for a,η≥0 when n(1−p_n)→a and n(1−q_n)→η, with color convention

    G(x,y) := μ_(a,η)([0,y]×[1−x,1]) = x−U_x(1,y).
 
Write b=a+η. In the reflected color coordinate x=1−color, the two marginals of G are uniform. In these reflected coordinates the original anti-diagonal becomes x=y.

## Theorem

The measure has just one possible singular component, supported on the original anti-diagonal. Its singular component in reflected coordinates is w_(a,η)(x) dx δ_x(dy), where

    w_(a,η)(x) = exp[−a−η U_x(1,x)],     0<x<1.                            (1)

The rest is absolutely continuous with respect to two-dimensional Lebesgue measure. This singular density extends continuously to [0,1], is positive, and satisfies

    w_(a,η)(0)=e^(−a),
    w'_(a,η)(0+) = −η e^(−a)(1−e^(−a)).                                    (2)

Those two endpoint invariants determine (a,η) whenever a>0. The whole a=0 axis is the reversal permuton, with w=1 everywhere. Therefore distinct finite parameter pairs have distinct limiting permutons unless both lie on the a=0 axis.

For any bounded scaled parameter sequence (a_n^*,η_n^*)=(n(1−p_n),n p_n(1−q_n)), the empirical permutons converge weakly to a single limit almost surely and in probability if and only if either a_n^*→0 (η_n^* may oscillate) or the pair converges to a finite point (a,η) with a>0. The same classification holds for convergence in distribution of the random probability measures. All other bounded parameter sequences have at least two distinct deterministic subsequential limits.

## Proof of singular-component formula

For η>0, parent equations (2)–(3) give

    Z_x(s,y) = e^(η U_x(s,y)) = 1+e^(−as−by) W_x(s,y),
    W_x(s,y) = Σ_(k≥0) (ab)^k I^k[g_x(s)−g_x(y)],
    g_x(t) = e^(at)(e^(η min(t,x))−1).

The name of the rectangle parameter x is independent of the triangle coordinates s,y. Introduce the k-fold one-dimensional primitive J^0g=g, and for k≥1,

    (J^k g)(t) = ∫_0^t (t−u)^(k−1) g(u) du/(k−1)!.

At s=1 the separable integrals give the exact series

    W_x(1,y)= Σ_(k≥0) (ab)^k/k! [ y^k J^k g_x(1) − J^k g_x(y) ].         (3)

For 0<x<1, the x-derivative of g_x(t) is η e^(at+ηx)1{x<t} away from t=x. For k≥1, differentiating under the integral gives

    ∂_x J^k g_x(t)
      = η e^(ηx) ∫_x^t (t−u)^(k−1) e^(au) du/(k−1)!    when t>x,
      = 0                                            when t≤x.           (4)

This is continuous in (t,x) across t=x. On compact parameter sets it is bounded by C/(k!) times t^k (or simply C/k!) and has uniformly bounded first t derivative C/(k−1)! on each of its two pieces when k≥1. To see the latter claim for k=1 differentiate the integral of e^(au) with upper limit t, giving a bounded integrand and zero below x. For k≥2 differentiation multiplies by k−1 and yields the same primitive formula of order k−1. The functions in (4) are globally Lipschitz in t with these bounds, including across t=x, because they are continuous at the join. Multiplication by y^k in (3) also has derivative bounded by k on [0,1]. The series of these bounds, after multiplying by (ab)^k/k!, converges for every finite a,b. Consequently the contribution k≥1 to ∂_x W_x(1,y) is continuous across y=x and Lipschitz in y. The only derivative jump is from k=0:

    ∂_x [g_x(1)−g_x(y)]
      = η e^(a+ηx) − η e^(ay+ηx)1{y>x}.                                   (5)

For fixed x∈(0,1), as y increases across x this derivative jumps down by η e^(bx).

The distribution function in y conditional on the reflected color coordinate x is, for almost every x,

    K_x(y) = ∂_x G(x,y)
           = 1− e^(−a−by) ∂_x W_x(1,y)/(η Z_x(1,y)),  y≠x.               (6)

This standard disintegration equality follows directly from Lebesgue differentiation of the rectangle measure at each rational y, then from continuity away from y=x to determine the conditional distribution everywhere off that point. To make the last step explicit, for almost every x all rational y simultaneously have the claimed derivative (except at the diagonal, a null x-set for each rational y), and the conditional distribution function has its unique right-continuous monotone extension. The expression (6) is continuous in y away from x and has finite one-sided limits there. It is piecewise Lipschitz in y: numerator terms enjoy the bounds following (4), the k=0 term is smooth on each side, and the denominator Z is a positive Lipschitz function in y with lower bound one by the parent theorem. Thus the conditional law has no singular measure off the single point y=x, and by uniform marginals there is no mass on the boundary x=0,1 or y=0,1. The positive atom at y=x is exactly the jump in (6), using (5),

    K_x(x+)−K_x(x−)= e^(−a−bx)e^(bx)/Z_x(1,x)
                   = e^(−a)/Z_x(1,x).

This is (1). For η=0, the parent linear series (4) gives the same calculation directly with g_x^0(t)=e^(at) min(t,x), and U_x(1,y)=e^(−a(1+y)) W_x^0(1,y). The jump of ∂_x W_x^0(1,y) is −e^(ax), so ∂_x G jumps up by e^(−a), the already known q=1 value. In both cases the absolutely continuous conditional measure away from its atom, integrated over uniform x, is absolutely continuous on the square by Fubini. This proves the full singular-component classification rather than merely a point-atom calculation.

## Endpoint invariants

For η>0, as x↓0, ∥g_x∥∞=O(x), and the k≥1 series in (3) evaluated at y=x is O(x²): equivalently use ∥I^k[g_x(s)−g_x(y)]∥ at (s,y)=(1,x)≤2∥g_x∥∞ x^k/(k!)². Its k=0 term is exactly

    g_x(1)−g_x(x)=(e^a−e^(ax))(e^(ηx)−1)
                = η(e^a−1)x+O(x²).

Thus Z_x(1,x)=1+η(1−e^(−a))x+O(x²), and reciprocal expansion gives

    w_(a,η)(x)=e^(−a)[1−η(1−e^(−a))x+O(x²)].

This establishes (2), including for η=0 by the constant formula. Series continuity ensures w extends continuously to both endpoints, and its positivity follows from finite U. The a=0 axis is reversal exactly by parent theorem (or by (1) with U_x(1,x)=0); for every a>0 the value w(0)=e^(−a)<1, so none of those laws is reversal.

If two permutons coincide, their uniquely defined masses restricted to the anti-diagonal coincide. The densities (1) are continuous, hence equality almost everywhere implies equality everywhere and equality of their endpoint values and right derivatives. Equation (2) first gives a; if a>0 it then gives η because the coefficient e^(−a)(1−e^(−a)) is strictly positive. Conversely identical parameters give identical laws, and the a=0 axis is already identified. This proves injectivity on the nondegenerate part without needing monotonicity in η.

Finally, by the parent theorem bounded parameter sequences track the continuous permuton family a.s., with subsequential limits equal to images of the compact parameter cluster set. If the image has just one law, either all its parameter points lie on the a=0 axis (equivalent to a_n^*→0), or the cluster set is a singleton with a>0 by injectivity. These conditions suffice. Otherwise two deterministic different limits occur along two subsequences, excluding almost-sure convergence, convergence in probability and convergence in distribution to a single random-measure law. This is the sharp bounded-parameter convergence criterion.

Priority: exact q=1 singular mass credited to the Bessel companion; fixed p,q theorem already Tikhonov arXiv:2604.06532. The parent prior screening includes exact source/title WRS zero and direct internal zero. The present consequence of the new finite-parameter formula is not counted as a separate original open-question resolution. Priority remains provisional. Independent internal mathematical review passed; no external peer review.
