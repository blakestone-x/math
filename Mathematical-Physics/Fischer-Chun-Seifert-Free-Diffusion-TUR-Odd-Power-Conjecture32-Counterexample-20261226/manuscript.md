# The all-odd-power free-diffusion uncertainty bound fails already for free motion

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `0aa9f47e6ae7cc9998d5d70c3c578055bd133b8bac4748a290ea8b80569e391c`; editorial status update only, mathematical proofs unchanged. External acceptance and novelty provisional.

26 December 2026. Two independent cold mathematical reviews passed. Source Lukas P. Fischer, Hyun-Myung Chun, Udo Seifert, "Free diffusion bounds the precision of currents in underdamped dynamics", Phys. Rev. E 102,012120 (2020), DOI10.1103/PhysRevE.102.012120, arXiv:1912.01469v1, direct https://arxiv.org/pdf/1912.01469. Their Eq.(31)–(32), printed p6, explicitly quantifies every odd order n∈{1,3,5,...}, for 1D underdamped Langevin with velocity-independent force, and conjectures uncertainty product bounded below by equilibrium-limit free diffusion with spatial weight 1. Their simulations principally use n=1 and n=3; the conjecture itself is stated generally. We disprove the literal all-odd-order Eq.(32) within the simplest free diffusion model with constant spatial weight, with a finite exact certificate at order 11, and a general high-order strong-drive family. We do not challenge the n=1 statement Eq.(33) or claim a result for all lower orders in arbitrary potentials. Their exact earlier n=1 and n=3 calculations are credited, as are classical Gaussian/Hermite identities. Current exact source ID 1912.01469 repository gate returned zero; conventional exact source/phrase, counterexample, author and indexed TrueTuring/aiXiv/WRS/GEWU searches found primary source and Fischer's thesis (retaining FDB), no overlapping high-order counterexample. Priority provisional; no accepted erratum, external review or physical hardware claim.

## 1. Statement

With units mass m=1, friction γ=1, thermal temperature T=1 and Boltzmann constant 1, consider the stationary free underdamped diffusion on a spatial ring
  dx_t = v_t dt (mod 2π),    dv_t = (μ−v_t)dt + √2 dB_t ,
at constant drive μ>0, so potential V≡0, force independent of velocity. The steady state has uniform position independent of v∼N(μ,1), and entropy production rate σ=μ² (source Eq.8). For observation time τ>0 and odd n, take Y_n(τ)=∫_0^τ v_t^n dt, precisely source Eq.(31) with w≡1, and uncertainty product
  Q_n(τ;μ)=σ τ Var(Y_n)/E[Y_n]^2.
Write Q_n^0(τ)=lim_{μ↓0} Q_n(τ;μ), their equilibrium free-diffusion benchmark. Then:

(a) For every odd n≥11 there exist finite μ>0 and τ>0 with Q_n(τ;μ)<Q_n^0(τ). In fact at n=11, μ=50, τ=1/1000, one has the exact strict comparison Q_11(τ;50)<125 τ < Q_11^0(τ). Thus Eq.(32) is false even for zero potential and constant weight. The source's numerical ranges/test orders need not contain this counterexample.

(b) For every odd n≥17 there exists finite μ_n>0 such that every μ≥μ_n satisfies Q_n(τ;μ)<Q_n^0(τ) simultaneously for every τ>0. Not merely a short-time violation, and includes the limiting long-time product in this range.

## 2. Exact stationary formulas

Let Z_t=v_t−μ be the centered stationary unit-variance Ornstein–Uhlenbeck process. Its covariance is e^−|t−s|. The uniform position independent of v is an invariant joint law: initially uniform x independent of entire velocity driving path remains uniform under the deterministic pathwise circle shift, and v is stationary. There is no position dependence in the observable.

For integer n≥1 let M_n(μ)=E[(μ+Z)^n] for Z∼N(0,1). By Gaussian moments,
  M_n(μ) = Σ_{j=0}^{floor(n/2)} binom(n,2j)(2j−1)!! μ^(n−2j),
with (−1)!!=1. For odd n and μ>0 it is strictly positive. As μ→0, M_n(μ)/μ→n!!, using n E[Z^(n−1)]=n!!. As μ→∞, M_n(μ)=μ^n+O_n(μ^(n−2)).

Let He_k be probabilists' Hermite polynomials, normalized by E[He_k(Z) He_l(Z)]=k! δ_kl. Gaussian integration by parts gives the coefficients
  (μ+Z)^n = Σ_{k=0}^n a_{n,k}(μ) He_k(Z),
  a_{n,k}(μ)=binom(n,k) M_(n−k)(μ).
For completeness joint Gaussian Hermite correlation follows by comparing the coefficients in E[e^(tZ_0−t²/2)e^(sZ_u−s²/2)]=exp(ts e^−u). Thus
  Cov(v_0^n,v_u^n)=Σ_{k=1}^n a_{n,k}(μ)^2 k! e^−ku.         (1)
This is a finite exact nonnegative sum. Define
  K_k(τ)=2 ∫_0^τ (1−u/τ)e^−ku du
        =2/k [1−(1−e^−kτ)/(kτ)].
Stationarity, Fubini (finite Gaussian moments), and E[Y_n]=τ M_n give
  Q_n(τ;μ)= μ²/M_n(μ)^2 Σ_{k=1}^n a_{n,k}(μ)^2 k! K_k(τ).  (2)
Taking μ→0 at fixed τ is justified by the explicit finite expansion:
  Q_n^0(τ)=1/(n!!)^2 Σ_{k=1}^n a_{n,k}(0)^2 k! K_k(τ).     (3)
No equilibrium quotient 0/0 is used: (3) is exactly its limit.

As τ↓0, K_k(τ)/τ→1. Hence
  lim_(τ↓0) Q_n(τ;μ)/τ = R_n(μ)
      := μ² Var[(μ+Z)^n]/M_n(μ)^2,                       (4)
  lim_(τ↓0) Q_n^0(τ)/τ = C_n
      := (2n−1)!!/(n!!)^2.                              (5)
In (5), all nonconstant Hermite terms sum to Var(Z^n)=E Z^(2n) because n odd. Also R_n(μ)→n² as μ→∞: the k=1 term in the variance is a_{n,1}² = n² μ^(2n−2)(1+O(μ^-2)), all k≥2 are O_n(μ^(2n−4)), and M_n²=μ^(2n)(1+O(μ^-2)).

## 3. Short-time all-order failure and explicit finite certificate

We have C_11=21!!/(11!!)^2=13749310575/108056025 >121. For odd n≥11,
  C_(n+2)/C_n=(2n+1)(2n+3)/(n+2)^2>3
because n²−4n−9>0. Meanwhile ((n+2)/n)^2<3. Therefore C_n>n² for every such odd n by induction. Fix n. Choose finite μ with R_n(μ)<C_n; then (4),(5) give a strict violation for all sufficiently small positive τ. This already proves statement (a).

We furthermore give exact finite parameters. For n=11 and μ=50, the integer moment recurrence above gives
  M_11(50)=4991009980291144750,
  M_22(50)=26130287511511510667236621909633873075.
Direct integer subtraction verifies
  125 M_11(50)^2 − 2500 [M_22(50)−M_11(50)^2]
   = 63505357556482734722630297728293875000 >0.
So R_11(50)<125, and by K_k(τ)≤τ (the integrand e^−ku≤1), equation (2) gives Q_11(τ;50)<125τ at every τ>0.

Conversely K_k(τ)≥τ e^−nτ for all k≤n since e^−ku≥e^−nτ through the integration range. Thus equation (3) gives Q_11^0(τ)≥τ e^−11τ C_11. At τ=1/1000,
  e^−11τ C_11 ≥ (1−11/1000) C_11 = (989/1000) C_11 >125,
where the last inequality is the exact integer certificate
  989*13749310575 − 125000*108056025 = 91065033675>0.
This establishes the finite counterexample without simulations, asymptotic approximation, or floating-point strict comparison.

## 4. All observation times for orders n≥17

For any integer k≥1 and τ>0, K_k(τ)≤K_1(τ), and also
  K_k(τ)≥ K_1(τ)/k.
Indeed with the closed formula this second inequality is equivalent to
  (1−e^−kτ)/(kτ)≤(1−e^−τ)/τ,
which follows from the fact that (1−e^−t)/t=∫_0^1 e^−t x dx decreases. All coefficients in (2),(3) are nonnegative. Consequently
  Q_n(τ;μ)≤K_1(τ) R_n(μ),     Q_n^0(τ)≥K_1(τ) C_n/n.     (6)
Now C_17=33!!/(17!!)^2 >17³=4913 (exactly 33!!=6332659870762850625, (17!!)^2=1187451971330625, and their gap 33!!−4913(17!!)^2=498708335615490000>0; value approximately 5332.98), so C_17/17>17². The same ratio argument above, with ((n+2)/n)^3<3 for n≥17, proves C_n>n³ for every odd n≥17. As R_n(μ)→n², there exists finite μ_n so all μ≥μ_n satisfy R_n(μ)<C_n/n. Since K_1(τ)>0 for every τ>0, (6) proves strict violation uniformly for every τ>0. The same estimates survive τ→∞ because K_1→2. This proves (b).

## 5. Scope and conceptual reason

The source free-diffusion bound Eq.(32) is explicitly stated for arbitrary odd powers. High powers in equilibrium have very large relative ballistic fluctuation coefficient C_n, which grows exponentially in order; in strong drive the relative fluctuation coefficient falls to the polynomial n². The stationary Gaussian model already contains the failure, without any complicated landscape or velocity-dependent force. This invalidates the unrestricted all-odd extension, not the important first-order physical current Eq.(33), whose free case is exactly saturated, nor the source's reported n=1,3 simulations or generic underdamped TUR question for those orders. We do not establish minimal failing order over arbitrary potentials, nor classify weak-drive/high-order derivatives. Units fix positive physical parameters and the drive μ=50 is a theoretical finite parameter; no assertion of a tested physical apparatus or finite-power machine. Higher-power monomial observables are exactly those in the published mathematical conjecture. Independent audits requested.

Source citation: Fischer, Chun, Seifert, DOI10.1103/PhysRevE.102.012120, https://arxiv.org/pdf/1912.01469#page=6 (Eq.31–32) and pp2–5 (definitions and free diffusion n=1,3). No first-priority claim.
