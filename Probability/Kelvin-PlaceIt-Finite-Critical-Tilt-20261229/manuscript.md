---
title: "A finite critical tilt and fixed-deficit asymptotics in PlaceIt"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For the optimal online winning probability of PlaceIt, we give a uniform exponential bound in the deficit from full occupancy. This proves the existence of finite fixed-deficit limits and an exact finite endpoint critical tilt. An elementary recurrence and rigorous rational certificate locate the one-deficit limit inside a short explicit interval. The proposed equality of the critical tilt with that one-deficit limit and the minimizer-convergence conjecture remain open."
---

# Source and notation

Let P(n,b) denote the optimal winning probability in PlaceIt with n possible values and b positions to be filled, as defined in the original game paper and the recent mathematical analysis by Halil Ibrahim Ekici [1,2]. Use the normalized value V(n,b)=binom(n,b) P(n,b), and the deficit notation U(n,s)=V(n,n−s), 0≤s≤n. Extend values by zero for invalid indices. Let g(t) and Ψ(h) denote the concave thermodynamic shape and pressure from the question's existing research note.

The source has already proved the recurrence, interval-cut lower bound, uniform shape limit, pressure representation and localization of minimizing densities. The recent Lean repository reports formal verification of related existing results. We do not rediscover or claim those. Its §10.4 item 5 describes a numerically conjectured finite critical tilt (apparently the one-deficit limit near 5.1463), while §10.2 item 3 gives the exact one-deficit recurrence. We establish a rigorous finite critical tilt and fixed-deficit theorem with a certified numerical interval. The proposed equality with the one-deficit limit and the interior minimizer uniqueness are not established. Scoped second prior checks found no matching rigorous barrier theorem; priority remains provisional.

# Theorem

Define V(n,b) as in source; extend V(n,b)=0 outside 0<=b<=n. For all integers n≥0, 0≤s≤n,
  U(n,s):=V(n,n-s) <= [6(n+8)/(n+16)]^s <= 6^s.
For each fixed s>=0, L_s=lim_{n→∞} U(n,s) exists, satisfies 1<=L_s≤6^s, and L_{s+t}>=L_s L_t. Hence


$$
P(n,n-s)\sim s!L_s n^{-s}.
$$

The endpoint critical tilt u_c=sup_{s>=1} L_s^{1/s}=lim_{s→∞} L_s^{1/s} belongs to [L_1,6]. For every u>0, R(u)=u iff u>=u_c, where R(u)=exp(Ψ(log u)) is source's pressure. Indeed every finite row tilted max equals u^n exactly for u>=u_c. Consequently concave shape's left derivative at t=1 is finite, g'(1-)=-log u_c. We give certified 5.146328156 < L_1 < 5.146365025, so in particular 5.146328156 < u_c <=6. Equality u_c=L_1 is equivalent to L_s=L_1^s for all s (because L_s>=L_1^s); remains open here.

# Proof of uniform bound

First-arrival recurrence for n>s:


$$
(n-s)U(n,s)=\sum_{k=0}^{n-1}\max_{i+j=s}U(k,i)U(n-1-k,j).
$$

 with terms outside valid deficit ranges zero. U(n,0)=U(n,n)=1. Also U(n,s)<=binom(n,s) from P<=1.
Let B_n=6(n+8)/(n+16), increasing in n. Exact finite base all n<=239 verified by executable certificate below. Suppose n>=240 and prior rows obey bound. If s>=n/2 then U<=binom(n,s)<=2^n<=4^s<=B_n^s since B_n>=4. If s=0 trivial. For 0<s<=n/2 let m=max(k,n-1-k); product bounded by B_k^i B_{n-1-k}^j<=B_m^s. Write j_k=n-m in [1,ceil(n/2)], each possible integer at most twice. Define


$$
T(s)=\frac{1}{n}\sum_k(B_m/B_n)^s.
$$

T is convex in real s, T(0)=1. We claim T(n/2)<1/2. Indeed
 B_m/B_n = 1 - 8(n-m)/((m+16)(n+8)).
Using 1-x<=exp(-x) and n²/((n+16)(n+8))>=9/10 (for n>=240 by  n²-216n-1152>=0),


$$
(B_m/B_n)^{n/2}\le e^{-18j_k/(5n)}.
$$

Decreasing summand gives
 T(n/2) <= (2/n)sum_{j=1}^{ceil(n/2)} exp[-18j/(5n)]
 <= (2/n)integral_0^{ceil(n/2)} exp[-18x/(5n)]dx
 = (5/9)(1-exp[-18ceil(n/2)/(5n)]) < (5/9)(1-exp(-2)) < 1/2.
Exponent <=2 since n>=240; e²<10 follows e<3 (elementary series). Convexity now gives T(s)<=1-s/n on [0,n/2]. Recurrence implies U(n,s)<=B_n^s n T(s)/(n-s)<=B_n^s. Induction finished.

# Fixed deficits and critical tilt

Source §§2, Dec25 Lean cut_lower: V(a+d,b)>=max_j V(a,j)V(d,b-j). Alternatively strategy reserves fixed number of boxes to left/right disjoint intervals; conditional arrival suborders independent; counting subsets cancels binomial factors. In deficits U(a+d,s+t)>=U(a,s)U(d,t). Take d=1,t=0 for monotonicity in n, with U(s,s)=1. Uniform bound proves L_s exists finite; limit in cut lower proves supermultiplicativity in s. Fixed s binomial coefficient asymptotic gives probability. Fekete on log L_s yields critical tilt limit.
M_n(u)=max_b V(n,b)u^b=u^n max_s U(n,s)/u^s. If u>=sup L_s^{1/s}, U<=L_s<=u^s, so M_n=u^n. If u<sup L_s^{1/s}, some fixed s has L_s>u^s, hence some finite n has U(n,s)>u^s. Source pressure formula R(u)=sup_n M_n(u)^{1/n} (it follows by cut lower and Fekete). Thus R(u)>u. The primary Legendre formula Ψ(h)=max_t[g(t)+ht], g(1)=0 and concavity imply endpoint support at h iff h>=sup_{t<1}g(t)/(1-t)=-g'(1-). Therefore critical tilt derivative exactly as claimed. No claim of uniqueness at interior minimizer near t=.6914.

# One-deficit rigorous interval

Let a_0=0, a_1=1, a_n=U(n,1) for n>=1. Monotonicity gives first-arrival optimal assignment to larger side, and subtracting consecutive sums (check midpoint separately) yields source §10.2 item3:


$$
a_{n+1}=a_n+(a_n-a_{\lfloor n/2\rfloor})/n,\quad n\ge1.
$$

The case n=1 is direct.
Let D_n=a_{n+1}-a_n. Then n D_n=sum_{r=floor(n/2)}^{n-1} D_r. For n>=5 the lower template D_n>=ell/[n(n+1)] and upper D_n<=h/[(n+4)(n+5)] propagate if true for the indicated earlier r. For lower, telescoping sum = ell(1/m-1/n) with m=floor(n/2); inequality needed n m <= (n-m)(n+1), evident m<=n/2. For upper, sum=h(1/(m+4)-1/(n+4)); inequality needed n(m+4)>=(n-m)(n+5). Even n=2m: LHS-RHS=3m>=0. Odd n=2m+1: difference m-2>=0 for n>=5. Choose N=2400, ell=min{D_r r(r+1):1200<=r<2400}, h=max{D_r(r+4)(r+5):1200<=r<2400}. Induction for all n>=N; telescoping tail gives a_N+ell/N <= L_1 <= a_N+h/(N+4). Exact Python fractions produced floor(a_N×1e9)=5140800251, floor(ell×1e9)=13266972324, ceil(h×1e9)=13377714538, floor(lower×1e9)=5146328156, ceil(upper×1e9)=5146365025. Strict decimal endpoints checked not equal (optional assert). This verifies a finite limit near source's numerical 5.1463 rigorously, but not equality with u_c.


# Finite induction certificate and reproducibility

To calculate the finite base without fractions, let W(n,b)=b!V(n,b), an integer. The exact recurrence is W(n,t+1)=Σ_k max_(i+j=t) binom(t,i)W(k,i)W(n−1−k,j). For children known log-concave in V, the ratios V(k,i+1)/V(k,i)=W(k,i+1)/[(i+1)W(k,i)] descend. Merging the two decreasing ratio lists therefore finds the maximum product for each prefix length t, respecting prefix ties. This uses log-concavity only after checking each earlier row exactly, not as an unproved global premise. The JS BigInt certificate constructs each row through n=239, checks log-concavity before further use and checks all 28,919 induction-base comparisons. The included Python Fraction code calculates the one-deficit recurrence and both telescoping envelopes with exact arithmetic and verifies the strict decimal endpoints.

Two independent referees reimplemented the exact recurrence (one used splitwise binary maxima, the other deficit-coordinate recurrence plus exhaustive checks of allocation maxima). Both reconstructed the analytic convexity induction and pressure equivalence, and confirmed the certified interval by independent factorial-integer recurrences. Checks passed all 28,919 barrier comparisons, 28,441 previous-row log-concavity inequalities, 40,920 small exhaustive product checks in one and 22,140 exhaustive allocation maxima in the other. These are exact finite base certificates, not evidence for a conjectured asymptotic outside the proved induction.

A possible route to the unresolved interior uniqueness via generic log-concavity/interlacing is obstructed: the source reports countermodels for arbitrary perturbed rows and non-global logconvexity of P. The barrier induction does not assume such properties beyond the explicitly certified finite base. No proof of u_c=L1 or of minimizing-density convergence, Lean formalization of this new estimate, external referee acceptance or exact original priority is claimed.

# References

[1] Halil Ibrahim Ekici, MO519981, Does the normalized minimizer of the optimal winning probability in the online sequence game ...? (25 December 2026). https://mathoverflow.net/questions/519981. Source companion research note, §§2,10.2,10.4: https://github.com/Halil-Ekici/placeit-lean/blob/main/docs/research-note.md.

[2] Ruiz Cuevas, Chock and Subercaseaux, original PlaceIt game paper (2025). DOI 10.1007/978-3-031-86585-5_15.

