# Two stability obstructions for the Eulerian matrix square

This note distinguishes Mao and Wang's [ordinary Eulerian matrix-square conjecture](https://arxiv.org/abs/2607.01572v1) from two stronger stability lifts. Neither obstruction below is a counterexample to the square conjecture.

Let A(n,k) count permutations of n letters with k−1 descents, and let E_n(x)=Σ_{k=1}^n A(n,k)x^k. The row polynomial of the ordinary matrix square is P_n(x)=Σ_{k=1}^n A(n,k)E_k(x). Define the homogeneous triangular lift
$$
 F_n(p,q,z)=\sum_{1\le j\le k\le n} A(n,k)A(k,j)\,p^{j-1}q^{k-j}z^{n-k}.
$$
It has degree n−1, nonnegative coefficients, and is symmetric in p,q. The actual row quotient is F_n(x,1,1)=P_n(x)/x. Define also the two-variable Möbius lift G_n(u,z)=F_n(u−1,u+1,z). Since x=(u−1)/(u+1), the actual square comes from G_n(u,u+1), after removing the positive-degree change of scale.

The exact results here are:

1. Both lifts are real stable through row 12. **Both first fail at row 13.** In fact F_13(t,t+3,t+8) has precisely ten real roots and a nonreal conjugate pair.
2. For every n≤20 and every real λ≥0, the weighted row quotient F_n(x,1,λ) has n−1 simple negative roots. Unlike the usual finite λ=1 check, this covers a continuous parameter. The discriminant coefficients in λ are all strictly positive in these rows.
3. Independently, the ordinary square quotient and its reciprocal cannot interlace in all sufficiently large rows, by the known extreme-root limits.

## A recurrence, and why full stability would be sufficient

For the homogeneous ordinary Eulerian quotient write H_k(p,q)=Σ_j A(k,j)p^{j-1}q^{k-j}. If D denotes (∂_p+∂_q) after multiplication by pq, the usual Eulerian recurrence reads H_{k+1}=D H_k, with H_1=1. Set θ_z=z∂_z. Applying the same outer recurrence gives
$$
 F_{n+1}=z(n-\theta_z)F_n+(1+\theta_z)D F_n.
$$
Indeed the term retaining index k has factor k and adds a factor z, and the term raising k to k+1 has factor n+1−k and applies D. On the Möbius lift, D becomes ∂_u after multiplication by u²−1. Each recurrence summand is a natural derivative operator, but their sum cannot preserve the stability of these iterates indefinitely. If either lift were stable for all n, specializing z=q=1 or z=u+1 respectively would imply the all-degree square conjecture.

## A finite exact certificate for the homogeneous lift

Let d=n−1. For a nonnegative homogeneous F_n, it suffices to test hyperbolicity in direction (1,1,1). Its positive orthant lies in the nonvanishing component containing (1,1,1); [Gårding's hyperbolicity cone theorem](https://doi.org/10.1512/IUMJ.1959.8.58061) then makes every positive direction hyperbolic, which is equivalent to upper half-plane stability. In direction (1,1,1), subtract the least real offset by translating t, then divide by the range of offsets to put them in {0,s,1} with 0≤s≤1. Equal offsets give a pure real linear power. Exchanging p and q, and if needed replacing all coordinates by their negatives and reversing t, leaves only two sections:
$$
 F_n(t,t+s,t+1),\qquad F_n(t,t+1,t+s),\quad 0\le s\le1.
$$
The first covers the distinguished variable z at an extreme offset; the second covers z in the middle. Reflection covers the opposite extreme.

The t-leading coefficient of each is the positive constant F_n(1,1,1). The coefficient of t^i has s-degree at most d−i, so weighted homogeneity of the discriminant bounds its s-degree by d(d−1). The verifier computes it via integer Sylvester determinants at d(d−1)+1 consecutive integers and exact interpolation (with a separate holdout check). For n≤12 the discriminant is strictly positive throughout [0,1]: convert to Bernstein coefficients and bisect at 1/2 where needed. The stand-alone check uses only integer additions in de Casteljau subdivision after a common denominator is cleared. It validates positivity of all terminal Bernstein arrays, so it rules out every interior or endpoint discriminant zero. The unrefined arrays need not be positive: mode 1 at n=8 has eight nonpositive entries before its first subdivision, but both child arrays are strictly positive. An exact Sturm sequence gives d real simple roots at s=0. A fixed positive leading coefficient and nonzero discriminant make the number of real roots constant on the whole interval. This proves real stability of the homogeneous lift in every row through 12, and of G_n by shifting p and q by real constants.

At n=13 the first section with s=3/8 gives, after homogeneity, the primitive polynomial of F_13(t,t+3,t+8) used in the verifier. It has degree 12, negative discriminant, and exact Sturm variations 11 and 1 at negative and positive infinity, hence ten real roots. The primitive coefficients and root count also agree with a separate check using Eulerian inclusion–exclusion and SymPy. In the bivariate lift, take t=(3/2)(u−1): the resulting homogeneous inputs are (3/2) times (u−1,u+1,u+13/3). Therefore G_13(u,u+13/3) has the same nonreal pair after a real affine rescaling. The actual square uses the different line z=u+1. This identifies the first failing row of each proposed lift, not a failure of the actual row.

## Nonnegative weighted fibers

For λ≥0 let W_{n,λ}(x)=F_n(x,1,λ). It is monic of degree d=n−1, with positive constant term, and its coefficient of x^i has degree at most d−i in λ. Hence its discriminant has degree at most d(d−1) in λ. The same integer interpolation verifies that **every coefficient** of its discriminant is strictly positive through row 20 (including all d(d−1)+1 coefficients). In particular there is no collision for any λ≥0. At λ=0 the polynomial is E_n(x)/x and has d real roots, also checked by Sturm. The root count cannot change along the nonnegative λ-ray, and neither zero nor a positive number is a root because the coefficients are nonnegative and the constant term is positive. Thus the weighted fibers in the stated scope have simple negative roots. Uniform positivity of these discriminant coefficients in n is a possible remaining target; this note does not prove it beyond 20.

## The reciprocal interlacing obstruction

Put Q_n=P_n/x and Q_n^*(x)=x^{n-1}Q_n(1/x). By the [existing fixed-rank edge theorem](../edges.tex), the two largest-magnitude zeros of Q_n are asymptotic to −(1±1/√2)2^n, and its smallest-magnitude zero is asymptotic to −(log 2)^{n+1}. Thus the two closest-to-zero roots of Q_n^* are at distance Θ(2^{-n}) from zero and both precede the closest-to-zero root of Q_n there, because (2 log 2)^n tends to infinity. There can be no alternating ordering between the two lists. If a row has any nonreal roots it already fails real interlacing, so this conclusion needs no additional all-root hypothesis.

Run `python3 verify.py | diff -u replay.txt -` using the standard library only. Individual SHA-256 entries digest normalized Bernstein numerator arrays or discriminant coefficient arrays, as labeled by the replay. The checker tests complete parameter intervals, not sample grids.

## Weighted follow-up

The [end-regime proof and exact extension](weighted-regimes.md) cover explicit intervals at small and large weights in every degree and all nonnegative weights through row 24. [Weighted edge and bulk asymptotics](weighted-asymptotics.md) extend the root laws beyond the ordinary weight-one case. The weight-one conjecture in every degree remains open.

The [sharper bulk theorem](bulk-sqrt.md) bounds the exceptional set by (O(\sqrt n)) in each compact positive weight interval and the Cauchy interval-count error by (O(n/\log n)).

The [root-bridge note](root-bridges.md) gives a continuous alternating-sign ladder on the small-root side and extends the high-edge pairs to a growing range of group ranks. A large-root intermediate band remains open.

The [eventual real-rootedness theorem](eventual-real-rootedness.md) proves that all sufficiently large weighted square rows have only simple real roots, uniformly on every compact positive weight interval. At weight one this settles the eventual statement, not the remaining finite rows below the unquantified cutoff.
