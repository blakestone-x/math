# Elementary quadratic supersolution for Le Doussal's deterministic two-dimensional lower-tail tree rate

Independently internally audited companion, same program as the compact-test lower result and all-p result. This is an alternative upper construction, not a separate named solve. It avoids the Appendix-A matching layers entirely, proves the second log-log term for all fixed p>2 as well as compact tests, and gives an elementary Gaussian critical upper without a path LDP.

Source: P. Le Doussal, arXiv:2612.36338v1, https://arxiv.org/html/2612.36338v1. Eq(2.37) is deterministic tree rate, §2.6.5 Eq(2.103) author's prior compact upper, Eq(2.104) matching lower conjecture; §3.3 lines883–885 expects Gaussian tails not to affect leading lower-tail asymptotics. His parabolic trial shape Eq(2.100) and upper construction explicitly credited. Lin–Tsai arXiv:2009.10787v2 §4.2.3 prior Cameron–Martin averaged-parabolic-shift lower strategy; classical Feynman–Kac, Itô, Gibbs entropy, Young, Riccati identity. Earlier proofs in this program of compact and all-p lower constants credited; energy lane independently obtained compact log-log correction using Appendix A. This note provides independent elementary upper matching and fast-tail extension, not first compact upper or independent novelty guarantee. Actual stochastic SHE field LDP is not asserted.

## 1. General exact supersolution

Write elapsed time backward from final test, Brownian W with generator Δ/2 in two dimensions. Let ρ(T−t,x)=V(t,x) for bounded V. With nonnegative test density f normalized to integrate1 and flat initial datum, source Feynman–Kac gives F=∫f(x) E_x exp(∫_0^T V(t,W_t)dt) dx. For nonnormalized compact test the fixed multiplicative mass changes only an additive constant in log F; scalar adjustment starts from log∫f rather than0.

Let r>0 be twice continuously differentiable on [0,T], r'≥0 and r''=−K/r³ with constant K>0. Define
V(t,x)=−K/(2r(t)^2)(1−|x|²/r(t)^2)_+, A(t)=r'(t)/(2r(t)), B(T)=0,
B'(t)=K/(2r(t)^2)−2A(t), ψ(t,x)=exp(A(t)|x|²+B(t)).
Since V≤−K/(2r²)+K|x|²/(2r⁴) and A'+2A²=−K/(2r⁴), direct differentiation yields (∂t+Δ/2+V)ψ≤0. Moreover ψ(T,x)≥1. The process exp(∫_0^t V(s,W_s)ds)ψ(t,W_t) is a nonnegative local supermartingale: apply Itô stopped on increasing balls, where coefficients bounded for each fixed r, then Fatou at T. Thus E_x exp(∫ V)≤ψ(0,x), and
log F ≤ log(r(T)/r(0))−KI/2+ log∫f(x)e^{A(0)|x|²}dx,
I=∫_0^T r(t)^−2 dt.   (1)
This is valid even though the positive quadratic comparison potential is unbounded: no Feynman–Kac identity or integrability for that comparison is assumed, only the stopped supersolution. Every actual V is bounded and supported in a finite disk uniformly in time for each fixed r.

Polar integration ∫(1−|y|²)_+²dy=π/3 gives exact action
(1/2)∫V²=πK²I/24.   (2)
When trial log F≤−h, exact level attained by scalar multiplier in [0,1] for h large. Bounded-potential dominated convergence gives continuous log F, and at multiplier zero log F=log∫f fixed. Cost does not increase. No minimizer existence required.

## 2. Compact and p>2 stretched exponential tests: second logarithm

Set L=log h−loglog h>0 for h large. Compact case set κ=1 and R0=1 (any fixed positive radius works). Fast unbounded case f=C exp(−a|x|^p), fixed p>2, κ=1−2/p and R0=(h/L)^{1/p}. For both set
c=(4h/(κL))(1+C*/L), r(t)=sqrt(R0²+2ct), K=c²,
Λ=log(1+2cT/R0²), I=Λ/(2c), A0=c/(2R0²).
Here C*≥0 a fixed constant to be chosen, independent of h. Then Λ=κ L+O(1). More precisely Λ−κ L converges to log(8T/κ) in both cases: log(h/L)=L+o(1), log(1+C*/L)=o(1), and 2cT/R0²→∞. In particular the bounded shift can be dominated by a constant independent of the fixed chosen C* once h is sufficiently large (possibly depending on it).

The initial test logarithmic tilt in (1) is O(h/L), with a constant independent of C* when h large enough that 1+C*/L≤2. For compact support radius R, it is at most log∫f+A0R² ≤O(h/L). For p>2 use
−a s^p+A0 s² ≤ −(a/2)s^p+C(a,p) A0^{p/(p−2)}
and integrate the residual exp(−a|x|^p/2). Since A0 ≤ (4/κ)(h/L)^{1−2/p}, its power p/(p−2) is O(h/L). The first log radius term in (1) equals Λ/2=O(log h)=o(h/L). The main entropy penalty there equals KI/2=cΛ/4. Writing D=log(8T/κ) gives
cΛ/4 = h+(C*+D/κ+o(1)) h/L.
Choose C* strictly larger than the negative bounded shift magnitude plus the uniform upper constant for initial tilt plus 2. Then log F<−h eventually. Exact-level scalar adjustment and (2) give
φ(−h)≤πc³Λ/48=(4π/(3κ²)) h³/L² (1+O(1/L)).   (3)

For completeness independent lower at same precision follows the parent entropy construction. η(y)=(2/π)(1−|y|²)_+ has M=E|Y|²=1/3, J=∫η²=4/(3π). Gibbs inequality and Cauchy imply action≥(h+log∫f−E)^2/(2B_q) where E is relative entropy of reference path law after normalized test and B_q=∫||q_t||². For p>2 take c0=4h/(κL), r0(t)=sqrt(R0²+2c0 t), start R0Y, path r0(t)Y+W_t. Start entropy O(h/L), Cameron–Martin cost M c0 Λ0/4=h/3+O(h/L), B_q≤JΛ0/(2c0)=κ²L²/(6πh)(1+O(1/L)). Thus lower coefficient in (3) with relative error −O(1/L). Compact case choose fixed bounded start density q0≪normalized f with finite entropy, independent Y, path X0+W_t+(sqrt(1+2c0t)−1)Y, c0=4h/L. Entropy≤D0+M c0 log(1+2c0T)/4=h/3+O(h/L). For u=sqrt(1+2c0t)−1, Young bounds ||q_t||²≤min(||q0||²,J/u²), integrate dt=(u+1)du/c0 to get B≤J log c0/(2c0)+O(1/c0)=L²/(6πh)(1+O(1/L)). Same lower. For signed L² potentials use bounded clips and source Appendix B limit as parent.

Combining:
φ(−h)=(4π/(3κ²)) h³/[log h−loglog h+O(1)]²,
equivalently φ(−h)/(4πh³/(3κ² log²h))=1+2 loglog h/log h+O(1/log h).
No limit of the bounded remaining shift asserted. κ=1 for compact, κ=1−2/p for fixed p>2. Compact second correction was independently obtained in parent program; this upper is more direct and fast unbounded p>2 gives corresponding new scoped refinement.

## 3. Gaussian critical upper without Schilder/Varadhan

For normalized f=(a/π)e^−a|x|², fixed a,T>0, choose a'<a positive and define θ'=sqrt(2a'T/(1+2a'T)), L'=artanh θ', R²=2T/(θ'L'), r_base²=R²[1−θ'²(1−t/T)²]. Then K_base=4/L'², I_base=∫r_base^−2=L'²/2, A_base(0)=a', A_base(T)=0. As checked in all-p main proof, r_base''=−K_base/r_base³.

For h'=(1+ε)h choose r=√h' r_base, K=h'^2 K_base and I=I_base/h'. The general formula has A unchanged, hence initial tilt ∫f e^{A0|x|²}=a/(a−a') finite independent of h. Main term KI/2=h', log radius ratio fixed. Thus log F≤−h'+O_{a',a,T}(1)<−h eventually. Formula (2) exact cost
π h'^3 K_base² I_base/24=π h'^3/(3L'²).
Send ε↓0 and a'↑a, scalar adjustment yields upper π h³/[3 artanh²√(2aT/(1+2aT))](1+o1). The all-p main entropy lower matches. This does not require any large-deviation theorem or moving source trial, and illustrates why a' strictly below a is vital to make the initial quadratic tilt finite. The exact Gaussian critical constant is unchanged.

Scope: deterministic variational source rate, flat initial condition, compact test or exact radial stretched-exponential/Gaussian fixed parameters, no general stochastic LDP, simultaneous parameters, or pointwise optimal histories. For p<2 the all-p main static trial is already elementary. No priority claim beyond provisional direct source searches and the new independent construction.