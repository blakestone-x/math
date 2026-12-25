# Poisson marking of inverse boundary local time: exact joint depletion law, interval sampler, and high-reset limit

Blake Stone, AI-assisted research candidate, 25 December 2026.

## Scope and prior

Benkhadaj and Grebenkov, *Encounter-based approach to diffusion with resetting*, Phys. Rev. E 106, 044121 (2022), DOI 10.1103/PhysRevE.106.044121, arXiv:2209.00947, Eq.(10), Section II C Eq.(68)–(69), conclusion printed p.17, asked for the law of the first crossing of a fixed threshold when only boundary local time is reset. Their interval illustration uses both endpoints as targets. The primary PDF was directly inspected.

Important priority: Zixuan He, *Resetting position and boundary local time asynchronously*, WRS-P000157-v1 (30 November 2026), DOI 10.5281/zenodo.24666060, version 2 (3 December 2026), https://worldresearchstate.com/research/papers/WRS-P000157/v/2/. A separate direct WRS reviewer inspected the paper and identified Theorem 3 as already solving the original threshold question for local-time-only resetting with IID positive intervals in smooth bounded reflected domains, by a survival-kernel renewal resolvent and Robin spectral construction. He also treats asynchronous position and local-time clocks. The separate reviewer additionally matched the exact Poisson-only boundary reduction in Appendix B, pp. 19–20, Eqs. (36)–(38), including boundary trace inverse, and matched the scalar Laplace transform Eq. (30) and the stated mean first-hit time plus m'_0(exp(ℓm_ω)−1)/m_ω, with both interval constants. Thus the original general-law question, Poisson boundary reduction, scalar interval law and mean have already been obtained. Our independent derivations of (5), (6) and Section 6 are rediscoveries, not new priority. We target only the joint marked-excursion structure in the scalar inverse-local-time case, including total original local time, failed excursions and actual reset count; the interval exponential-component sampler and joint high-reset fluctuation limit. The separate direct reviewer further searched He's full version 2 text: no matches for excursion, unreset, high-rate, sampler, joint fluctuation, marked, eigencomponent, or number of resets; a generic reset-count phrase only occurs in the absolute continuity proof, not in a joint law. The joint W,K,N,T law, controlled interval sampler, and joint high-reset limit appear distinct from this directly inspected prior; priority remains provisional. Indexed searches for local-time resetting with excursion/subordinator Poisson marks yielded conventional excursion theory, position reset and unreset inverse local-time results, but no exact matching marked depletion law. Other unreset boundary-local-time and Poisson excursion theory ingredients are classical. Bressloff arXiv:2203.04868 §2.2 explicitly resets both particle position and resource load or position only, not this protocol.

## 1. Model and exponent

Consider reflected Brownian motion with generator DΔ, D>0. For definiteness let the domain be the interval [0,b], either both endpoints or only the left endpoint designated as Γ. The local time L_t is the sum of Skorokhod inward reflection pushes at target endpoints (length units, source convention), continuous nondecreasing, constant between target hits. A Poisson process of rate λ>0, independent of the diffusion, resets a counter to zero without changing the trajectory. Between resets its value is the increase of L since the most recent reset. Initially it is zero, and T is the first time it exceeds fixed ℓ>0. Denote by N the number of actual Poisson resets before T. Denote by W=L_T the total original (never-reset) local time. Denote by K the number of completed target-to-target excursions containing at least one reset after the initial first hit and before T. The initial pre-target interval is excluded from K but its resets included in N. All variables are finite a.s., as proved below.

Start first at a target point. Write S_h=inf{t≥0:L_t>h}, h≥0, the right-continuous inverse local time. For v>0, set κ_v=√(v/D). The first-target hitting-time Laplace transform h_v(x) and target outward normal derivative μ_v are:
- both endpoints: h_v(x)=cosh(κ_v(x−b/2))/cosh(κ_v b/2), μ_v=κ_v tanh(κ_v b/2);
- left endpoint: h_v(x)=cosh(κ_v(b−x))/cosh(κ_v b), μ_v=κ_v tanh(κ_v b).

The formulas solve D h''=v h with target value 1 and Neumann at inert endpoint. Applying Itô to exp(−vt+μ_v L_t)h_v(X_t), stopped at S_h∧t, makes the drift and reflection terms vanish; on the target h_v=1 and outward derivative μ_v, while the reflection direction is inward. The process is bounded before stopping by exp(μ_v h) because h_v is bounded. Let t→∞; the residual term on S_h>t tends to zero. Thus

    E_y[e^(−v S_h);S_h<∞]=exp(−h μ_v), y∈Γ.                 (1)

As v↓0, μ_v→0, giving finiteness a.s. for all rational h, hence every h by monotonicity. The initial inverse S_0 is zero a.s. by h↓0 and (1). Strong Markov at S_h, additivity and continuity of L, and independence of (1) from the target start imply that S has stationary independent increments. Indeed given the past up to S_h, X_{S_h} is on Γ and the conditional Laplace law of S_{h+r}−S_h is exp(−r μ_v), independent of that past; finite-dimensional independence follows successively. Its nondecreasing right-continuous paths and stochastic continuity (by (1)) identify a subordinator with no killing and Laplace exponent μ_v. The same argument applies generally whenever inverse-local-time transforms starting on Γ are identical with exponent μ_v; our further claims require zero drift, μ'_0 finite positive, and additional high-rate regularity only where specified.

In the interval μ_v/v→0 as v→∞, so the subordinator has zero drift. Its jumps are a Poisson random measure in local-time coordinate with intensity dh ν(dt), ν its Lévy measure, and μ_v=∫(1−e^{-vt})ν(dt). The open physical-time intervals (S_{h−},S_h) for its jumps are exactly the maximal positive length intervals on which the original local time is constant. The complement has zero Lebesgue measure on [0,S_H] for each finite H because S_H is the sum of its jumps, zero drift. It follows simultaneously for all time that independent Poisson reset times lie in these intervals almost surely (condition on the full diffusion, then use countably many H). Jump endpoints also have zero probability of a reset. In the interval the intervals are target-to-target excursions, by the regularity of reflected Brownian motion at target endpoints. The proof only uses the constant-local-time intervals and their durations, so spatial excursions need not themselves be independent in a nonsingleton target.

This is prior subordinator and Poisson-marking theory, used here to reveal the exact reset structure. In particular linear local-time drift, sticky boundary holding and killing would require a modified model; not claimed here.

## 2. Joint transform via marked jumps

Given a jump duration t, the reset count in its physical-time open interval is Pois(λt), independently for all jumps conditional on the subordinator. The marked Poisson random measure therefore has conditional count mark n with probabilities e^{-λt}(λt)^n/n!. Call jumps with n=0 good and those with n≥1 bad. These are separate independent Poisson random measures. The bad local-time coordinates form a homogeneous Poisson process of rate

    m=∫(1−e^{-λt})ν(dt)=μ_λ>0.

The sum of good jump durations up to local-time amount r is an independent subordinator G with exponent

    E e^{-s G_r}=exp(−r[μ_{s+λ}−μ_λ]), s≥0.                 (2)

Each bad coordinate has independent duration/count mark with normalized measure

    (1/m)ν(dt) e^{-λt}(λt)^n/n!,   n≥1.                     (3)

These marks are IID, independent of the bad-local-time coordinates and G. A bad jump block leaves the counter at zero on its completion: it contains at least one reset, and L stays constant during the entire block. Between bad coordinates there are no resets, so the counter increases exactly by the local-time-coordinate increase. Hence the first success occurs when an exponential gap in the bad-coordinate process exceeds ℓ; the process completes after accumulating exactly ℓ in that gap. Equality of a gap and ℓ has probability zero. There is no jump at an independent fixed interior location in a good subordinator (including the random sum of bad gaps plus ℓ, independent of G), so its physical completion time is well-defined under the strict-crossing convention. The process has a finite geometric count K of failed gaps, success probability q=e^{-mℓ}>0. Its total original local time W equals ℓ plus the sum of the failed gaps. Its time after the first target hit equals the good-duration sum over this local-time interval plus all K bad durations. The number of actual resets equals the sum of their positive count marks (none in good intervals). All these quantities finite: K finite, failed gaps bounded by ℓ, bad durations finite, good subordinator finite at finite local time. These statements also give an exact sampling scheme.

Let s,z≥0, y,u∈[0,1], a=s+λ, d=s+λ(1−u). Starting at Γ, the joint transform is

    J(s,z,y,u):=E[e^{-sT−zW} y^K u^N]
       = exp(−ℓ(z+μ_a)) /
         [1 − y(μ_a−μ_d)(1−exp(−ℓ(z+μ_a)))/(z+μ_a)].       (4)

For proof, consider the first bad coordinate E~Exp(m). If E>ℓ, success probability e^{-mℓ}; include good-duration transform (2) with r=ℓ and e^{-zℓ}. This is the numerator exp(−ℓ(z+μ_a)). If E=r<ℓ then include density m e^{-mr}dr, good transform (2), local penalty e^{-zr}, factor y and bad-mark transform. By (3), multiplied by m, that transform is

    Σ_{n≥1}∫ e^{-st}u^n e^{-λt}(λt)^n/n! ν(dt)
      =∫(e^{-dt}−e^{-at})ν(dt)=μ_a−μ_d.

Therefore the total failed-gap transform equals y(μ_a−μ_d)∫_0^ℓ e^{-r(z+μ_a)}dr. The post-return process restarts independently in this scalar duration construction. Summing the geometric series gives (4). Its denominator positive for the stated nonnegative variables because failed-gap factor ≤P(E<ℓ)<1. At z+μ_a=0 the expression has continuous interpretation via integral; for λ>0 and s,z≥0 it is strictly positive.

If the initial starting point is x away from the target, the initial first hitting time σ is independent of the future duration/mark law by strong Markov, since that law is common to all target points. It accumulates no local time, and independent Poisson count in it has generating function exp(−λ(1−u)σ). Thus the full joint transform multiplies (4) by h_d(x), with h_0=1. This step counts actual pre-target resets, which do not change the counter. The exponential reset process is memoryless at σ independent of X, or directly its future increments are independent of counts on [0,σ] conditional on X up to σ.

The formula also gives exact joint laws of W,K,N and T, since Laplace/PGF uniqueness applies. In particular K is geometric on {0,1,...}, probability q(1−q)^k. Conditional on K=k, the k failed gaps are IID Exp(m) conditioned <ℓ, and then the final local-time gap traversed is exactly ℓ. This follows from independent exponential gaps (condition each of the first k to be <ℓ and next >ℓ). Consequently

    E K=q^{-1}−1=:M_K,    E W=(q^{-1}−1)/m=:M_W.

For the second identity either differentiate (4) or use E min(E,ℓ)=(1−q)/m and geometric recurrence per trial. No independence between T and W or K is assumed.

## 3. Scalar first-crossing law and mean (He prior, independently derived)

Set y=u=1,z=0. Let s>0, a=s+λ. Equation (4) gives from x

    F_s(x)=E_x e^{-sT}
       = h_s(x) μ_{s+λ}/[μ_{s+λ}+μ_s(exp(ℓ μ_{s+λ})−1)].      (5)

This is exactly the prior scalar formula of He Eq. (30), independently recovered by marking excursions, including the source's two-target interval. It reduces to h_s(x)e^{-ℓμ_s} at λ=0 and h_s(x) as ℓ↓0. The mean follows by the derivative at s=0+ and monotone convergence, with c:=μ'_0>0:

    E_x T = E_x σ + c (exp(ℓμ_λ)−1)/μ_λ = E_x σ+c M_W.     (6)

For both endpoints E_x σ=x(b−x)/(2D), c=b/(2D); for one endpoint E_x σ=x(2b−x)/(2D), c=b/D. These follow from hitting Poisson equation −D u''=1 and tanh expansion. The actual number of reset times E N=λ E T either from (4) derivative or Poisson martingale stopped at integrable T in the combined independent-process filtration (use bounded stopping N(t)−λt at T∧t then monotone convergence on both parts). Thus E N finite. The nonreset formula follows by continuity λ→0. For λ>0 the interval mean strictly increases with λ, since μ_λ strictly increasing and (e^{ℓ m}−1)/m=∫_0^ℓ e^{rm}dr strictly increasing. All domains have nondecreasing law under λ by same-path Poisson thinning and monotone inclusion of reset sets; no claim of strictness beyond the cases established.

The interval density is an absolutely convergent Bromwich inversion of (5): for any c_0>0,

    U_λ(ℓ,t|x)=1/(2π) ∫_{−∞}^∞ e^{(c_0+iv)t} F_{c_0+iv}(x) dv, t>0.

Choose sqrt branch positive real part. On the vertical line and |v|→∞, tanh(κ_s b) or tanh(κ_s b/2) tends to 1 exponentially, Re μ_{s+λ}≥C√|v|, and μ_s/μ_{s+λ}→1. The denominator in (5) divided by μ_{s+λ} is eventually lower bounded in modulus by C' exp(Cℓ√|v|); the hit transform is bounded by 1 by analytic continuation of its Laplace representation. The tails are integrable. The expression agrees with the bounded analytic probability transform for Re s>0: identity theorem applied to the expression multiplied by its analytic denominator, and any denominator zeros have removable singularities (h_s and the target scalar transform also directly satisfy this identity). The tilted finite measure has integrable Fourier transform, which proves the continuous density formula. This is a complete explicit-inversion representation, not an approximation to crossing from the current counter marginal. It is included for analytical convenience, not a standalone novelty claim beyond He's law and inversion.

## 4. Interval sampler with controlled truncation

Set effective length B=b/2 for both-target case, B=b for one-target case. Then μ_v=√(v/D)tanh(B√(v/D)). The exact expansion is

    μ_v=(2/B) Σ_{j≥0} v/(v+α_j),
    α_j=Dπ²(j+1/2)^2/B²,
    ν(dt)=(2/B) Σ_{j≥0} α_j exp(−α_j t)dt.                 (7)

For a self-contained derivation use the one-target interval [0,B]. Its Dirichlet-at-0 Neumann-at-B eigenfunctions φ_j normalized in L² have wave numbers k_j=π(j+1/2)/B, and <1,φ_j>²=2/(B k_j²). For w=1−h_v, solve (v−DΔ)w=v with homogeneous mixed boundary conditions. Hence ∫h_v=Σ α_j/(v+α_j)<1,φ_j>². Integrating the homogeneous equation for h_v gives μ_v=(v/D)∫h_v. Substitution proves the first equality. The second follows by integrating each positive exponential density against (1−e^{-vt}), monotone convergence; ν integrates min(1,t) since Σ1/α_j<∞. Uniqueness of Lévy measure identifies it. This is also the classical tanh partial fraction expansion. A simple numerical cross-check at 18 choices of B,D,v using 10,000 terms had all positive errors bounded by 2vB/[Dπ²(10000−1/2)] (not a proof; the derivation above is exact).

For each good subordinator component j, the intensity of jumps per local-time unit is (2/B) α_j/(α_j+λ), with lifetime Exp(α_j+λ). This is the good part e^{-λt}ν(dt). Independently choose a bad mark index j with weight proportional to λ/(α_j+λ), because the component mass in (1−e^{-λt})ν(dt) is (2/B)λ/(α_j+λ). Conditional on this index, the bad duration has density

    α_j(α_j+λ)/λ [e^{-α_j t}−e^{-(α_j+λ)t}], t>0,

which is the sum of independent Exp(α_j) and Exp(α_j+λ) variables. Conditional on duration, its count mark is Pois(λt) conditioned positive, independently of everything else given t. A countable normalized bad index distribution is fully specified; its weights are bounded above by a constant times (j+1)^−2 and can for example be sampled by exact rejection with telescoping proposal p_j=1/[(j+1)(j+2)], using any valid finite domination constant from the explicit weights. The normalization or acceptance probability is given by the known μ_λ.

Sample K, failed gaps, marks and W as in Section 2. Then conditional on the independent W, for each good component j sample a Poisson number with mean W*(2/B)α_j/(α_j+λ) and sum that many Exp(α_j+λ) durations; sum these component durations and the finite bad durations. Add first hitting time from x and its independently conditional Poisson count when needed. This is a constructive exact-in-law representation, with an infinite sum for the good duration (not an assertion of exact finite random computational cost for drawing the real variable). Truncating good components at j<J gives a monotone duration approximation with expected omitted amount

    ≤ (2 E W/B) Σ_{j≥J}1/α_j
    ≤ 2 B E W/[Dπ²(J−1/2)] for J≥1.

The first equality uses conditional expected omitted duration at W and α_j/(α_j+λ)^2≤1/α_j. The final sum bound follows by integrating the decreasing x^-2 function from J−1/2. Thus Markov bounds time-error probability at any prescribed tolerance; if only bounded 1-Lipschitz observables of the joint law in the time coordinate are used, expectation error has this same bound. All other sampled components stay exact. This provides a controlled sampler for the depletion law, unlike an unchecked time-step approximation to local time near the boundary.

## 5. Joint sharp high-reset limit

Keep B,D,ℓ and x fixed; let λ→∞. Then m=μ_λ=√(λ/D)(1+O(e^{-2 B√(λ/D)})), q=e^{-ℓ m}, M_K=q^{-1}−1, M_W=M_K/m, M_T=c M_W, M_N=λ M_T. These diverge and by (6), E T∼M_T, E N∼M_N. We claim

    (T/M_T, W/M_W, K/M_K, N/M_N) ⇒ (Z,Z,Z,Z),
    Z standard exponential,                                              (8)

with convergence of every mixed nonnegative integer moment.

For Laplace variables t,v,w,r≥0 set s=t/M_T, z=v/M_W, y=e^{-w/M_K}, u=e^{-r/M_N}. Then d=s+λ(1−u)∼(t+r)/M_T (with zero cases interpreted as additive o(1/M_T)), so μ_d=(t+r)/M_W+o(1/M_W). Also μ_a−m=o(1) since μ'_λ=O(λ^−1/2) by the interval formula, and s→0. Hence e^{-ℓ(z+μ_a)}=q(1+o(1)). Rewrite the denominator in (4) as

    1−y + y(μ_d+z)/(μ_a+z) + y(1−(μ_d+z)/(μ_a+z)) e^{−ℓ(z+μ_a)}.

The first, second and third terms divided by q converge respectively to w, t+r+v, 1, because m M_W=M_K=(1−q)/q, and μ_a∼m. The prefactor h_d(x) tends to 1. Therefore the joint transform tends to 1/(1+t+v+w+r), the transform of the common exponential vector, proving (8).

For all joint moments, use a small positive exponential moment of the sum of the four normalized coordinates. Set instead t=v=w=r=−η with fixed 0<η<1/4. The same asymptotics yield denominator/q→1−4η>0 and limiting exponential moment 1/(1−4η); it remains to justify formula (4) for these signed arguments rather than analytic continuation alone. For sufficiently large λ, a=s+λ>0 and d=s+λ(1−u)>−α_0/2, since |s|=η/M_T and |λ(1−u)|=O(1/M_T). The Lévy integrals converge for d>−α_0 by (7), and μ_d is their real analytic extension with μ_d=c d+O(d²) near zero. Positive exponential weights for good durations and bad durations/counts are finite on each gap r≤ℓ for exactly this range: the good exponent is finite with a positive, bad mark integral is difference of the finite signed exponent integrals. The first-hit exponential moment h_d(x) also finite for |d|<α_0 (for both endpoints, principal Dirichlet eigenvalue Dπ²/b²=α_0, for single endpoint, mixed eigenvalue α_0), by the elementary absorbing heat semigroup or hitting ODE. All quantities in single-cycle expectation thus finite; the failed-cycle multiplier is nonnegative and less than 1 eventually by the just-derived positive denominator. The same direct geometric summation proves (4) for these variables. This yields uniform exponential integrability of the nonnegative sum of normalized coordinates as λ grows, which implies uniform integrability of every mixed polynomial. Weak convergence then gives all joint integer moments, of total degree p equal p! in the limit. In particular no assumption of independence between the normalized variables is correct: their fluctuations are asymptotically perfectly coupled.

The original scalar completion mean grows as c√(D/λ) exp(ℓ√(λ/D)), but its normalized fluctuation stays nondegenerate. This identifies an exact rare long reset-free interval in the local-time clock, and joint depletion-time/reset/physical-contact fluctuations. It is a mathematical model prediction, not an experimental finding.

## 6. Boundary resolvent perspective (credited prior and further simplification)

For completeness, the general arbitrary-IID reset survival kernel inverse and original question are He prior as above. He Appendix B Eqs. (36)–(38) already gives the Poisson boundary reduction. An independent equivalent derivation, which yields the prior scalar formula independently of the excursion proof, is given here for context. Let P_s be the Laplace hitting extension of data on Γ, E_a the unreset inverse local time semigroup on Γ at fixed ℓ, R_N(a) the Neumann resolvent, γ the boundary trace. The killed integral K_a f=E_x∫_0^τ e^{-at}f(X_t)dt equals R_N(a)−P_a E_a γR_N(a) by splitting ordinary resolvent at τ. The first-reset equation F=P_a E_a1+λK_aF, and the first-target-hit argument gives F=P_s u, u=γF. Thus

    F=P_s [I−A_s]^(-1) E_a1, 
    A_s=(I−E_a) λγR_N(a)P_s=λγK_aP_s,  ||A_s||∞≤λ/(s+λ).

This sums all intermediate spatial integrals on the boundary. For smooth full Γ or a union of boundary components, E_a=exp(−ℓ M_a) with M_v the classical outward Dirichlet-to-Neumann operator for (v−DΔ); the elliptic correction λR_N(a)P_s g=P_s g−P_a M_a^{-1}M_s g shows λγR_N(a)P_s=I−M_a^{-1}M_s on smooth data. In scalar setting M_v1=μ_v1, so the boundary inverse gives (5). The general resolvent, Poisson boundary reduction, scalar law and mean are not our novelty claims; the explicit joint excursion representation (4), controlled sampler (7), and joint high-rate law (8) are the proposed strengthening. No external peer review or settled research priority, and no new original-resolution claim.
