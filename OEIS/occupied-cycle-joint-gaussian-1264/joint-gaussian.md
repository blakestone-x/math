# Joint Gaussian fluctuations and the smaller total-cycle scale

This theorem uses the [boundary-layer proof](../occupied-cycle-boundary-layers-1254/proof.md) and the [occupied-maximum Gaussian proof](../occupied-maximum-gaussian-1257/theorem.md). No multivariate lattice local limit theorem is assumed.

## Statement and exact centers

Let M be the greatest occupied length and L the total cycle count for a uniform permutation whose occupied lengths are an initial segment. Use h, phi, q, I(a)=log phi(a), J(a)=int_0^a I(z)dz/z and kappa=log2 as in the dependencies. Put

    I=I(kappa), J=J(kappa), Q=q(kappa)=2log2-1,
    v=Q/(1+Q), C=J+I^2/2, B=2J-I^2/Q.

Let m0 be the same exact finite-sum crossing center as before:

    mu_m(a)=m(m+1)/2+sum_{j=1}^m j q((a m)^(j/m)/j),
    m0=min{m>=1:mu_m(kappa)>=n}.

For sufficiently large n there is a unique a0>0 satisfying mu_m0(a0)=n. Define the real center

    c_n=m0+sum_{j=1}^{m0} q((a0 m0)^(j/m0)/j).

The exact centers are not replaced by truncated elementary asymptotic expansions.

### Theorem

The pair

    X_n=(M-m0)/sqrt(h/log h),
    Y_n=(L-c_n)/sqrt(h/log^3 h)

converges jointly to a centered Gaussian with covariance matrix

              [ v      -I       ]
    Sigma  =  [ -I     2J+I^2   ].

All fixed absolute moments of each coordinate converge, and mixed polynomial moments converge. In particular

    E L=c_n+o(sqrt(h/log^3 h)),
    Var L~(2J+I^2)h/log^3 h=2C h/log^3 h,
    Cov(M,L)~-I h/log^2 h.

The limiting covariance is strictly negative. The matrix is positive definite: its determinant is vB>0. The lower-order mean theorem for L does not alone supply the Gaussian center c_n.

## 1. Product moments at a fixed occupied maximum

Fix m, let ell=log m, w=m/ell, x=(a m)^(1/m), and lambda_j=x^j/j. Let E_j be independent with

    P(E_j=e)=lambda_j^e/((e+1)! phi(lambda_j)), e>=0.

Set K=sum E_j, D=sum(m-j)E_j, S=sum j E_j=mK-D. Write bars for expectations under this unconditioned product law. Uniformly for a in a compact positive interval, the boundary Riemann estimates give

    Var K~q(a)m/ell,
    Cov(K,D)~I(a)m^2/ell^2,
    Var D~2J(a)m^3/ell^3,
    Var S~q(a)m^3/ell,
    Cov(S,D)~I(a)m^3/ell^2.

Indeed, if c2(z)=z q'(z) is the variance of one E_j, its first three boundary moment integrals are

    int_0^infinity c2(a exp(-u))du=q(a),
    int_0^infinity u c2(a exp(-u))du=I(a),
    int_0^infinity u^2 c2(a exp(-u))du=2J(a).

These follow by integration by parts, and the original Riemann tail bounds allow any fixed polynomial u factor. Higher cumulants have the corresponding absolute bounds because their one-factor functions are O(z) near zero and bounded on the compact lambda range. In particular, writing

    tau=m sqrt(w)/ell=sqrt(m^3/ell^3),

one has sum_j lambda_j(m-j)^3/tau^3=O(w^(-1/2)). All the estimates are uniform on positive compact a intervals.

The number B(a)=2J(a)-I(a)^2/q(a) is strictly positive. Apply strict Cauchy-Schwarz to 1 and u against the positive measure c2(a exp(-u))du, which has support containing an interval. B=B(kappa).

## 2. Conditional marked mgf by one-dimensional Fourier inversion

Assume the exact size saddle, namely bar S=R=n-m(m+1)/2, an integer. We prove uniformly for a in a compact positive interval and real t in any fixed compact interval that

    E[exp(t(D-bar D)/tau) | S=R]
       -> exp(B(a)t^2/2).                                      (1)

This step retains the relative point-mass scale; it is not an appeal to unconditioned convergence followed by informal conditioning.

Multiply the product law by exp(tD/tau). Its independent factors remain of the same phi form, with modified parameters

    lambda'_j=lambda_j exp(t(m-j)/tau).

The largest exponent perturbation has absolute value O(m/tau)=O(ell/sqrt(w))=o(1), uniformly for bounded t. Taylor expansion of the log normalizer, using the cubic bound in Section 1, gives

    log E exp(t(D-bar D)/tau)
       =t^2 Var D/(2tau^2)+o(1)=J(a)t^2+o(1).                  (2)

Let P_t denote the modified product law. Its size mean and variance satisfy

    (E_t S-R)/(m sqrt(w)) -> I(a)t,
    Var_t S/(m^2 w) -> q(a).                                  (3)

For the mean, its linear change is t Cov(S,D)/tau. The quadratic remainder is bounded by a constant times

    tau^(-2) sum_j j(m-j)^2 lambda_j=O(m)=o(m sqrt(w)).

For the variance, the perturbation is bounded by a constant times

    tau^(-1) sum_j j^2(m-j)lambda_j=O(m^2 sqrt(w)),

which is o(m^2 w). These follow from the same polynomial-weight boundary sums. Taylor derivatives remain uniformly bounded by constants times lambda_j because every perturbation is o(1).

We now apply, and justify, the bounded-displacement version of the one-dimensional Fourier estimate from gaussian.md:

    P_t(S=R)=(1+o(1))/(m sqrt(2pi w q(a)))
                 * exp(-I(a)^2 t^2/(2q(a))).                  (4)

To see its uniform applicability, on the last floor(w) consecutive j the parameters lambda'_j stay bounded above and away from zero. The identical two-atom and Dirichlet-kernel argument bounds minor arcs by exp(-c m/log^3 m), and the intermediate arc by a Gaussian bound. Center the characteristic function at its new mean. Its variance has (3), and its normalized third-cumulant remainder is O(w^(-1/2)), since all lambda'_j/lambda_j=1+o(1). On theta=u/(m sqrt(w)) the centered characteristic function converges uniformly on bounded u intervals to exp(-q(a)u^2/2). The phase for inversion at R converges to exp(i I(a)t u). Gaussian domination on the central arc and the minor-arc bounds permit integration. Its integral is the positive Gaussian density in (4). This also proves uniformity for compact a,t, by the same uniform bounds, and works when the modified mean is not an integer.

At t=0 this gives P(S=R)~1/(m sqrt(2pi w q(a))). Combining (2), (4), and the exact change-of-measure identity

    E[exp(t(D-bar D)/tau)|S=R]
      = E exp(t(D-bar D)/tau) * P_t(S=R)/P(S=R)

proves (1). Thus conditioned D has a Gaussian limit and all fixed absolute moments after centering by its unconditioned bar D and scaling by tau. Moment convergence follows from uniform boundedness of the mgfs at fixed positive and negative t, not merely convergence of characteristic functions. In particular conditioning can shift its mean only by o(tau); a finite-size mean correction need not be guessed.

Equation (1) is uniform in the ranges needed below. It also implies a uniform bound on E[exp(t0 |D-bar D|/tau)|S=R] for a fixed t0>0, throughout any such compact a range.

## 3. Exact discrete variation of the conditional center

For m in a sufficiently small fixed window |m-m0|<=epsilon m0/log m0, let a_m be the unique exact saddle mu_m(a_m)=n. The preceding Gaussian proof establishes that a_m stays in a fixed compact neighborhood of kappa, and a_m->kappa uniformly on |m-m0|<=A sqrt(m0/log m0).

Define

    d_m(a)=sum_{j=1}^m (m-j)q((a m)^(j/m)/j),
    b_m=m+[R+d_m(a_m)]/m=m+sum_j q((a_m m)^(j/m)/j).

Thus b_m is the natural exact-saddle conditional center of L at M=m; b_m0=c_n. The size identity is exact:

    L=b_m+(D-d_m(a_m))/m when S=R.                             (5)

We need its discrete variation on the smaller total-cycle scale. A continuous m derivative without the new boundary factor would not suffice.

First, uniformly on compact a intervals,

    d_{m+1}(a)-d_m(a)=o(m/log m).                              (6)

Indeed, write A_m=log(am)/m and change x from exp(A_m) to exp(A_{m+1}) in the first m factors. At fixed weights m-j, the derivative of their D mean with respect to log x is Cov(D,S). Since A_{m+1}-A_m=-(log m)/m^2(1+o(1)), this contributes

    -I(a)m/log m(1+o(1)).

Increasing each of the first m weights from m-j to m+1-j adds their new K mean, I(a)m/log m(1+o(1)). The added j=m+1 factor has D weight zero. These two leading contributions cancel, proving (6), with uniform errors.

The exact derivative with respect to log a is

    d d_m(a)/d log a=Cov(D,S)/m
        ~I(a)m^2/log^2 m.                                    (7)

The exact-saddle variation, from the already proved discrete mu increment and its derivative, is uniformly

    log(a_{m+1}/a_m)=-(log m)/(q(a_m)m)(1+o(1)).                (8)

For clarity, mu_{m+1}(a_m)-mu_m(a_m)=m(1+o(1)), while d mu_{m+1}/d log a~q(a_m)m^2/log m; the mean value theorem gives (8). Its shift is small, so the uniform derivatives apply throughout the intervening a interval.

Combining (6)-(8) gives, along the exact saddles,

    d_{m+1}(a_{m+1})-d_m(a_m)
       =-I(a_m)m/[q(a_m)log m]+o(m/log m).                    (9)

Finally b_m=n/m+(m-1)/2+d_m(a_m)/m. The exact increment of the first two terms is

    1/2-n/[m(m+1)]=-R/[m(m+1)]
        =-I(a_m)/log m+o(1/log m).

The denominator change in d_m/m is O(1/log^2 m), and (9) supplies the leading numerator change. Therefore

    b_{m+1}-b_m
       =-I(a_m)(1+1/q(a_m))/log m+o(1/log m),                 (10)

uniformly throughout the fixed epsilon-window. In particular, on the bounded Gaussian window, with s=sqrt(m0/log m0),

    (b_{m0+k}-c_n)/(s/log m0)
        =-(I/v)(k/s)+o(1),   |k|<=A s,                        (11)

uniformly. On the full epsilon-window the absolute center displacement is at most a constant times |k|/log m0. No uncancelled integer boundary term is omitted in these estimates.

## 4. Mixture, covariance cancellation, and moments

Conditioned on M=m, the multiplicity-vector law is exactly the product law conditioned on S=R: its tilt factor x^R cancels on that event. Thus (1) and (5) apply directly to the original permutation model.

Use s=sqrt(m0/log m0) and r=s/log m0. For |k|<=A s, the conditional law of

    (L-b_m)/r

converges uniformly to N(0,B), because tau_m/m~r and a_m->kappa. Equations (11) and the previous M Gaussian show joint convergence of

    ((M-m0)/s, (L-c_n)/r)

on bounded first-coordinate windows to the distribution of

    (X, -(I/v)X+Z),

where X~N(0,v), Z~N(0,B), and X,Z are independent. One can verify independence in the representation by factoring the limiting conditional characteristic function; it is not asserted for the finite-n variables.

For completeness, tightness and moment control persist after this conditioning. In the fixed epsilon-window, (1) provides a uniform exponential-moment bound for (L-b_m)/(tau_m/m). The ratios (tau_m/m)/r are bounded, and (10) bounds |b_m-c_n|/r by A|m-m0|/s. The Gaussian majorant for M in gaussian.md therefore bounds every fixed mixed absolute moment in this window, and makes its tails uniformly integrable. Outside the epsilon-window, the probability is exp(-c h/log h); the deterministic bounds M<=h and L<=n make every fixed scaled moment contribution negligible. This also extends the joint convergence from bounded windows to the whole law, and proves convergence of all stated moments.

The covariance matrix of the displayed limiting pair is

    Var X=v,
    Cov(X,-(I/v)X+Z)=-I,
    Var(-(I/v)X+Z)=I^2/v+B=2J+I^2.

The cancellation in the last equality is essential: B=2J-I^2/Q and 1/v=(1+Q)/Q. Since s^2~h/log h and r^2~h/log^3 h, these give the theorem, including Cov(M,L)~-I h/log^2 h. Strict positivity B>0 was established in Section 1, so no degenerate Gaussian direction has been assumed.

## Scope

The theorem concerns the original uniform admissible permutations, not just an unconditioned product model. Conditioning is justified by a relative one-dimensional Fourier point-mass estimate under a real D mark. Only the previously established one-dimensional minor-arc argument is used; no unworked two-dimensional arithmetic hypothesis is needed. All centers are explicit finite sums with a unique scalar saddle root. No editorial submission or novelty claim beyond this checked model is made.
