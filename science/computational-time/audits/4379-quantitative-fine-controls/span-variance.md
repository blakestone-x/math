# Higher moments and phase-dependent variance of actual stationary width

Dec22 addendum to exact mean width. The present bounds give uniform integrability of |log₂ Q_N|^p and |m−h|^p for p=3 (indeed for every fixed p<10) after strengthening the finite-state takeover failure exponent as needed. This implies second moment convergence along all convergent phase subsequences.

## Tail moment upgrades

Positive log₂ Q: the existing conditional lower-front bound gives P(log₂Q>v)≤2^{-v/2}+e^{-c2^{v/2}}+O(L^-1/2) uniformly v∈[0,C l]. Integrating v^{p-1} times this tail over [K,C l] and adding K^p P(log₂Q>K) gives the same UI argument (exceptional cost O(l^p L^-1/2)→0). Beyond C l use strong Y=log₂Wrel tail O(lnL L^-10) and Y≤L, negligible for p<10.

For negative log₂Q, strengthen the fixed-time raw ratio lower-tail control without needing higher moments of integrated log compensator. The typical-bulk constant floor in mean-width proof gives m_T≥h0−C except O(L^-1/2) unconditional probability. Since h_T−h0=log₂R_T, on this good event
 log₂R_T≥−C−(m_T−h_T)_+.
The positive left offset has uniform exponential tail from E2^{m-h}≤C (already proved). Thus P(−log₂R_T>v)≤C 2^{-v}+O(L^-1/2), after shifting C. Combine the uniform entropy-Mallein bound P(F_T−log₂W+2l>v)≤C(1+v)2^-v with
 −log₂Q_T = F_T−log₂W+2l−log₂R_T.
A union bound yields for all v≥0, P(−log₂Q_T>v)≤C(1+v)2^{-v/2}+O(L^-1/2). Deterministically Wrel≥1 so −log₂Q≤2l. Tail integration to 2l again costs atypical O(l^p L^-1/2) and yields UI for every fixed p of negative part.

For m−h positive part, E2^{m-h}≤C gives all fixed moments UI. For h−m positive part, typical constant floor + Ville yields exponential tail plus O(L^-1/2), integrate to C l as above. From C l to C'L, strong arbitrary-start floor + Y tail gives moment tail bound (C'L)^p O(lnL L^-10), vanishes for p<10. Beyond C'L use rank takeover on O(L) time with failure O(N^{-k}), k greater than p+1: first designated spine runs C_1L steps to get c_0L side lineages w.p. 1−exp(−c_1 L); by choosing C_1,c_0 sufficiently large get failure ≤N^{-k-1}. Next count amplification until N with conditional growth failure exp(−c_q m) and m≥c_0L gives each failure ≤N^{-k-1} after choosing c_0 large; O(L) steps union ≤N^{-k}. Hence P(width>C'L)=O(N^-k). Deterministic width≤2N in reachable chain then controls tail of (h−m)_+^p above C'L. Thus p=3 UI for both variables; exact width identity J−L=−log₂Q−(m−h) gives p=3 UI of centered width.

## Conditional variance in the phase limit

Let a0=log₂(4π²/3) and κ=π²/2. Previous 4351 actual width quantization says with probability 1−o(1)
 J_N=F−m = −2 floor((log₂Q_N+a0−L+1)/2).
Along any sequence with L mod2→r∈[0,2] (circle), weak convergence Q_N⇒E_i 2^U, E_i Exp(rate κD_i) and U uniform [0,2] independent; the floor seam has zero probability due continuity. Thus centered width J_N−L converges in law to
 Z_i(r)=−2 floor((log₂E_i+U+a0−r+1)/2)−r,
because L=r_N+2k_N and −2floor((A−L)/2)−L cancels integer k_N. This law is invariant under r→r+2. By the higher moment control, first and second moments converge along such subsequences.

Conditional on E_i, put s=(log₂E_i+a0−r+1)/2, pfrac={s}∈[0,1). Since U/2 is uniform [0,1], floor(s+U/2) equals floor(s)+Bernoulli(pfrac): event jump iff U/2≥1−pfrac. Thus E[Z_i(r)|E_i]=−2s−r=−log₂E_i−a0−1, and Var[Z_i(r)|E_i]=4 pfrac(1−pfrac). Total variance gives
 Var(J_N) → π²/[6(ln2)^2] +4 E_{E_i}[ { (log₂E_i+a0−r+1)/2 } (1−{ (log₂E_i+a0−r+1)/2 }) ].
Here Var(ln Exp(1))=π²/6, by derivatives at 1 of Γ function (or standard exponential log moment integral), independent of rate under logarithmic translation. Mean agrees exactly with earlier mean width and is phase-independent. This formula gives an explicit bounded, genuinely nonconstant periodic phase correction. Indeed for t mod1 the continuous periodic function {t}(1−{t})=1/6−π^-2∑_{n≥1} cos(2πnt)/n², by the elementary Bernoulli Fourier coefficients, absolutely summable. Substitute t=(log₂E_i+a0−r+1)/2. The first Fourier coefficient in r is nonzero, because E exp(iπ log₂E_i)=(κD_i)^(-iπτ)Γ(1+iπτ) with τ=1/ln2, and |Γ(1+iz)|²=πz/sinh(πz)>0 for real z≠0 by the reflection formula. Thus variance has no full N→∞ limit: each r is attained as limit of log₂N mod2 by taking N nearest 2^{2k+r}, and formula is continuous nonconstant. The two model variance functions are translates of the same function by log₂(D_A/D_B), a shift not zero modulo 2 by known strict D ratio bounds; nonzero first harmonic ensures they do not coincide identically. No statement about effective speed-defined width.


Independent cold reconstruction checked the higher-moment tail bounds, conditional Bernoulli rounding, phase-dependent variance formula, nonzero first Fourier coefficient of the log-exponential smoothing, and distinct translates for the two models. The actual span variance has no full-sequence limit.
