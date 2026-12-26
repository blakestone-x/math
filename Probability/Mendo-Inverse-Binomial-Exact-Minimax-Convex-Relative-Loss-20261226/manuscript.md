# Exact minimax inverse binomial estimation under convex normalized losses

**Research preprint.** This mathematical argument has undergone independent internal AI-assisted review. It is not formally verified or externally peer-reviewed, and research priority remains provisional. Luis Mendo, *Asymptotically optimum estimation of a probability in inverse binomial sampling under general loss functions*, Journal of Statistical Planning and Inference (2012), arXiv:1001.3084v3, §4.2, explicitly leaves open whether the estimator with asymptotically optimal numerator and denominator N−1 globally attains the minimum possible worst-case normalized mean absolute error. We prove this for every r≥2, and more generally show that all convex normalized losses have monotone risk for every such numerator. Whenever the source's asymptotic minimax lower bound applies, this gives a globally minimax estimator. The asymmetric linear-linear and inverse-linear losses of Mendo's separate follow-up admit exact minimax choices as well.

## 1. Model and exact theorem

Fix integer r≥2. In iid Bernoulli(p) trials, with unknown p∈(0,1), let N be the trial count until the rth success, so

    P(N=n)=C(n−1,r−1)p^r(1−p)^(n−r), n≥r.

For any fixed Ω>0 use estimator phat=Ω/(N−1). A normalized loss L:(0,∞)→[0,∞) is evaluated at phat/p; define risk

    η_Ω(p)=E L(Ω/[p(N−1)]).

This follows the source's exact model and conventions. The theorem is:

**Theorem.** For every finite nonnegative convex L on (0,∞) and each fixed Ω>0, write Z_r for a rate-one Gamma random variable with shape r. If E L(Ω/Z_r)<∞, then η_Ω(p) is nonincreasing on (0,1), and

    sup_(0<p<1) η_Ω(p)=lim_(p↓0) η_Ω(p)=E L(Ω/Z_r).             (1)

Under the assumptions of Mendo's Theorem 3, if this Gamma expectation is minimized at Ω*=Ω*(L,r)>0, the estimator Ω*/(N−1) therefore minimizes sup_p risk among all possibly randomized estimators in that theorem's class. No new assumption that the alternative estimators share reciprocal form is made. The source's asymptotic lower theorem is credited in this last claim.

In particular, for normalized absolute error L(x)=|x−1| choose Ω* to be the unique median of Z_(r−1). Then

    sup_p E|phat−p|/p = 2 exp(−Ω*) (Ω*)^(r−1)/(r−1)! ,          (2)

and strict inequality to this supremum holds at each p∈(0,1). This is exactly the open claim in §4.2, including r=2. We also derive the asymmetric version below.

## 2. Exact size-bias change of measure

Put k=r−1 and q=1−p. Let M be the trial count until the kth success for the same Bernoulli parameter p (a new conceptual random variable, no joint coupling with N needed). With m≥k, the ratio of their probabilities is

    P(N−1=m)/P(M=m)
      = [C(m,k)p^(k+1) q^(m−k)]/[C(m−1,k−1)p^k q^(m−k)]
      = pm/k.

Thus for every nonnegative measurable L,

    η_Ω(p)=(1/k) E[(pM)L(Ω/(pM))].                            (3)

This exact size-biased transformation is the key. It removes the reciprocal from normalized absolute error, and turns general convex relative loss into a convex perspective. In particular define

    F_Ω(x)=x L(Ω/x),   x>0.

If x,y>0, 0≤θ≤1, and z=θx+(1−θ)y, then Ω/z is the convex combination of Ω/x and Ω/y with weights θx/z and (1−θ)y/z. Convexity of L gives

    F_Ω(z) ≤ θF_Ω(x)+(1−θ)F_Ω(y).

Consequently F_Ω is finite, nonnegative, continuous and convex on (0,∞).

## 3. Exact convex order for scaled geometric sums

Let G_p count Bernoulli(p) trials up to the first success, supported on positive integers. X_p=pG_p has mean one. For a real threshold t≥0, decompose uniquely t=jp+a with j=floor(t/p)≥0 and 0≤a<p. The survival probability P(G_p>j)=q^j and the memoryless property imply

    E[(X_p−t)_+]=q^j(1−a).                                   (4)

Indeed, only G_p≥j+1 contributes, and conditional on that event G_p−j is an independent geometric in distribution, of mean 1/p; since a<p every resulting difference is positive. For t<0 the same stop-loss expectation equals 1−t.

For fixed t>0 the function in (4) is continuous in p, including at t/p integer (the adjacent formulas agree because 1−p=q). On every open interval with j constant, differentiation gives

    d/dp [(1−p)^j(1−t+jp)]
       = j(1−p)^(j−1)[t−(j+1)p] ≤ 0.

For j=0 the function is constant, with derivative zero. On any compact subinterval of p∈(0,1), only finitely many integer-change points occur. Hence (4) is nonincreasing in p on (0,1).

For E a mean-one exponential, its threshold expectation is exp(−t) at t≥0, and 1−t at t<0. Since 1−p≤exp(−p), 1−a≤exp(−a), (4) is at most exp(−t), with strict inequality for every t>0: at least one of j≥1 or a>0 holds and the corresponding elementary exponential inequality is strict. These facts prove the stop-loss comparison, with equal means,

    X_p2 ≤cx X_p1 ≤cx E    if 0<p1≤p2<1.                   (5)

Here ≤cx means comparison of expectations of convex functions whenever defined. For completeness, the equal-mean stop-loss test implies convex expectation comparison even for finite convex functions on the open positive half-axis with unbounded behavior at zero or infinity. Any finite convex function on that interval is the pointwise supremum of a countable family of affine minorants, for example supporting lines at rational positive x. Enumerate them, starting with one fixed line, and take the maximum of the first m. Such finite convex piecewise-linear functions on the real line are an affine term plus a finite nonnegative linear combination of (x−t)_+ terms. Thus each has ordered expectations by equal means and stop-loss. Subtract the first common affine line and pass to the limit by monotone convergence. All random variables considered have finite means and positive values almost surely. This proves precisely the needed general convex-order criterion without a hidden boundedness assumption on F_Ω.

Independent sums preserve (5): for a stop-loss or any suitable convex function of a sum, condition on the independent remaining summands; the conditional function is convex as a function of the variable being replaced. Replacing one variable at a time yields the inequality; for the stop-loss functions this argument requires only integrability of the sums, and then the just-proved criterion applies to arbitrary convex F_Ω. The variable M is the sum of k independent G_p, so

    p2 M_(p2) ≤cx p1 M_(p1) ≤cx Z_k.                        (6)

The last sum consists of k independent rate-one exponentials. Equation (3) now gives monotonicity and upper bound by (1/k) E F_Ω(Z_k). The Gamma density size-bias relation z f_k(z)/k=f_(k+1)(z) makes this bound exactly E L(Ω/Z_r).

For the limit, there is an explicit coupling with independent E_i~Exp(1): write G_p,i=ceil(E_i/[-log(1−p)]). These have the required geometric law, since P(G_p,i>j)=exp(j log(1−p))=q^j (integer ties have probability zero). Since p/[-log(1−p)]→1 and rounding alters pG by at most p, p sum G_p,i→sum E_i=Z_k almost surely as p↓0. The nonnegative continuous F_Ω and Fatou imply

    E F_Ω(Z_k) ≤ liminf_(p↓0) E F_Ω(pM).

Together with the finite upper bound from (6) this proves (1), even without a separate uniform integrability argument. This establishes the global upper bound and attainment as a limit for all convex normalized losses in the stated integrability class.

## 4. Exact minimax normalized absolute error and asymmetric extension

Take L(x)=|x−1|, so F_Ω(x)=|Ω−x| convex. Formula (3) becomes η_Ω(p)=E|Ω−pM|/k. Our theorem proves its exact global supremum equals E|Ω−Z_k|/k, and the unique minimum over Ω>0 is the unique median Ω* of Z_k (its positive continuous density gives strict monotonic CDF). Mendo §4.2 gives precisely this median condition in terms of his incomplete Gamma function, Eq. (24)–(23). His Theorem 3 applies to this loss (as explicitly established there), so every randomized or nonrandomized alternative has limsup_(p↓0) risk at least the minimal asymptotic Gamma risk. Since worst-case risk dominates limsup, ours attains that lower bound globally. This proves the conjecture.

To see strict inequality at every interior p, replace all but one of the k variables in the pM sum by independent exponentials using convex order. For the last comparison condition on their sum U (if k=1, U=0). At threshold Ω−U>0, the stop-loss inequality to the last exponential is strict by (4)–(5); this event has positive probability for Ω>0 since U has positive Gamma density on (0,∞), or is identically zero if k=1. For t≤0 the stop-loss expectations agree. Thus E[(pM−Ω)_+]<E[(Z_k−Ω)_+]. Equal means and identity |x−Ω|=2(x−Ω)_+−(x−Ω) give the strict asserted risk inequality. This strict argument is stronger than the non-strict general convex result, and does not assume p is small.

For positive underestimation and overestimation slopes a,b define L(x)=a(1−x)_++b(x−1)_+. Then F_Ω(x)=a(x−Ω)_++b(Ω−x)_+, and the unique minimizer is the quantile Ω* satisfying P(Z_k≤Ω*)=a/(a+b). The source Theorem 3 lower bound applies: the loss is continuous and piecewise linear with one minimum; its small-x behavior is asymptotic to a, large-x behavior to bx, exponents 0 and 1<r, and the two sides of Assumption 4 follow from its strictly negative and strictly positive linear slopes. Thus the exact minimax risk is

    R*=(a+b) exp(−Ω*) (Ω*)^k/k! .                           (7)

To evaluate this, set F=P(Z_k≤Ω*). Integration by parts in the Gamma integral gives E[Z_k; Z_k≤Ω*]=k(F−exp(−Ω*)(Ω*)^k/k!). It follows

    E[a(Z_k−Ω*)_+ + b(Ω*−Z_k)_+]
      = a(k−Ω*)+(a+b)[Ω*F−kF+k exp(−Ω*)(Ω*)^k/k!]
      = k(a+b) exp(−Ω*) (Ω*)^k/k!.

Divide by k. The symmetric a=b=1 specialization proves (2). Strict inequality at each p follows from the same stop-loss argument. For completeness the 2012 follow-up (arXiv:1009.2022) also considers inverse-linear loss L(x)=a(1/x−1) on x≤1 and b(x−1) on x≥1. It is convex on all positive x because each branch is convex and the derivative jumps upwards from −a to b at 1. Its small-x exponent is −1, large-x exponent 1, hence integrable against the Gamma law for r≥2. It satisfies the source asymptotic hypotheses as above (the small-x behavior is a/x, and the increasing branch is linear), and its limiting risk is uniquely minimized at a positive Ω*: the derivative at Ω is

    (1/k)[ b P(Z_k<Ω) − a Ω^(−2) E(Z_k²; Z_k>Ω) ].

This follows by differentiation of the perspective F_Ω(z): for z<Ω it is b(Ω−z) and for z>Ω it is a(z²/Ω−z); both agree at z=Ω. The derivative is strictly increasing in Ω, from −∞ to b/k. The Gamma tail integrals are finite and differentiation is dominated on compact positive Ω intervals by a fixed multiple of 1+Z_k². Thus the root is unique. Formula (1) with this numerator gives exact minimax (not just approximate minimax), with exact Gamma expectation as the value. No closed-form elementary root is claimed.

## 5. Scope, known results and practical relevance

The model assumes fixed number r of successes, independent Bernoulli trials with unknown constant p, and normalized loss of the estimator. Mean-square-error optimum for r≥3 is already Mendo's Proposition 4; it also follows from the present general bound but is not claimed a new discovery. The source's asymptotic minimax lower bound and Gamma limit are prior; the extension here is the exact size-bias and scaled geometric convex-order mechanism making their asymptotically optimal reciprocal estimator globally optimal under convex losses, including the explicit open normalized MAE claim. The same author's TEST (2012), arXiv:1009.2022, studies asymmetric linear-linear and inverse-linear losses, but its displayed optimality results are approximate or asymptotic in r, not the present exact minimax bound for all r≥2. This can guide guaranteed relative-error sizing in inverse-binomial Monte Carlo or testing, but no claim of optimality over other stopping rules, deterministic trial caps, dependent trials, or arbitrary nonconvex loss follows. The confidence interval loss (discontinuous) is not covered by convexity.

We directly checked primary source arXiv:1001.3084v3 §4.2, pp. 8–9, Theorem 3 and related hypotheses; arXiv:1009.2022 abstract, §1 and §3 confirm the distinct approximate minimax follow-up. Searches on 26 December 2026 by exact source ID, author and normalized absolute error, geometric/exponential convex-order and inverse-binomial minimax found the source, Mendo's 2009 unbiased estimator bound arXiv:0904.3812, his asymmetric follow-up, and unrelated minimax estimation papers, no equivalent exact theorem identified. The literature search was limited and cannot establish priority.

References:
- L. Mendo, Asymptotically optimum estimation of a probability in inverse binomial sampling under general loss functions, Journal of Statistical Planning and Inference (2012), https://arxiv.org/pdf/1001.3084, §4.2; Theorem 3.
- L. Mendo, Estimation of a probability in inverse binomial sampling under normalized linear-linear and inverse-linear loss, TEST 21(4), 656–675 (2012), https://arxiv.org/pdf/1009.2022.
- L. Mendo, Estimation of a probability with guaranteed normalized mean absolute error, https://arxiv.org/pdf/0904.3812. Prior unbiased estimator guarantee.