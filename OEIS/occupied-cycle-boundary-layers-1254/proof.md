# A393036 / A392215: logarithmic boundary layers

Classical proof, not a formal-kernel proof.

## Primary model and scope

Let a permutation of [n] be chosen uniformly among those for which the set of occupied cycle lengths is exactly {1,...,m} for some m. Write M for m and L for the total number of cycles (with repetitions). Define s_m=m(m+1)/2 and h=max{m:s_m<=n}. The primary definitions are OEIS A393036 (M) and A392215 (L), and Marko Riedel's February 2026 PDFs:

- https://oeis.org/A393036/internal
- https://oeis.org/A392215
- https://combinatorialsums.risc.jku.at/papers/dcs-statA.pdf
- https://combinatorialsums.risc.jku.at/papers/dcs-statB.pdf

The PDFs explicitly use products of exp(z^j/j)-1, and, for total cycles, exp(w z^j/j)-1. They ask for leading square-root equivalents. Repository batches 1026 and 1028 already prove E M~sqrt(2n) and E L~sqrt(2n), with fixed-relative exponential concentration. The following strengthens those results; it is not an additional independent resolution of their leading-order conjectures. Targeted searches found no other lower-order result; that is not an exhaustive novelty guarantee.

Put

    phi(z)=(exp(z)-1)/z,
    kappa=log 2,
    I=-log(log 2),
    J=int_0^kappa log(phi(z)) dz/z,
    C=J+I^2/2.

Numerically I=0.3665129205816643270, J=0.3565630914931552631, C=0.4237289519698059542.

## Theorem

As n tends to infinity,

    (h-M) log(h)/h -> I,
    (L-h) log(h)^2/h -> C,

in probability and in every fixed positive L^p. In particular these equivalents hold for the expectations. For each fixed epsilon>0 the probability that either displayed random variable differs from its limit by more than epsilon is at most exp(-c_epsilon h/log h), for all sufficiently large n.

If Z_n is the number of admissible permutations divided by n!, then

    log Z_n = -h log h + h + C h/log h + o(h/log h).

All statements are along all integers n, with no subsequence restriction; the remainder n-s_h only changes the identities below by O(1) at the L scale.

## 1. Exact coefficients and a product lemma

For fixed m, set R=n-s_m. The normalized mass is

    p_nm = (1/m!) [z^R] G_m(z),
    G_m(z)=prod_{j=1}^m phi(z^j/j),
    Z_n=sum_{m<=h} p_nm.

A monomial specified by nonnegative extra multiplicities e_j has residual size sum j e_j and weight prod 1/(j^e_j (e_j+1)!). This follows directly from the permutation cycle count formula.

Let ell_m=log m and x=(a m)^(1/m), where a stays in a compact subinterval of (0,infinity). Set lambda_j=x^j/j and v_j=(m-j)ell_m/m. Under the product tilt, independent E_j have

    P(E_j=e)=lambda_j^e/((e+1)! phi(lambda_j)), e>=0.

Define K=sum E_j and D=sum (m-j)E_j. Uniformly for a in such a compact set,

    log G_m(x) = (m/ell_m)(J(a)+o(1)),
    J(a)=int_0^infinity log phi(a exp(-v)) dv,

and for fixed real alpha,beta in a sufficiently small neighborhood of zero (indeed any beta<1 with alpha fixed),

    (ell_m/m) log E exp(alpha K+beta ell_m D/m)
      -> F_a(alpha,beta)
       = int_0^infinity [log phi(a exp(alpha-(1-beta)v))
                         -log phi(a exp(-v))] dv.

Convergence is uniform on compact sets of these parameters. The integral is finite for beta<1. Its derivatives at zero are

    partial_alpha F_a(0,0)=I(a)=log phi(a),
    partial_beta F_a(0,0)=J(a).

Consequently, for fixed a, for every eta>0, the probability under this tilt that either

    |K/(m/ell_m)-I(a)|>eta,
    |D/(m^2/ell_m^2)-J(a)|>eta

is at most 4 exp(-c_eta m/ell_m), for sufficiently large m. The same assertion holds uniformly for a in a sufficiently small compact neighborhood of any specified positive a, with its own I(a),J(a).

### Proof of the product lemma, including tails

Write f=log phi. For positive z, 0<=f(z)<=z; f is smooth. On every fixed v interval, lambda_j=a exp(-v_j)(1+o(1)) uniformly, and the v mesh is ell_m/m. This proves Riemann convergence on compact v intervals.

Here is an explicit bound justifying removal of the far tail, also after multiplication by exp(alpha+beta v_j). For j>=m/2,

    lambda_j exp(alpha+beta v_j) <= A exp(-(1-beta)v_j),

with A uniform on parameter compact sets. Thus the sum with v_j>=V is at most A' (m/ell_m) exp(-(1-beta)V). For j<m/2, convexity of exp on [0,1/2] gives

    sum lambda_j exp(alpha+beta v_j)
       <= A [m^beta H_m + 2 m^((1+beta)/2)].

For beta<1 this is o(m/ell_m). These estimates also cover the untilted denominator term. They prove all asserted uniform integral limits. Differentiation of the limiting integrals in a neighborhood of zero is justified by the same exponential tail bounds, with polynomial v factors. If q(z)=z f'(z)=z/(1-exp(-z))-1, then

    int_0^infinity q(a exp(-v)) dv = f(a)=I(a),
    int_0^infinity v q(a exp(-v)) dv = J(a)

by substitution/integration by parts. Chernoff's inequality with a sufficiently small positive or negative alpha, or beta, and differentiability at zero gives the exponential concentration statements.

We also need a variance estimate for the residual S=sum j E_j. Uniformly for compact positive a,

    E S = (m^2/ell_m)(I(a)+o(1)),
    Var S = O(m^3/ell_m).

For the mean, E K~I(a)m/ell_m and E D=O(m^2/ell_m^2), obtainable either by the same Riemann estimates with q or direct differentiated sums; S=mK-D. For variance, max_j lambda_j is bounded uniformly: log lambda_j=(j/m)log(am)-log j is convex, so its maximum on [1,m] occurs at an endpoint. The variance of E_j is lambda_j q'(lambda_j), bounded by A lambda_j on the bounded lambda interval, including at zero by continuity. Thus Var S<=A m^2 sum lambda_j=O(m^3/ell_m), using the proved sum bound. All these assertions hold uniformly in a compact interval.

## 2. Cauchy envelope and remote m

For any positive x,

    p_nm <= (1/m!) G_m(x) x^(-R).

Use the same fixed a=kappa for all m. Put ell=log h and t=(h-m)ell/h. Stirling's formula and the product lemma give, uniformly for t in every fixed bounded subset of [0,infinity),

    log p_nm <= B_h + (h/ell)(J - t log kappa - t^2/2 + o(1)),
    B_h=-h log h+h.

Here n=s_h+r with 0<=r<=h. Contributions of r and the linear triangular terms are O(log h), hence o(h/ell). To verify the expansion, the terms of order at least h/ell before adding log G are

    -[(h^2+m^2)/(2m)] log m + m
       -[(h^2-m^2)/(2m)] log kappa.

Since log kappa=-I, the envelope is

    Psi(t)=J+I t-t^2/2 = C-(t-I)^2/2.

Remote indices cannot evade this envelope. Details follow to ensure a compact-t expansion is not used outside its scope.

For h/2<=m<=h, the product lemma gives log G_m(x)<=A m/log m for sufficiently large m. Set y=m/h, A_y=(1+y^2)/(2y). The same exact algebra, with Stirling error and the r term absorbed in O(log h), gives

    log p_nm-B_h
      <= h[-(A_y-1)ell-A_y log y+y-1
                    -(1-y^2)log kappa/(2y)] + A' h/ell.

On y in [1/2,1], A_y-1=(1-y)^2/(2y), the smooth function -A_y log y+y-1 is O((1-y)^2), and the final term is O(1-y). It follows, with constants independent of m,h, that

    log p_nm-B_h <= (h/ell)(-t^2/3+A_1 t+A_2)

for all sufficiently large h. Hence t beyond a fixed large T has an arbitrarily low exponent at speed h/ell.

For 1<=m<h/2, instead choose x=h^(1/m). The inequality f(z)<=z and convexity give

    sum_{j<=m} x^j/j <= H_m+h-1.

Together with log m!>=m log m-m and m log(m/h)>=-h/e, this yields uniformly

    log p_nm <= -(n/m+m/2-1/2)log h+O(h).

Since n>=h(h+1)/2, the coefficient n/m+m/2 is at least 5h/4 when m<=h/2. Thus this entire range is at most exp(B_h-c h log h). The estimates cover m=1 separately as well (the displayed algebra itself is valid).

There are at most h summands, whose logarithm is o(h/ell). Therefore

    log Z_n <= B_h+C h/ell+o(h/ell).

Once the matching lower bound is proved, these upper bounds also give

    P(|(h-M)ell/h-I|>epsilon) <= exp(-c_epsilon h/ell).

Indeed, first choose T large to control remote t, then use the strict quadratic gap on the compact interval 0<=t<=T.

## 3. Lower bound without a local limit theorem

Choose integer m with (h-m)ell/h -> I, for example the nearest integer to h-Ih/ell. Then R=n-s_m satisfies R/(m^2/log m)->I. Let

    b_m=B m^(3/2)/sqrt(log m),

where B is a large fixed constant bounding the square root of the variance constant in Section 1 uniformly for a in [kappa/2,2kappa]. For all sufficiently large m there is a positive a_m in this interval for which, under x_m=(a_m m)^(1/m),

    E S=R-2 b_m.

Moreover a_m->kappa. This follows from continuity and strict monotonicity of E S in a, the uniform asymptotic E S~I(a)m^2/log m, and strict monotonicity of I(a). The desired mean is positive for large m. The variance is at most b_m^2.

Chebyshev gives probability at least 3/4 to S in [R-4b_m,R]. This interval has O(b_m+1) possible integer values, so some integer R' in it has probability at least c/(b_m+1). In particular R'>=0. Thus

    [z^R']G_m(z) >= G_m(x_m) x_m^(-R') c/(b_m+1).

It remains to transfer this mass to the exact desired coefficient. Put d=R-R', a=floor(d/m), and r'=d-am. To each multiplicity vector of size R', add a extra cycles of length m, and, if r'>0, one extra cycle of length r'. This is an injective map of vectors into residual size R. Each extra cycle changes its weight by a factor 1/[j(e_j+2)] at the applicable current e_j. Throughout, j<=m<=n+1 and each factorial index is at most n+1. Therefore the ratio is at least

    (n+1)^(-2(a+1)).

This deliberately crude bound also works when r'=0. Since a=O(b_m/m+1), its negative logarithm is O(sqrt(m log m)+log m)=o(m/log m). Because x_m>1 and R>=R', we may discard the favorable factor x_m^(R-R'). Consequently

    log p_nm >= -log m!+log G_m(x_m)-R log x_m-o(m/log m).

The compact-t expansion remains valid uniformly for a_m->kappa. At t->I its right side is B_h+C h/ell+o(h/ell). This proves the matching lower bound and the asserted expansion of log Z_n. It also completes the concentration theorem for M. No local central limit or unproved exact-lattice approximation has been used.

## 4. Conditioning the deficiency D

For each m, consider the fixed-kappa tilted product law from Section 1, not the auxiliary a_m used only for the lower bound. For any event A on multiplicity vectors,

    p_nm(A) <= (1/m!) G_m(x) x^(-R) P_tilt(A).

This inequality is exact: the desired coefficient is the product prefactor times P_tilt(S=R,A), which is at most the stated bound.

Fix eta>0. For every m in the compact boundary range 0<=t<=T, Section 1 gives

    P_tilt(|D/(m^2/log^2 m)-J|>eta)
      <= 2 exp(-c_eta m/log m).

The Cauchy envelope is at most B_h+C h/ell+o(h/ell) uniformly on this range. Divide the sum of the restricted masses by the proved lower bound for Z_n. Since m/log m~h/ell uniformly, and log h=o(h/ell), the resulting conditioned probability is at most exp(-c'_eta h/ell). The complementary remote range t>T has the same kind of exponentially small bound by Section 2, choosing T sufficiently large. Hence under the original permutation law,

    D log^2(m)/m^2 -> J

with exp(-c_eta h/ell) tails (where D is defined using its actual occupied maximum m=M). This argument does not assume that unconditional concentration survives conditioning for free; it explicitly compares numerator and denominator at the same exponential scale.

The analogous statement for K also holds but is not needed below.

## 5. Recovering L and moments

Exactly, R=mK-D, L=m+K, n=s_h+r, and delta=h-m. Therefore

    L-h = delta^2/(2m) + D/m + delta/(2m) + r/m.

On any compact-t range, the final two terms are O(1), m/h->1, and log m/log h->1. The exponential concentration of t at I and of D log^2(m)/m^2 at J now gives

    (L-h)ell^2/h -> I^2/2+J=C

with the asserted exponential tails for every fixed epsilon. In particular the integer triangular remainder cannot create a different subsequence limit at this scale.

Finally 0<=M<=h and L<=n. Thus the two scaled random variables have absolute values bounded by O(log h) and O(h log^2 h), respectively. Their fixed-epsilon deviation probabilities decay exponentially in h/log h, faster than any fixed power of these deterministic bounds. Splitting expectation into the epsilon-good event and its complement proves convergence in every fixed positive L^p, and hence the claimed expectation refinements.

## Audit checklist and limitations

- Uniform permutations, not uniform multiplicity vectors; weights explicitly retained.
- M counts distinct lengths; L counts all cycles.
- Primary PDFs and definitions checked, and existing leading-order proofs credited.
- Exact coefficient lower bound is repaired with repeated maximal cycles plus one residue cycle; not repeated fixed points.
- Upper envelope is used only uniformly on compact t; two separate remote estimates supplied.
- Conditioning of D is proved by an exponential numerator/denominator comparison.
- No claim about Gaussian fluctuations, optimal concentration constants, or an additional next-order term.
