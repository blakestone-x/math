# Brändle–Chasseigne–Ferreira: compact-support critical-growth conjecture, opposite global existence and corrected exact radius

Two independent cold mathematical/source audits passed; not externally verified. No experiment or device assertion.

## Source and priority

C. Brändle, E. Chasseigne and R. Ferreira, *Unbounded solutions of the nonlocal heat equation*, CPAA 10 (2011), 1663–1686, DOI 10.3934/cpaa.2011.10.1663, https://www.aimsciences.org/article/doi/10.3934/cpaa.2011.10.1663; latest accessible arXiv primary https://arxiv.org/abs/1001.2541v2 and PDF https://arxiv.org/pdf/1001.2541v2. The compact-support conjecture also appears in v1 p2 after Theorem 1.1, https://arxiv.org/pdf/1001.2541v1. The source assumes a nonnegative symmetric continuous probability density J on R^N. Equation (1.1) is u_t=J*u-u. Theorem 1.1 establishes existence below and nonexistence above the r log r scale for radial compact support. Immediately after Theorem 1.2 (p.3) they explicitly conjecture that finite-time blowup for critical Gaussian-kernel growth extends to compactly supported kernels. Remark 5.5(iii), p.16, specifies exp[(1/ρ)|x| log|x|], where ρ is the support radius. This internally audited proof answers precisely that compact-support conjecture in the negative, even with an arbitrary O(|x|) in the exponent. The exact corrected radius below resolves much larger growth classes. The journal bibliographical landing page was accessible; PDF export endpoint was not, so literal pinpoint is to arXiv v2 (25 February 2010), not a claim about changes in the typeset edition.

The earlier Brändle–Chasseigne work *Large deviations estimates for some non-local equations. General bounds and applications*, arXiv:0909.1467v1 https://arxiv.org/pdf/0909.1467 §4 Theorem 4.2, establishes the leading R log R scale for bounded-data domain truncation (not the critical blowup radius). Its §7 final paragraph also states the r log r optimal-class scale informally, directing readers to the present source. Explicitly credit that leading scale, as well as source Eq. (2.2) for the Poisson convolution series. No assertion that those mechanisms are new. Search on 1001.2541, title and exact terms returned the original article/preprint, related large-deviation and other nonlocal-heat work; no matching corrected critical-growth theorem found. Exact live GitHub code search 1001.2541 returned zero paths. WRS, LTS, certXiv and AIProofWatch indexed searches with exact identifier returned no direct matches. Priority is provisional; source version and library checks should be repeated before release.

## 1. Source conjecture is false for every density with bounded support

Let X_i iid with distribution J and |X_i|≤ρ almost surely, ρ>0. Put Y_i=X_i/ρ, S_n=sum Y_i, Δ_i=1-|Y_i|. Suppose P(Δ=0)=0, automatic for every absolutely continuous J in finite-dimensional Euclidean space. For every locally bounded f with

|f(x)|≤ C exp[(|x|/ρ)log(|x|/ρ)+B |x|/ρ]

for large |x|, the minimal solution for f≥0, and the natural signed convolution solution for signed f, is finite for all t≥0 and locally bounded. This includes all source critical f(x)=exp[(|x|/ρ)log|x|+O(|x|)] and gives global existence rather than a finite blowup time. For continuous f the solution is continuous in x,t and differentiable in t. No radiality or symmetry needed for the estimate; use the signed increments selected by the convolution convention.

Proof. Choose a nonnegative increasing smooth comparison h(r)=r log r+B r for all sufficiently large r, with harmless bounded modification near zero, write a=|x|/ρ and m=n+a. Then |x/ρ+S_n|≤m−D_n, D_n=sum Δ_i. On D_n≤n/2, for all sufficiently large n, h'(r)≥(1/2)log n for r between m−n/2 and m. By monotonicity and the mean-value bound,

exp h(|x/ρ+S_n|) ≤ exp h(m) exp[−D_n(log n)/2].

On D_n>n/2 use exp h(m−n/2)≤exp h(m) n^(−n/4). Thus, uniformly for a in a fixed compact interval,

E exp h(|x/ρ+S_n|) ≤ exp h(m) ( [E exp(−Δ log n/2)]^n + n^(−n/4) ).

Since exp h(m)^(1/n) / n→e^B and (n!)^(1/n)/n→e^(−1), dominated convergence E exp(−Δ log n/2)→0 gives

lim [ E exp h(|x/ρ+S_n|)/n! ]^(1/n)=0.

Hence u=e^(−t) sum_n (t^n/n!) E f(x−ρ S_n) is absolutely locally uniformly convergent on every bounded x,t set, as are time derivatives of every fixed order (ratio n factors polynomial). Convolution with J passes through sum by local uniform absolute majorants on enlarged balls. Direct differentiation gives PDE and initial condition. For continuous f use continuity of each term and local uniform convergence. For merely locally bounded measurable f solution is pointwise time differentiable with its own initial trace and spatial measurable; no spatial continuity of the n=0 term asserted. For f≥0, this is minimal among nonnegative locally bounded integral solutions by iteration of e^t u(t)=f+int_0^t J*(e^s u(s)) ds and Tonelli. Thus no finite-time divergence of minimal solution occurs. In particular f(x)=exp[(|x|/ρ)log(|x|/ρ)] outside a ball and smooth bounded positive continuation inside is an explicit universal counterexample fitting every source continuous radial density.

## 2. Exact power-series radius: the projection endpoint deficit law

Normalize radius to 1, i.e. replace x by x/ρ and the law by Y. For this section assume radial J whose support reaches radius 1. Fix a unit vector e and let L(s)=E exp[−s(1−e·Y)]; radiality makes it independent of the selected direction. Since the essential supremum of e·Y is 1, for each δ>0 the probability P(1−e·Y<δ)>0. Consequently log L(s)=o(s). Moreover for each bounded c, uniformly over |c|≤C, L(s+c)/L(s)→1: under the tilted law density exp[−s(1−e·Y)]/L(s), the deficit tends to zero in probability, by comparing the mass above δ to that below δ/2. Bounded support and bounded c give the uniform conclusion.

Take h:[0,∞)→R increasing, convex and C^1, with h'(r)~log r as r→∞ and h'(n)−h'(n/2) bounded uniformly for large integers n. Assume f(y)=exp[h(|y|)] (or multiply by factors bounded above and below positive constants, or asymptotic log f=h(|y|)+o(|y|) uniformly in direction). Then at every x in a fixed compact set,

[E f(x+S_n)]^(1/n) = exp[h(n)/n] L(h'(n)) (1+o(1)).                 (A)

For exact h the proof gives uniform error in compact x. General o(r) perturbations follow by comparisons with h±εr (modify near zero harmlessly), then ε↓0; if h−εr not increasing/convex globally, modify on a fixed bounded interval, retaining inequalities up to constants.

Lower bound at x=0: h(|S_n|)≥h(n)+h'(n)(|S_n|−n)≥h(n)+h'(n)(e·S_n−n), by convexity and h'≥0. Exponentiation and independence give exp h(n)L(h'(n))^n. At bounded x the same argument inserts exp[h'(n)e·x], an exp[O(log n)] factor. Upper bound: choose a spherical net of Euclidean mesh n^-1, cardinality O(n^N). For |S_n|≥n/2, select net direction with e_j·S_n≥|S_n|−O(1/n). For x bounded by M, |x+S_n|≤n+M, and on this range, writing m=n+M, slope bounded below by h'(n/2) on [n/2,m]. The deficit estimate gives

h(|x+S_n|)≤h(m)−h'(n/2)(n−|S_n|)

when |S_n|≥n/2 (because |x+S_n|≤|S_n|+M). Bound the exponential of n−|S_n| by max over the net of exp[−h'(n/2)(n−e_j·S_n)] times exp[O(log n/n)]. Sum and take expectation to get exp h(m) O(n^N) exp[O(log n/n)] L(h'(n/2))^n. On |S_n|<n/2, estimate exp h(n/2+M)≤exp h(m) exp[−c n log n]. Comparing to the main lower bound using log L(h'(n))=o(log n) shows this term negligible. h(m)−h(n)=O(log n), and bounded slope difference and the tilt lemma give L(h'(n/2))/L(h'(n))→1. Taking nth roots proves (A). The upper/lower signs work identically for x−S_n because radial law is symmetric.

It follows that the radius Tc of the positive convolution series is exactly

Tc = [ limsup_n { exp[1+h(n)/n] L(h'(n))/n } ]^(-1),

with inverse conventions 0↔∞. This formula is independent of x. For every t<Tc the series gives a solution locally uniformly in x and bounded time intervals, by root test, differentiating and convolving as above. For every t>Tc positive terms fail to tend to zero along a subsequence, so no nonnegative locally bounded integral solution exists at that time (minimality lower bound). At t=Tc the radius formula by itself does not assert convergence. If f is prescribed only up to bounded or subexponential factors the same open-interval radius holds. Thus even when endpoint statistics are not regularly varying, the true critical class is governed by one directional endpoint Laplace transform, not merely support radius.

## 3. Explicit sharp logarithmic phase transition

Assume endpoint deficit F(z)=P(1−e·Y≤z) satisfies F(z)~A z^ν as z↓0, with A>0, ν≥0 (ν=0 includes an atom but not original densities). Then L(s)~K s^(−ν), K=A Γ(ν+1), by integration by parts and dominated scaling (split small z and exponentially negligible remainder). For

h(r)=r log r + a r log log r + b r

for large r (any finite real a,b), extend increasing convex smoothly on bounded sets. It has h'(n)=log n+1+a log log n+b+a/log n and h'(n)−h'(n/2)=O(1). Formula (A) gives exact nth-root rate

[E f(x+S_n)/n!]^(1/n) ~ e^(1+b) K (log n)^(a−ν).

Therefore all t are allowed if a<ν; no nonnegative solution at any t>0 if a>ν; and for a=ν finite positive radius Tc=e^(−1−b)/K. In the last case the existence of endpoint at exactly Tc depends on finer tail and data and is not asserted in general. Perturbations log f=h+o(r) leave open-interval radius unchanged.

When ν>0 and additionally L(s)=K s^(−ν)(1+O(1/s)) (e.g. endpoint density power law with relative O(z) error), and log f=h+O(log r), the boundary t=Tc is finite and locally uniformly convergent for exact h. Indeed the upper bound from the proof of (A) uses h'(n/2)=log n+ν loglog n+O(1); hence

log L(h'(n/2))=log K−ν loglog n−ν² (loglog n)/(log n)+O(1/log n).

Substituting the upper bound and Stirling at t=Tc yields log of nth summand ≤−ν² n loglog n/log n+O(n/log n), uniformly on bounded x. Polynomial factors are harmless. The small-|S_n| term is negligible. Thus series converges even at Tc (all finite time derivatives from the left likewise). It cannot extend to t>Tc. This distinguishes finite radius from divergence as t↑Tc: in this common exact-data case there is no divergence from below, although positive continuation is impossible.

## 4. Geometric endpoint exponent and constant for common compact kernels

Suppose radial density J_1(y)=j(|y|) on the unit ball satisfies j(r)~c(1−r)^κ near 1, with c>0 and κ>−1. In the source continuous setting κ>0 is natural. For the endpoint longitudinal deficit z, write y=(1−u,v), v∈R^(N−1), 0≤u≤z. The radial norm is 1−u+|v|²/2+O(u²) for |v|≤sqrt(2u); using w=v/sqrt(2u), 1−|y|=u(1−|w|²)(1+O(u)) uniformly after using the exact identity 1−|y|=(2u−u²−|v|²)/(1+|y|) and the exact rescaling v=sqrt(2u−u²)w. Then endpoint density (the derivative of F at u) is asymptotic

c 2^((N−1)/2) u^(κ+(N−1)/2) ∫_{B_(N−1)}(1−|w|²)^κ dw
= c (2π)^((N−1)/2) Γ(κ+1)/Γ(κ+(N+1)/2) u^(κ+(N−1)/2).

Integrate to get ν=κ+(N+1)/2 and K=c (2π)^((N−1)/2)Γ(κ+1), including N=1 with zero-dimensional integral 1. If j(r)=c(1−r)^κ(1+O(1−r)), the asymptotic has relative O(u), hence L(s)=K s^(−ν)(1+O(1/s)), proving boundary inclusion described above. For original radius ρ, scale density j_1(r)=ρ^N J(ρr), so use its endpoint c rather than unscaled c.

For example the actual continuous radial probability density proportional to (1−|y|²)^κ on unit ball with κ>0 has normalization Γ(1+κ+N/2)/(π^(N/2)Γ(κ+1)), hence c=2^κ times that constant and K=2^(κ+(N−1)/2) Γ(1+κ+N/2)/sqrt(π). For any b∈R the true corrected finite horizon is e^(−1−b)/K for the exact critical loglog exponent a=κ+(N+1)/2. Source's r log r data have a=0, strictly below this exponent and therefore global.

## Scope and verification

- Universal negative answer to original compact-support density conjecture; source uses radial continuous kernels, proof of global existence is stronger.
- Separate exact criterion covers radial kernels, including general endpoint deficit laws and all compact-radius radial probability measures with endpoint support. No claim arbitrary nonradial endpoint equality.
- Endpoint inclusion only with quantitative Laplace remainder and growth-data O(log r), not general regularly varying law.
- No claim uniqueness across unrestricted rapidly growing classes. Minimality for nonnegative solutions is directly shown.
- The source leading support scale, its convolution representation and earlier leading large-deviation scale are prior. The distinct result is strict universal critical global existence plus exact endpoint-based convergence radius and loglog phase.
- Two independent internal cold audits verified support-radius normalization, direction-net slope, all-time convergence and minimality, and the endpoint expansion; see Audit-A.md and Audit-B.md. Exact source scope verified in arXiv v2, not journal typeset text.
