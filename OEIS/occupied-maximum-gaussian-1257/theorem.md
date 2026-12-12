# Gaussian fluctuations of the greatest occupied cycle length

This supplement uses the canonical model, product estimates, and exponential fixed-boundary concentration of the [boundary-layer proof](../occupied-cycle-boundary-layers-1254/proof.md). It does not depend on the LDP supplement, and makes no Gaussian claim for the total cycle count L.

Write phi(z)=(exp(z)-1)/z, q(z)=z/(1-exp(-z))-1, kappa=log2, and

    v=q(kappa)/(1+q(kappa))=(2 log2-1)/(2 log2).

For positive integer m define the explicit real quantity

    mu_m(a)=m(m+1)/2 + sum_{j=1}^m j q((a m)^(j/m)/j).

Let m0=m0(n) be the least positive integer m for which mu_m(kappa)>=n. The definition is well-posed for all n; only sufficiently large n is relevant. Define h=max{m:m(m+1)/2<=n}.

## Theorem

As n tends to infinity,

    (M-m0)/sqrt(v h/log h) => N(0,1).

All absolute moments of every fixed positive order converge to those of the standard normal. Consequently

    E M=m0+o(sqrt(h/log h)),
    Var M~v h/log h.

The exact-sum centering above is essential to the statement: the previously proved first-order approximation h-I h/log h is not asserted accurate on the Gaussian scale.

There is also a local limit uniformly for |k|<=B sqrt(h/log h), for each fixed B:

    P(M=m0+k) = (1+o(1))/sqrt(2 pi v h/log h)
                 * exp(-k^2/(2 v h/log h)).

## 1. Uniform product moments

For x=(a m)^(1/m), set lambda_j=x^j/j. Under the product tilt, independent E_j have probabilities

    P(E_j=e)=lambda_j^e/((e+1)! phi(lambda_j)), e>=0.

Let S_m=sum j E_j, and let sigma_m^2=Var S_m. Uniformly for a in a compact positive interval,

    E S_m~I(a)m^2/log m,
    sigma_m^2~q(a)m^3/log m,
    |cum_r(S_m)|=O(m^(r+1)/log m), r=3,4.

The first estimate was proved in proof.md. For the others use the same boundary Riemann sums: the cumulant of order r of E_j is (lambda d/dlambda)^r log phi(lambda). These functions are O(lambda) near zero and bounded on bounded positive intervals. For variance, the limiting integral is

    int_0^infinity (lambda q'(lambda)) at lambda=a exp(-u) du=q(a).

The factors (j/m)^r tend to one in the boundary window, and the same far-tail estimates apply. The maximum lambda_j is uniformly bounded by convexity of log lambda_j and its endpoint values. These observations also give uniform fourth-order Taylor remainder bounds for the logarithm of the characteristic function when |m theta| is sufficiently small.

## 2. A quantitative lattice flatness lemma

Uniformly for a in a fixed compact positive interval, if E S_m=R is an integer, then for every fixed A<infinity and every integer d with |d|<=A m log m,

    P(S_m=R)=(1+O(log m/m))/(sqrt(2 pi) sigma_m),
    P(S_m=R+d)/P(S_m=R)=1+O(log^3 m/m).

All implicit constants may depend on A and on the compact a interval, but not on m,R,d. This is proved here, rather than assumed from a local limit theorem.

### Minor arcs

Put w=floor(m/log m). For j=m-w+1,...,m, lambda_j lies in a positive compact interval, so both P(E_j=0) and P(E_j=1) exceed a constant c>0. Comparing these two atoms in the squared modulus of a characteristic function gives

    |E exp(i theta S_m)| <= exp(-c sum_{j=m-w+1}^m sin^2(j theta/2)).

For |theta|<=1/m, the sum is at least c w m^2 theta^2. For 1/m<=|theta|<=pi, it is at least c w^3/m^2. Here is the elementary interval estimate used in the second statement:

    sum_{j=J+1}^{J+w} sin^2(j theta/2)
       >= (w-|sum_{r=1}^w exp(i r theta)|)/2
       >= c w min(1,w^2 theta^2),  |theta|<=pi.

The first inequality follows by summing cosines and minimizing over the starting phase. For the second, the Dirichlet-kernel expression is |sin(w theta/2)/sin(theta/2)|. When |w theta|<=1 its deficit from w is bounded below by c w^3 theta^2 by Taylor bounds. For 1<=|w theta|<=4 the ratio to w is uniformly less than one for all large w, from the compact bound |sin u/u|<1 away from u=0. For |w theta|>=4, use sin(|theta|/2)>=|theta|/pi to bound that ratio by pi/4<1. These cover all cases.

Thus the characteristic function outside |theta|<=1/m is at most exp(-c m/log^3 m). Between log(m)/sigma_m and 1/m it is at most exp(-c sigma_m^2 theta^2). These bounds make the Fourier integrals outside the central arc smaller than every power of m, uniformly.

### Central arc

Let chi(theta)=E exp(i theta(S_m-R)), and let k3 be the third cumulant. On |theta|<=log(m)/sigma_m, Taylor expansion gives

    chi(theta)=exp(-sigma_m^2 theta^2/2)
        [1-i k3 theta^3/6+O(B4 theta^4+k3^2 theta^6)],

where B4=O(m^5/log m). This follows by summing fourth-derivative bounds for log phi(lambda_j exp(i j theta)); the functions have no zeros in a uniform small angular neighborhood of the compact positive lambda range, and their derivatives are O(lambda) near zero. On the designated arc |k3 theta^3| tends uniformly to zero, so exponentiation has the stated error bound. The sign of the displayed odd term is immaterial below, but corresponds to i^3=-i.

Fourier inversion at d=0 cancels the odd term. The relative integrated error is

    O(B4/sigma_m^4+k3^2/sigma_m^6)=O(log m/m).

For the difference between inversion at d and at zero, the Gaussian term contributes relatively O(d^2/sigma_m^2), using the cancellation of its sine part. The odd cubic term contributes O(|d k3|/sigma_m^4). The remaining error is O(log m/m), even if simply bounded twice rather than differenced. The minor arcs remain negligible for every d. Therefore the relative difference is

    O(d^2/sigma_m^2+|d k3|/sigma_m^4+log m/m)
       =O(log^3 m/m)

in the asserted range. This proves the lemma.

## 3. Exact neighboring-mass ratios

Suppose m is in a range where R=n-m(m+1)/2>0 and its exact saddle x_m=(a_m m)^(1/m), determined by E S_m=R, has a_m in a fixed compact positive interval. Uniqueness and existence follow from continuity and strict monotonicity of E S_m as x runs from zero to infinity.

Set lambda=x_m^(m+1)/(m+1), and introduce E independently with its tilted phi(lambda) law. The exact factorization G_{m+1}=G_m phi(z^(m+1)/(m+1)) and the shift of the triangular baseline give

    p_{n,m+1}/p_nm
      =lambda phi(lambda)
         * sum_{e>=0} P(E=e)
              P(S_m=R-(m+1)(e+1))/P(S_m=R).

This identity includes the factorial ratio 1/(m+1) and is not a heuristic replacement of coefficients.

Truncate at e<=floor(log m). All shifts then have absolute value at most 2m log m for large m, so Section 2 makes this part of the sum 1+O(log^3 m/m), apart from its discarded probability. For the remaining part use the crude bound P(S_m=s)<=1 and P(S_m=R)>=c/sigma_m. The parameter lambda is uniformly bounded, so

    P(E>log m)<=exp(-c log m log log m).

Multiplying by O(sigma_m)=O(m^(3/2)) is still smaller than any inverse fixed power of m for sufficiently large m. This establishes a relative, not merely absolute, tail estimate in the coefficient ratio.

Since lambda=a_m(1+O(log m/m)), uniformly for compact a_m,

    log(p_{n,m+1}/p_nm)
       =g(a_m)+O(log^3 m/m),
    g(a)=log(exp(a)-1).

## 4. Center and saddle variation

The following two estimates are uniform for a in a compact positive interval:

    mu_{m+1}(a)-mu_m(a)=m(1+o(1)),
    d mu_m(a)/d log a=q(a)m^2/log m (1+o(1)).

The second follows exactly from d log x/d log a=1/m and the variance estimate: the derivative is Var(S_m)/m.

For the first write A_m=log(am)/m. Then

    A_{m+1}-A_m=-(log m)/m^2 (1+o(1)).

Changing x from exp(A_m) to exp(A_{m+1}) in the first m factors changes their residual mean by the integral of Var(S_m) against d log x, namely -q(a)m(1+o(1)). This variance estimate is uniform throughout the short interval: its effective parameter exp(m A)/m differs from a by O(log m/m). The new (m+1)st factor, at x=exp(A_{m+1}), has lambda=a exactly and adds (m+1)q(a). The baseline adds m+1. Their leading terms cancel as claimed. In particular mu_m(kappa) is strictly increasing for sufficiently large m.

It follows that m0 tends to infinity, m0<=h for sufficiently large n,

    mu_m0(kappa)-n=O(m0),
    (h-m0)log h/h -> I(kappa).

The last assertion follows by applying mu_m(kappa)=m(m+1)/2+(I(kappa)+o(1))m^2/log m at the crossing. Define

    s=sqrt(m0/log m0), q0=q(kappa)=2log2-1>0.

Choose a sufficiently small fixed epsilon>0, in particular epsilon<I(kappa)/3. For all |k|<=epsilon m0/log m0 and m=m0+k, the exact a_m exists and lies in a fixed small compact neighborhood of kappa. This follows from the preceding uniform derivative and increment estimates, the intermediate value theorem, and R>0 in this range.

For |k|<=B s, summing the increment estimate and applying the derivative estimate yields uniformly

    log(a_m/kappa)
      =- k log m0/(q0 m0)+o(1/s)+O(log m0/m0).

More explicitly, the summed numerator is n-mu_m(kappa)=-m0 k(1+o(1))+O(m0); the derivative denominator is q0 m0^2/log m0(1+o(1)), because a_m->kappa uniformly on this window. This proves the asserted error after division and shows why the integer crossing error is negligible on the Gaussian scale.

For the larger epsilon-window, the same estimates imply, for |k|>=2, that log(a_m/kappa) has the sign opposite to k and magnitude bounded above and below by positive constant multiples of |k|log m0/m0 (with harmless O(log m0/m0) adjustments near k=0). For negative k the crossing error is at most one increment; for |k|>=2 the preceding increments give the lower bound. These bounds are uniform throughout that window.

## 5. Gaussian shape and tightness

Since g(kappa)=0 and its derivative with respect to log a at kappa equals

    kappa exp(kappa)/(exp(kappa)-1)=2log2=1+q0,

Sections 3 and 4 imply, uniformly for |k|<=B s,

    log(p_{n,m0+k}/p_{n,m0})
        =-k^2/(2v s^2)+o(1),
    v=q0/(1+q0).

To check summation errors explicitly: there are O(s) one-step ratios; their O(log^3 m0/m0) errors total O(log^(5/2)m0/sqrt(m0))=o(1). The saddle error o(1/s) likewise totals o(1). Replacing k(k-1) by k^2 costs O(1/s).

It remains to justify that mass does not escape this local window. In the larger epsilon-window, the sign and magnitude bounds for log(a_m/kappa), together with the ratio error O(log^3 m0/m0), give for all s<=|k|<=epsilon m0/log m0 and sufficiently large n a drift toward m0 of magnitude at least c |k|/s^2 in each neighboring log ratio. Here s/log^2 m0 tends to infinity, so the error is negligible uniformly in this range. Summing outward, and using the already proved bounded ratios on |k|<=s, gives

    p_{n,m0+k}/p_{n,m0}<=A exp(-c k^2/s^2)

through this entire intermediate range. The local Gaussian estimate also gives Z_n>=c s p_{n,m0}. Hence the probability outside B s but within the epsilon-window is bounded by a Gaussian tail integral A' int_{B-O(1/s)}^infinity exp(-c u^2)du.

Outside the epsilon-window the fixed-boundary exponential concentration from proof.md applies, because (h-m0)log h/h->I(kappa). Its probability is at most exp(-c_epsilon h/log h). Thus the normalized laws are tight, and their tails have uniformly vanishing moments of every fixed order: intermediate tails have the Gaussian majorant, and remote tails are exponentially small while |M-m0|/s=O(sqrt(h log h)).

Riemann summation of the local shape, first over |k|<=B s and then letting B tend to infinity, now gives

    Z_n/(s p_{n,m0})->sqrt(2 pi v).

This proves the local limit, the central limit, and convergence of all fixed absolute moments. Since s^2~h/log h, the theorem has the stated scale. First and second moment convergence yield E M=m0+o(sqrt(h/log h)) and Var M~v h/log h.

## Scope and audit emphasis

This is a classical asymptotic proof with an explicit deterministic center, not numerical fitting. The lattice flatness bound is proved uniformly for exact integer tilted means. Large extra multiplicities in the neighboring coefficient identity are controlled after division by the central point mass. The baseline and added-factor terms in the center increment are both retained; their leading q(a)m terms cancel. No centering accuracy on the Gaussian scale is asserted for a truncated elementary expansion. No statement about Gaussian fluctuations of L is made.
