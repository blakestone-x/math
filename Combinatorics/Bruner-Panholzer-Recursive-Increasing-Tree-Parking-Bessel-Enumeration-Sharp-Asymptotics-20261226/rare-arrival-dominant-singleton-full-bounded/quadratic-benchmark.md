# Independent-exact quadratic benchmark and relative state check — dominant singleton parking

Companion to 24426B SHA9c35f7f6575829345979988f83522a1ce2a4325118302ed45963183f4a8ad15e frozen source Author check requested by root, not independent reviewer certification. No separate result count.

For a(t)=1+t+epsilon t², 0<epsilon<1/4, set D=sqrt(1-4epsilon), theta=(1-D)/2, psi=(1+D)/2. Exact root/slope as in main paper, and the exact shifted Borel transform is
 B(kappa+z)/C = [exp(-psi z)-exp(-theta z)]/D.
Thus every derivative m>=0 satisfies exact
 B^(m)(kappa+z)/C = [(-psi)^m exp(-psi z)-(-theta)^m exp(-theta z)]/D.
For epsilon<=0.1, D>=sqrt(0.6), and psi,theta in (0,1). The right-side absolute value is at most 2 exp(|z|)/sqrt(0.6) for ALL m and all complex z, no dependence on epsilon or kappa. This independently confirms the main proof's uniform relative ODE bound in the explicit canonical family, even epsilon exponentially smaller than x.

For fixed s and u, using w=kappa/x-s:
 - Exact normalized tail N[z0-Z(w)] = [exp((1+psi x)s)/(1+psi x)-exp((1+theta x)s)/(1+theta x)]/(xD).
 - Exact B(xw)/(Cx) = [exp(psi xs)-exp(theta xs)]/(xD).
 - Exact S(w,u)/(Cx) = [exp(psi xs)/(1+psi xu)-exp(theta xs)/(1+theta xu)]/(xD), by independent summation of two geometric derivative series.
 - Exact S_w(w,u)/(Cx) = [-psi exp(psi xs)/(1+psi xu)+theta exp(theta xs)/(1+theta xu)]/D.
All these hold before taking limits. First formula follows by integrating the exact two exponentials over q in [-s,infinity). The first three are divided differences of smooth functions with arguments psi x and theta x, both in [0,x], hence tend uniformly on compact s,u to e^s(s-1), s, and s-u, respectively, and the fourth tends to -1. This is an independent explicit verification of the normalized tail/overflow estimates (including full tail rather than a truncated integral) with no coupled-rate assumption on x and epsilon. For the tail derivative, f(v)=e^{s(1+v)}/(1+v), so f'(0)=e^s(s-1).

Numerical sanity only (not an exact certificate): 60 cases epsilon={0.01,1e-12,exp(-100),exp(-500)}, x∈{.1,.03,.01,.003,.001}, s∈{.3,1.4,2.5}, u=.2. Used theta=2epsilon/(1+D) for numerical stability and expm1/log1p divided differences. For each x, maximum absolute errors over all epsilon/s:
 x | tail | B | S | S_w
 .1 | 2.1070638536 | .3402541669 | .2884844773 | .2588484477
 .03 | .6048473750 | .0961383628 | .0818472791 | .0714554184
 .01 | .1991663160 | .0315120524 | .0268583358 | .0232685834
 .003 | .0594972297 | .0093984815 | .0080136733 | .0069240410
 .001 | .0198084893 | .0031276058 | .0026670724 | .0023026671
The normalized errors decay proportional to x even for epsilon≈7.1e-218. No attempt to directly represent hugely exponential N in floats.

For the general K-degree proof, the deliberate relative comparison at kappa is d_j I^pB(kappa)<=const C kappa^(p-j+1) for 1<=p<=j-1, because C>=d_j I^(j-1)B(kappa) and I^pB<=kappa^(p-1)/(c(p-1)!), while I^(j-1)B>=const kappa^(j-2). Zero coefficients require no division. Differentiating B'+cB=-Σ d_j I^(j-1)B then bounds all initial-state derivatives through K−1 by O(C), giving uniform matrix-exponential estimate for all derivatives at all complex distances from kappa. This is why full-tail normalized domination is independent of the fact C→0 and kappa→∞; an absolute analytic Cauchy estimate alone would not suffice.
