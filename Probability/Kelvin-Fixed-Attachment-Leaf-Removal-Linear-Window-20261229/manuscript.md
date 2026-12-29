---
title: "Path-distance extremality for fixed rooted attachments under random leaf removal"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "The unrestricted path extremality conjecture has reported balanced-spider counterexamples. We prove a positive regime: for a fixed finite rooted branching attachment and a sufficiently long path joined at its root, the equal-order path has strictly smaller near-distance probability, simultaneously for every integer distance threshold up to a positive attachment-dependent linear fraction of the long path. The diffusive asymptotic is governed by a strictly positive exponential-clock variance deficit. A separate exact binomial-ratio argument extends the comparison beyond the diffusive scale."
---

# Statement and scope

Let R be any fixed finite rooted tree with root o and s off-root vertices. Attach a path of L edges at o to form T_L, and let P_(L+s) denote the path of the same number of vertices. Uniformly delete one currently available leaf at each step until one vertex remains. For any tree T let H_T(k)=Pr(d_T(X,Y)<k), where X,Y are independent survivors. The threshold k is a positive integer.

**Theorem.** On the off-root vertices of R place independent rate-one exponential clocks E_v. Let S be the maximum sum of clocks along a root-to-leaf path, not including the root (S=0 for the root-only tree). Write κ=s−Var(S), B_L=4^(-L) binom(2L,L). For every fixed C>0, uniformly over 1≤k≤C sqrt(L),

$$
H_{T_L}(k)-H_{P_{L+s}}(k)=
\frac{\kappa(2k-1)B_L}{2L}\exp[-(k-1/2)^2/L]+o_R((2k-1)B_L/L).
$$

If R is a rooted chain, the trees are paths and their distributions coincide. Otherwise κ>0. There exists a constant δ_R>0 such that, for all sufficiently large L, every integer 1≤k≤δ_R L satisfies

$$
H_{T_L}(k)>H_{P_{L+s}}(k).
$$

Neither the attachment nor the constant is uniform across growing families of trees. This is not the unrestricted stochastic extremality conjecture.

Evan Drake's MathOverflow question 519876 [1] asks the unrestricted comparison. Xiao Yichen [2] reports balanced-spider counterexamples, and uses an independent-clock and auxiliary-arm construction. We credit that approach to clocks; our result concerns any fixed finite rooted attachment, its variance deficit and the positive linear window. A scoped second search found no matching fixed-attachment theorem. Priority remains provisional.

# Clock coupling and variance defect

Realize the uniform deletion process by independent exponential races at eligible leaves. A newly eligible leaf receives its rate-one clock, and memorylessness gives a uniform next deletion. In an auxiliary process keep the long arm perpetually available; tip removals form a rate-one Poisson process independent of clocks in R. While R has surviving off-root vertices and the arm has not disappeared, the root cannot be a leaf. Each off-root vertex is eligible when all its children have disappeared. Its completion time is E_v plus the maximum completion time of its children, with empty maximum zero. Thus S is the completion time of the attachment. Conditional on S, the number G of auxiliary tip removals is Poisson(S). As S≤Σ_v E_v, both S and G have a strictly positive exponential moment.

On G≤floor(L/2) the auxiliary and actual processes coincide until R is removed. The remaining path has L−G edges, with survivor depth Bin(L−G,1/2) by uniform endpoint deletion from then on. Define an integer model Z_L by that conditional binomial law on the event, and zero otherwise. The model can be coupled to the actual survivor depth, with a pairwise distance comparison failure of order O_R(exp(−cL)) for some c>0. The path P_(L+s) has survivor coordinate Bin(L+s,1/2).

S is a maximum of linear functions with coefficients zero or one, hence coordinatewise 1-Lipschitz and nondecreasing. For independent replacement of clock E_v by E'_v, let S^(v) denote the modified maximum. Efron–Stein gives

$$
\operatorname{Var}(S)\le\frac{1}{2}\sum_v E[(S-S^{(v)})^2]\le s.
$$

For a branching R choose v,w on divergent paths. On an event of positive probability E_w>s+2 while all other clocks including E_v,E'_v lie in (0,1). Any path containing v omits w and has sum less than s, whereas a path containing w exceeds s+2. Thus S=S^(v) even though E_v differs from E'_v almost surely. The second inequality is strict. In the rooted-chain case S is the sum of s clocks, and equality holds. The mixed-Poisson identity is EG−Var(G)=−Var(S).

# Local Fourier expansion

Put q(θ)=(1+exp(iθ))/2, and let F_L be the characteristic function of Z_L. In a sufficiently small fixed interval around zero, A(θ)=E[q(θ)^(-G)] is analytic: a complex neighborhood can be chosen such that the negative powers are dominated by an integrable exponential of G. By truncating the expectation at G≤L/2 and using the exponential moment, F_L=q^L A+O_R(exp(−cL)) uniformly there. Outside this interval up to ±π the truncated exponents are at least L/2 and |q| is uniformly less than one, giving exponential bounds also for F_L and the path characteristic function.

Use log q=iθ/2−θ²/8+O(θ⁴). The quadratic coefficient of |A|² is (EG−Var(G))/4; the odd terms vanish by real symmetry and analyticity. Moreover |q|^(2s)=1−sθ²/4+O_R(θ⁴). Subtracting the two ordered-difference transforms gives

$$
|F_L(\theta)|^2-|q(\theta)|^{2(L+s)}
=|q(\theta)|^{2L}[\kappa\theta^2/4+O_R(\theta^4)]+O_R(e^{-cL}).
$$

A near-distance probability sums difference coefficients indexed by |j|<k. In Fourier inversion this is multiplication by D_k(θ)=Σ_(|j|<k) exp(ijθ), whose absolute value is at most 2k−1. The integrated fourth-order remainder is O_R((2k−1) B_L/L²), since log cos x≤−x²/2 for |x|<π/2 and B_L is the central binomial probability.

The weighted difference between |q|^(2L) and exp(−Lθ²/4), integrated against θ², is o(L^(-3/2)). To see this rescale θ=u/sqrt(L), apply the same Gaussian majorant and dominated convergence, and extend the Gaussian integral to the real line. B_L~1/sqrt(π L) follows also from Stirling. Therefore the main near-distance term is the sum over |j|<k of κ/4 times

$$
\frac{1}{2\pi}\int_{\mathbb{R}}\theta^2 e^{-L\theta^2/4}e^{ij\theta}d\theta
=\frac{2(1-2j^2/L)e^{-j^2/L}}{L\sqrt{\pi L}} .
$$

This identity follows from the Gaussian Fourier transform by differentiating twice. The function f(x)=(1−2x²)exp(−x²) is the derivative of x exp(−x²). Its centered-cell average over j/sqrt(L) differs from its continuous average on [−a,a], a=(k−1/2)/sqrt(L), by O(L^(-1/2)), uniformly because f has bounded derivative. The continuous average is exp(−a²). Summing proves the diffusive formula with uniform error o_R((2k−1) B_L/L). The exponentially small coupling error does not affect it. For fixed C, the Gaussian factor is bounded below by exp(−C²), so κ>0 implies strict positivity throughout this window.

# Exact binomial ratios on a small linear interval

For independent copies Z,Z' of the model write h_L(j)=Pr(Z−Z'=j). Let g_L(j)=4^(-L) binom(2L,L+j), extended by zero outside its support, and p_L(j)=g_(L+s)(j). The following uniform relative estimates will be used for 0≤j≤δL with a sufficiently small fixed δ>0 and t=j/L:

$$
\frac{h_L(j)}{g_L(j)}=M(-t)M(t)+O_R(L^{-1}),\quad
\frac{p_L(j)}{g_L(j)}=(1-t^2)^{-s}+O_R(L^{-1}),
$$

where M(t)=E exp(tS).

To prove them, let a,b be independent values of G and H=a+b. Fix c>0 with E exp(cH)<∞. On H≤ηL with η≤1/4, the model variables have their conditional binomial laws. The conditional difference is Bin(2L−a−b,1/2)−(L−b). With falling factorials (x)_r, its probability at j divided by g_L(j) is exactly

$$
\frac{2^{a+b}(L+j)_b(L-j)_a}{(2L)_{a+b}}.
$$

Factor (1−t)^a(1+t)^b; the remaining multiplier U consists of numerator factors 1−i/(L±j) and denominator factors 1−i/(2L). For δ≤1/4 their arguments i/(L±j) are at most 1/3, so |log(1−x)|≤2x gives |log U|≤5H²/L. It follows |U−1|≤5H² exp(5ηH)/L. The extracted factor is at most exp(δH). Choose η and then δ with 5η+δ<c/2. Its expected relative error is O_R(1/L), by the finite exponential moment.

For the discarded H>ηL, conditional point masses are bounded by one. The exact product
g_L(j)/B_L=Π_(i=1)^j (L−i+1)/(L+i) is at least exp(−4j²/L) for j≤L/4, by log(1−x)≥−2x for x≤1/2. Since B_L≥1/(2L+1), dividing the discarded probability by g_L(j) has exponential decay when 4δ²<cη/2. Replacing the truncated main expectation by the full one is likewise exponentially accurate, using exp(δH). By independence and the Poisson probability generating function the main expectation is E[(1−t)^G] E[(1+t)^G]=M(−t)M(t). This gives the first estimate.

The path ratio is exactly
4^(-s) Π_(r=1)^(2s)(2L+r) / Π_(r=1)^s[(L+j+r)(L−j+r)].
Factoring powers of L and keeping s fixed proves the second estimate uniformly since 1±t are bounded away from zero.

# Pointwise gap and the linear threshold theorem

Analyticity near zero gives M(−t)M(t)=1+Var(S)t²+O_R(t⁴), and (1−t²)^(-s)=1+st²+O_R(t⁴). For branching R reduce δ further so that the difference of these two analytic functions (path minus model) is at least κt²/2. The uniform estimates yield
p_L(j)−h_L(j)≥g_L(j)[κ(j/L)²/2−C_R/L].
Take C_1>0 fixed with C_1²≥4C_R/κ. For C_1 sqrt(L)≤j≤δL,

$$
p_L(j)-h_L(j)\ge \kappa(j/L)^2 g_L(j)/4>0 .
$$

The model tail beyond floor(δL) is exponentially small. Discard H>δL/2 using the exponential moment. For the remaining conditional pair, the mean difference has absolute value at most δL/4; the centered difference is a sum of at most 2L independent random variables of range one. Hoeffding's inequality gives Pr(|Z−Z'|>floor(δL))≤C_R exp(−c_δ L) for some c_δ>0, uniformly in L. This includes model truncation events, which also have exponentially small mass.

Both signed-distance distributions are symmetric and have total mass one. Thus the near-distance difference is 2Σ_(j≥k)(p_L(j)−h_L(j)). For C_1 sqrt(L)≤k≤δ' L, with δ'<δ, keep the positive term at j=k; from k through floor(δL) every other term is nonnegative. The remaining tail can lose at most twice the exponentially small model tail. The kept term is at least

$$
\frac{\kappa C_1^2}{2L(2L+1)}e^{-4(\delta')^2L}.
$$

Choose δ'>0 with 4(δ')²<min(c_δ,c_0)/2, where c_0 is the original coupling error exponent. This lower bound dominates the far-tail loss and the actual/model coupling error uniformly for large L. The diffusive theorem covers k≤C_1 sqrt(L), with no gap. Taking δ_R=δ' finishes the proof.

# Verification and limitations

Independent reviewers checked the clock and truncation coupling, Efron–Stein strictness, local even Fourier expansion, Gaussian transform and midpoint estimate. A second cold proof checked both exact binomial ratios and all uniform error/tail constants; an independent complex-coefficient route also obtained the positive linear window using saddle normalization instead of the real pointwise argument. The included exact verifier reproduces 98,787 conditional factorial and 7,713 path-ratio identities without floating-point arithmetic. Finite computation supplements, but does not replace, the asymptotic proof.

For example, when R has two leaves attached directly to its root, S is the maximum of two independent exponentials, Var(S)=5/4 and κ=3/4. The collision excess is asymptotic to (3/8) B_L/L. This regime is consistent with the earlier exact broom result. A growing attachment, all thresholds k, a global minimum, the smallest unrestricted counterexample and external referee acceptance are not established here. No formal theorem-prover claim.

# References

[1] Evan Drake, Does the path minimize the collision probability of the survivor under random leaf removal?, MathOverflow 519876 (20 December 2026). https://mathoverflow.net/questions/519876

[2] Xiao Yichen, aiXiv:2612.10207v1 (24 December 2026), balanced-spider counterexamples and exponential-clock analysis. https://aixiv.online/html/2612.10207v1

[3] Earlier work on random election clocks cited by [2]: Marckert, Saheb-Djahromi and Zemmari, arXiv:1507.04909.

