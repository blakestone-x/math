# Stochastic Lorenz initial-data regularity: exact negative answer and sharp logarithmic modulus
Internally audited theorem, 28 December 2026. Two independent cold mathematical/source audits, director reconstruction and direct priority searches passed. This is a theorem on the precise stochastic differential equation in Cox–Hutzenthaler–Jentzen, not a claim about weather or hardware; external priority remains provisional.

## 1. The literal question and theorem

Sonja Cox, Martin Hutzenthaler, Arnulf Jentzen, *Local Lipschitz continuity in the initial value and strong completeness for nonlinear stochastic differential equations*, Mem. AMS 296(1481), 2024, DOI 10.1090/memo/1481, latest arXiv:1309.5595v4 https://arxiv.org/abs/1309.5595 (direct latest version 30 April 2024). The exact Lorenz drift is (4.17) and the SDE (4.19), §4.4 pp55–57, https://arxiv.org/pdf/1309.5595. Immediately after estimate (4.25), source p57 PDF page63, asks whether estimates of that form still hold for globally Lipschitz but unbounded diffusion, and separately whether strong completeness holds for nonlinear or multidimensional noise. The former universal question has a negative answer; the latter general question is not claimed here.

Fix any a>0, b,c≥0, κ>0, z0>0. Let B standard scalar Brownian motion and consider the SDE in R³
 dX = [A X + N(X)]dt + κ X dB,
 A=[[-a,a,0],[b,-1,0],[0,0,-c]],
 N(X)=(0,-X1 X3,X1 X2).
This is exactly the source drift, with a globally Lipschitz unbounded linear diffusion coefficient (one can embed as the first column of a 3×3 diffusion matrix). The counterexample holds for every positive a, including the usual Lorenz parameters.

Write x0=(0,0,-z0), xε=x0+εe1 and
 Dε(T)=sup_{0≤t≤T}|X_t^{xε}−X_t^{x0}|.
Then for every T>0 and p>0:
 (A) There is a strongly complete stochastic flow, pathwise C∞ in the initial state, with all positive moments of the supremum over any fixed finite time horizon and compact set of initial states.
 (B) For each endpoint T, the derivative DX_T^{x0} e1 has infinite p-th moment. Hence liminf_{ε↓0} E|X_T^{xε}−X_T^{x0}|^p/ε^p=∞. No local strong L^p Lipschitz estimate at x0 is possible even at a fixed time.
 (C) The sharper exact modulus is
 lim_{ε↓0} log E[Dε(T)^p]/(log log(1/ε))² = −2/(κ² T).                (1)
Thus sup-in-time strong dependence is continuous but fails to be locally Hölder of every positive exponent for every p>0. The corresponding L^p (quasi-)norm logarithmic coefficient is −2/(pκ²T). The source asks for Lipschitz, so (B) alone gives the literal negative answer; (1) gives a precise nonlinear replacement in the natural coupling. No assertion of failure of general sample-path strong completeness, no transition-semigroup/PDE regularity claim, and no fixed-endpoint Hölder lower bound beyond (B).

## 2. Exact pathwise reduction

Define G_t=exp(κ B_t−κ²t/2), so dG=κ G dB, G_0=1. For each continuous path, put X_t=G_t Y_t and solve the nonautonomous deterministic ODE
 Y'=A Y + G_t N(Y).                                               (2)
This reduction follows exactly by Itô product rule; N homogeneous quadratic, G scalar. Conversely, on every finite interval G and G^-1 finite and continuous, so local pathwise uniqueness holds (2) and the stochastic equation. Since Y·N(Y)=0,
 (d/dt)|Y|²=2Y·AY≤2||A|| |Y|².
Thus |Y_t|≤e^{||A||T}|Y_0| on [0,T], global existence simultaneously for all initial states and C∞ dependence on initial state by finite-dimensional ODE smooth coefficient theorem with time-continuous G. The resulting jointly continuous adapted X gives strong completeness. For any compact initial set, sup |X|≤ C_T max G, whose positive moments all finite by reflection bound sup_{t≤T}B_t. This proves (A) and ensures E Dε^p finite. We use the same Brownian path for both solutions, exactly source strong stability convention.

The base solution Y^0=(0,0,−z0 e^{-ct}). For perturbed solution write Y=(u,v,w), initially (ε,0,−z0), and use
 u'=a(v−u), v'=(b−G w)u−v, w'=Guv−cw.                            (3)

## 3. Fixed-time derivative obstruction

The variational equation at negative axis, for the e1 perturbation, has third coordinate identically zero, and first two coordinates U,V solve
 U'=a(V−U), V'=(b+z0 e^{-ct}G_t)U−V, U_0=1, V_0=0.              (4)
For all paths it is cooperative (off-diagonal nonnegative), so U,V≥0 and U_t≥e^{-at}. Fix 0<t0<T and δ=T−t0. On event G_t≥M for t∈[t0,T], coefficient b+z0e^{-ct}G_t≥kM with k=z0e^{-cT}>0. Set d=max(a,1), and multiply U,V after t0 by e^{d(t−t0)}. Their differential inequalities then dominate the nonnegative system with zero diagonal and off-diagonal a,kM. By integral iteration or comparison of positive linear systems, U_T≥e^{-a t0−dδ} cosh(δ√(akM)). In physical X derivative multiply by G_T≥M. Section 4 proves this event has probability at least exp(−C(log M)²+O(log M)), so for any p>0 lower bound on E|DX_T^{x0}e1|^p grows without bound as M→∞ (exp(const √M) dominates). The derivative exists pathwise from (A), and Fatou under each sequence ε↓0 yields (B).

## 4. Gaussian lognormal event scales

For fixed t0∈(0,T), let
 q(M)=(log M+κ²T/2)/κ+1.
Consider event E_M that B_{t0}∈[q(M),q(M)+1], min_{[0,t0]}B≥−1, and min_{t0≤t≤T}(B_t−B_{t0})≥−1. The latter independent factor is strictly positive. Reflection at −1 gives exact killed transition density on y>−1 of φ_{t0}(y)−φ_{t0}(y+2), where φ_s normal density variance s. For large q, the ratio φ(y+2)/φ(y)→0 uniformly y∈[q,q+1], hence
 log P(E_M) = −(log M)²/(2κ² t0)+O(log M).                        (5)
On E_M, G_t≥g0=e^{-κ−κ²T/2}>0 for all 0≤t≤T and G_t≥M for t0≤t≤T. This justifies (4) lower event as well.

Let M_* = max_{0≤t≤T}G_t≥1. Since M_* ≤ exp(κ sup B_t), the reflection principle gives for every fixed p>0 and large m
 E[M_*^p 1_{M_*>m}] ≤ exp(−(log m)²/(2κ² T)+O(log m)).           (6)
Indeed sup B_t has same distribution as |B_T|; bound by its exponential-weight normal tail above κ^-1 log m. All constants may depend on fixed parameters, T,p,t0. No unjustified equality of sup of drifted Brownian with driftless used.

## 5. Nonlinear lower modulus: reaching a fixed transverse threshold

Fix t0<T as above. Choose a constant r>0 small enough that
 r² T e^{cT}/(2g0)≤z0/2.
Until the first time the physical transverse radius sqrt(X1²+X2²) reaches r, equation (3) gives exactly
 e^{ct}w_t=−z0+∫_0^t e^{cs} G_s u_s v_s ds
         =−z0+∫_0^t e^{cs} X1_s X2_s/G_s ds.
On E_M, the integral is at most r² T e^{cT}/(2g0), using |X1X2|≤r²/2. Hence w_t≤−(z0/2)e^{-ct} up to the stopping time. In particular (u,v) remains cooperative and nonnegative there, and u_t≥ε e^{-at}. No sign assumption was used to bound w. If no threshold is reached by T, comparison on [t0,T] with offdiagonals a and kM, k=(z0/2)e^{-cT}>0, as in §3 yields
 X1_T≥ M ε e^{-at0−dδ} cosh(δ√(akM)).
Take M=C0 (log(1/ε))², with fixed C0 large enough that δ√(ak C0)>2. Then RHS exceeds r for all sufficiently small ε, contradiction. Therefore on E_M the transverse radius reaches r somewhere in [0,T]. Since base solution transverse coordinates vanish identically, Dε(T)≥r. Equation (5) implies
 liminf log E Dε(T)^p/(log log(1/ε))² ≥ −2/(κ² t0).
This holds for every 0<t0<T independently; send t0↑T to obtain lower bound −2/(κ²T). No simultaneous limit with t0 is needed.

## 6. Matching upper modulus

For 0<ε≤1, deterministic energy bound §2 gives uniform |Y|≤K(T,z0,A). Put M=M_*≥1. Taking absolute values in (3), the transverse components satisfy a.e.
 (|u|)'≤a(|u|+|v|), (|v|)'≤(b+KM)|u|+|v|.
Then H=|u|+M^{-1/2}|v| obeys H'≤C√M H with deterministic C depending only on fixed parameters and K. This is pathwise, treating M as a finite constant of the entire chosen path, not an adapted stochastic coefficient. H(0)=ε, hence
 sup_{[0,T]}|u|≤εe^{CT√M}, sup|v|≤√M εe^{CT√M}.
The third difference Δw=w+z0e^{-ct} satisfies
 sup|Δw| ≤ T M^(3/2) ε² e^{2CT√M}.
Multiplying by G≤M and adding transverse bounds gives, enlarging constants,
 Dε(T)≤2 M^(3/2) ε e^{CT√M}+ T M^(5/2) ε² e^{2CT√M}.            (7)
Choose mε=η²(log(1/ε))² with η>0 fixed and CTη≤1/4, so mε≥1 eventually. On M≤mε the right side (7) is ≤ε^{1/2} for all sufficiently small ε because polynomial log factors are dominated by any positive power. On complement, deterministic energy for both solutions gives Dε(T)≤C' M. Hence
 E Dε(T)^p ≤ ε^{p/2}+ C'^p E[M_*^p 1_{M_*>mε}].
Use (6), log mε=2log log(1/ε)+O(1), to obtain limsup ≤−2/(κ²T), proving exact (1).

This mechanism is a rare lognormal amplification of the transverse instability whose instantaneous high-amplitude rate is of order sqrt(G), rather than G itself; the weighted comparison is what yields sharp constant 2 rather than 1/2 in the squared double logarithm. The result concerns the actual nonlinear solutions, not just linearized instability. All p>0 give same moment-log coefficient because any fixed power of the attained threshold only contributes bounded log shift.

## 7. Exact prior boundaries

The source itself explicitly cites Hairer–Hutzenthaler–Jentzen 2015 §2 for a related drift and linear diffusion counterexample. Direct https://arxiv.org/pdf/1209.6035, §2 e.g. equation (2.11), indeed gives the planar energy-preserving drift (x1 x2,−x1²) with scalar multiplicative linear diffusion x dW, loss of initial-data regularity; its transform and lognormal counterexample mechanism are prior and must be credited. Their planar example is not the source's actual 3D Lorenz drift, which has transverse amplification sqrt(G) rather than G. We make no first claim for scalar integrating factor, lognormal regularity loss, or general counterexamples. For the scalar linear diffusion case with b=a, the original source itself credits Schmalfuß (1997), Theorem 4.1, for the strong-completeness mechanism; no first claim for that property. Distinct exact result is the negative answer under literal Lorenz drift for every positive a and the sharp double-log modulus exponent for nonlinear Lorenz. Hairer–Coti Zelati's *A Noise-Induced Transition in the Lorenz System* studies additive degenerate noise invariant measures and explicitly uses frozen-axis linear instability, another related prior; no overlap with present unbounded multiplicative strong stability result found. Hutzenthaler–Jentzen Ann. Probab. 48 (2020) §3.1.2 bounded-noise Lorenz positive strong rates, prior to source.

Current live repo exact source-ID code search 1309.5595 returned none at main c8756bbfc58da57e3cf8bcd4c1af121321d454b6; 'stochastic Lorenz' only unrelated Lorenz curves. Conventional indexed exact source phrase, stochastic Lorenz multiplicative local Lipschitz, loglog, WRS/Diderot/EvidencePress/Zenodo/certXiv combinations returned source and related literature, not exact theorem. Direct WRS and Diderot source-ID and Lorenz aliases checked 28 December 2026; no matching literal result located. No absolute novelty claim. No source-wide strong completeness claim: scalar diffusion is strongly complete, so this negative stability example deliberately does not resolve the other printed open question.

## Lean-checked actual deterministic trajectory mechanism

[LorenzPath Lean module](LorenzPath-Lean/README.md): exact transformed trajectory upper and nonlinear threshold lower comparison, cancellation, cooperative positivity, and feedback control. Independently replayed 21 declarations and 42 standard-only axiom reports. Stochastic Itô/Brownian probability and endpoint modulus remain prose.
