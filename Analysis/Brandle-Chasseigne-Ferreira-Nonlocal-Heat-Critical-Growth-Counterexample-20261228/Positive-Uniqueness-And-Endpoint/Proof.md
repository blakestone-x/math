# Positive solution uniqueness and both behaviors at the exact corrected finite radius

Independently internally audited complement to the compact-support critical conjecture and arbitrary-law endpoint-radius manuscripts; no external claim. The endpoint-density examples were independently suggested by hypercube lane after its cold mathematical reconstruction; credit this contribution.

## 1. Unrestricted positive uniqueness on open time intervals

Let J be any nonnegative probability measure of compact support, symmetric if desired. Suppose u≥0 is a locally bounded nonnegative integral solution u(t)=e^(-t)f+int_0^t e^{-(t-s)}J*u(s) ds on [0,Tmax), with initial f≥0. Then it is the convolution series, regardless of growth at infinity. Indeed v=e^t u, v(t)=f+int_0^t J*v(s)ds. Repeated substitution and Tonelli produce for each integer n≥1

v(t,x)=sum_{k=0}^{n−1} t^k J^{*k}*f(x)/k!+R_n(t,x),
R_n(t,x)=int_0^t (t−s)^(n−1)/(n−1)! (J^{*n}*v(s))(x)ds≥0.

Fix t<T<Tmax. Since for 0≤s≤t<T, (t−s)/(T−s)≤t/T,

0≤R_n(t,x)≤(t/T)^(n−1) R_n(T,x)≤(t/T)^(n−1)v(T,x)→0.

Thus v(t,x) equals the series. This proof also applies a.e. in x to any nonnegative strong solution with local L1 regularity and compactly supported J: all the iterated convolutions are locally integrable by compact support, and Tonelli applied after integrating over arbitrary compact sets yields the same inequality in L1_loc. The source Proposition 2.5 asserts that nonnegative weak solutions are strong and satisfy its Eq. (2.4) integral identity for continuous density. This extends the uniqueness to the source's nonnegative weak solutions with prescribed initial trace; use its strong result and the same local integral inequality, rather than invoke unrestricted signed uniqueness. The formula is valid at every strict interior time and extends to any finite endpoint where continuity in L1_loc is part of solution class by monotone convergence for v. There is no claim that all signed unbounded solutions are unique.

Source Remark 3.4(i) explicitly establishes minimality of positive convolution solution and (ii) discusses a gap between growth-controlled existence and uniqueness. Credit source Eq. (2.2), Prop.2.5, Eq. (2.4) and Remark3.4. The direct positive remainder argument gives stronger uniqueness in that sign class; it is a short general positivity argument, not a new general theory of semigroups. The source conjecture disproof is consequently about the unique nonnegative solution, not just a selected construction.

## 2. Exact horizon can be included or excluded with identical leading angular endpoint constants

Use normalized radius 1 and original dimension d. Fix κ>0, c>0, and a small δ>0. For each ε=+1 or −1, prescribe radial continuous density near outer boundary by

j_ε(r)=c(1−r)^κ [1+ε / sqrt(log(1/(1−r)))] for 1−δ<r<1.

Choose δ sufficiently small that positivity and total prescribed mass <1/2 hold for both. Extend continuously, nonnegatively on [0,1−δ] with total integral 1, changing interior mass only; for instance make a short continuous interpolation to zero and add the required nonnegative smooth radial bump strictly inside. At r=1 both vanish continuously because κ>0. Both have support radius 1 and identical leading c,κ. Set ν=κ+(d+1)/2 and K=c(2π)^((d−1)/2)Γ(κ+1).

For the directional deficit Z=1−e·Y, its density at u↓0 is

f_Z(u)= [K/Γ(ν)] u^(ν−1) [1+ ε / sqrt(log(1/u)) + o((log(1/u))^(-1/2))].

To check the relative correction, use the exact transverse rescaling from parent §4, v=sqrt(2u−u²) w in the tangent hyperplane. Then 1−|y| = u(1−|w|²)(1+O(u)) uniformly. The leading integral factor has O(u) error. Divide the logarithmic correction by [log(1/u)]^(-1/2). For each |w|<1 the quotient tends to 1, and it is uniformly bounded by e.g. 2 for all small u because 1−|y|≤u. Dominated convergence with weight (1−|w|²)^κ proves the displayed correction; d=1 no transverse integral needed.

Therefore its Laplace transform as s→∞ is

L_ε(s)=K s^(−ν) [1+ ε / sqrt(log s)+o((log s)^(-1/2))].

Proof by substitution u=v/s in the integral for L. On v≤sqrt(s), log(s/v)≥(1/2)log s and the correction divided by (log s)^(-1/2) is uniformly bounded, tends to 1 at fixed v>0, and dominated convergence applies with weight e^-v v^(ν−1). Remaining v≥sqrt(s) is exponentially small: endpoint density bounded up to fixed δ, and total mass 1 above δ. Same split handles the little-o term uniformly once u sufficiently small.

Take h(r)=r log r +ν r loglog r + b r for large r with smooth increasing convex modification near zero, exact f=exp h(|x|). Both laws have the same finite radius Tc=e^(−1−b)/K by parent. But the actual series at Tc differs.

At x=0 use parent convex tangent lower and net upper. The slopes s_1=h'(n) and s_2=h'(n/2) both equal log n+ν loglog n+O(1). Consequently, uniformly for s=s_1,s_2,

log L_ε(s)=log K−ν loglog n+ ε /sqrt(loglog n)+o((loglog n)^(-1/2)).

Indeed the shift correction −ν² loglog n/log n from the exact power s^−ν is smaller than (loglog n)^(-1/2). Stirling, h(n), and t=Tc cancel the leading n log n, n loglog n and n constants. Parent's lower and upper bounds now give

log (Tc^n E exp h(|S_n|)/n!) = [ ε + o(1)] n /sqrt(loglog n).

The upper bound is uniform for compact x by polynomial shift and spherical-net number; the lower for compact x loses only polynomial factors. If ε=+1 the positive terms grow, so series diverges at every x, and as t↑Tc monotone convergence for the series multiplied by e^t gives u(t,x)→∞. If ε=−1 the terms are bounded above by exp[−n/(2sqrt(loglog n))], hence finite even at Tc, locally uniformly; all finite left-time derivatives are also finite by polynomial factors. No finite nonnegative continuation beyond Tc in either case. Thus identical leading endpoint constants, same kernel support radius and identical initial growth can have opposite blowup endpoint behavior. This is why one must not infer inclusion at Tc from the first-order regularly varying support tail alone.

## 3. Scope and prior

Main source Brändle–Chasseigne–Ferreira arXiv:1001.2541v2 (25 February 2010), CPAA2011 DOI10.3934/cpaa.2011.10.1663, exact open conjecture after Thm1.2 and Remark5.5(iii). Prior leading large-deviation work arXiv:0909.1467 §4 and source compound Poisson expansion explicitly credited. These endpoint examples use standard dominated Laplace asymptotics, not first general Watson/Tauberian theorem. Same source/prior searches as parent. Endpoint positive/negative finite-time behavior is model-specific rigorous analysis. No device extrapolation.
