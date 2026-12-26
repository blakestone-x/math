# Joint regular variation and exact stationary heavy-tail externalities in M/G/1 queues
Mathematical answers to the explicit regular-variation questions §6.1.3 and §6.1.4 in Royi Jacobovic, Nikki Levering, Onno Boxma, Externalities in the M/G/1 queue: LCFS-PR versus FCFS, Queueing Systems 104 (2023), 239–267, DOI10.1007/s11134-023-09878-8. Independent internal mathematical audit passed; external review and priority remain provisional.

## 1. Source and theorem
Stable M/G/1 with Poisson arrivals rate λ>0, iid nonnegative service X with 0<m=EX<∞, ρ=λm<1. Assume tail Gbar(t)=P(X>t)=t^-α L(t) (positive slowly varying L), α>1. Let B be one ordinary busy period initiated by a service sampled from G, and N the total number served in that busy period (including initiator). Let S=(S1,S2) denote bivariate compound Poisson process rate λ with marks (B,N), as in the source Theorem1. Fix an additional customer of service x>0 and initial residual services vector v=(v1,...,vn) with nonnegative entries. Write V=Σv_i and w_k=Σ_{i=k}^n v_i (the source's w_k=V−Σ_{i<k}v_i). Source equations (9)–(10) give coupled externalities
 EL(x,v)=nx+Σ_{k=1}^n[S1(w_k+x)−S1(w_k)],
 EF(x,v)=∫_0^x S2(V+y)dy.
Interpret empty queue n=0 as EL=0. The source §6.1.3 explicitly asks if (B,N) and this coupled pair are jointly regularly varying given regularly varying service. We provide exact limiting measures, not merely yes.

For a random vector Z≥0, use regular variation on E=[0,∞)^2\{0}, meaning vague convergence tested by continuous compactly supported functions away from 0. Let ν_α(dr)=αr^{-α−1}dr on (0,∞). Denote T=V+x>0, h(s)=Σ_{k=1}^n 1{w_k<s≤w_k+x} and g(s)=min(x,(T−s)_+) for s≥0. Then:

(i) (B,N) is jointly regularly varying:
  P((B,N)/t∈·)/P(X>t) → (1−ρ)^(-α−1) ∫_0∞ δ_{r(1,λ)}(·) ν_α(dr).       (A)
In particular, its entire angular measure is concentrated on the single positive ray; no asymptotic independence between large B and large N.

(ii) Source coupled externalities have exact joint tail measure
  P((EL,EF)/t∈·)/P(X>t)
       → λ(1−ρ)^(-α−1) ∫_0^T ∫_0∞ δ_{r(h(s),λg(s))}(·) ν_α(dr) ds.    (B)
A zero direction means no mass in E. Thus fixed x>0 guarantees a nonzero tail measure, and if n≥1 there are interior-ray contributions (jointly large externalities); possible mass on FCFS axis depends on h. This fully answers §6.1.3 for α>1, the ordinary regularly varying stable finite-mean regime. If α=1 and service has finite mean only through a slowly varying factor, the ray argument works whenever source busy-period asymptotic (53) holds, but this boundary is not claimed unconditionally.

(iii) In FCFS steady state, let W have stationary workload distribution independent of X and of the compound Poisson process S. This is the setting §6.1.4 (PASTA and future-arrival independence). For the explicitly conjectured 1<α<2,
  P(EF(X,W)>t) ∼ [λ/(1−ρ)]^(α−1) E[X^(α−1)] P(W>t)
    ∼ {ρ/[m(1−ρ)(α−1)]} [λ/(1−ρ)]^(α−1) E[X^(α−1)] t Gbar(t).     (C)
Here EF(X,W)=∫_0^X S2(W+y)dy, and the workload tail is the classical one. Thus the exact regular-variation index is 1−α, exactly the source conjectured one-degree-heavier behavior, with explicit coefficient. No claim of this same formula for α≥2, when different heavy inputs compete.

## 2. Busy-period joint tail measure
Known source Eq(53): for regular varying service with α>1, P(B>t)∼(1−ρ)^-1 Gbar((1−ρ)t), hence C_B=(1−ρ)^(-α−1) multiplier relative to Gbar(t). Source gives first proof reference [8] De Meyer and Teugels, and later wider classes. This existing univariate theorem is the only specialized busy-period-tail result required. We do not use independence of B,N (false).

Let A(u) be the arrival Poisson process of an ordinary busy period, with A(0)=0 after the initial job. Then pathwise N=1+A(B), using convention at busy-period boundary (arrival exactly at emptying a.s. absent). The workload reaches zero after B; each arrival before its emptying is served, so count identity. B finite a.s. under ρ<1. A remains defined even after B. For fixed M,ε>0,
 P(sup_{0≤u≤Mt}|A(u)−λu|>εt) ≤ C exp(−ct).
For completeness, apply positive exponential martingales exp(θ(A(u)−λu)−λu(e^θ−1−θ)) and their analogues at −θ. Doob's maximal inequality bounds each crossing by exp(−θεt+λMt(e^θ−1−θ)) or corresponding negative-θ cumulant; choose small θ>0 depending M,ε with λM O(θ²)<θε/2. Constants positive. This is a deterministic horizon; no invalid conditioning on stopping time as independent Poisson variable. Thus on {B≤Mt}, deviations of N−λB above εt (for large t absorb +1) are exponentially improbable. Also
 limsup P(|N−λB|>εt)/Gbar(t) ≤ lim P(B>Mt)/Gbar(t)=C_B M^-α.
Let M→∞ to obtain o(Gbar(t)) for each ε>0. Consequently normalized (B,N) is tail-equivalent to (B,λB) on scale t. Scalar regular variation of B yields (A) by mapping r→r(1,λ). Explicit test-function justification: compact support bounded away from 0 gives bounded modulus of continuity on slightly enlarged support; deviations >ε normalized contribute o(Gbar); smaller deviations force B/t in fixed radial interval bounded away from zero and give error bounded by modulus times O(Gbar). Send ε→0. Same proof yields convergence of tails outside fixed norm thresholds since max norm tail of N is controlled by comparison to B plus o(Gbar). Thus total norm tails asymptotic positive finite constant times Gbar.

## 3. Externalities as a marked compound Poisson tail measure
Let points s_j of rate-λ Poisson process on (0,T], with iid marks (B_j,N_j) independent points. Use source Theorem1 so jointly
 (EL,EF)=(nx,0)+Σ_{s_j≤T}(h(s_j)B_j,g(s_j)N_j).
First coordinate follows overlapping intervals, second by Tonelli finite sum: a jump at s is integrated over y∈[0,x] such that V+y≥s, length g(s). This also works with zero residual components or coincident w_k; endpoints null for uniform points. Conditional on count Q on (0,T], the point marks have iid unsorted uniforms U on (0,T] independent of marks, and Q~Poisson(λT). Therefore distribution is sum of Q iid nonnegative vectors Z=(h(U)B,g(U)N) plus deterministic shift.

For bounded h,g, replacing N by λB in Z is tail-negligible by §2. For each fixed U=s, scalar mapping of B gives limit C_B∫ δ_{r(h(s),λg(s))}ν_α(dr). A continuous compactly supported test f vanishing near zero, evaluate at r a(s); the prelimit expectation normalized by Gbar is dominated uniformly in s by C P(B>ct)/Gbar(t) with c>0 determined by norm support and max_s||a(s)||; zero coefficient is harmless. Dominated convergence integrates s, even where h jumps. So individual mark limit is C_B/T ∫_0^T∫δ_{r(h,λg)}ν_α ds. The mark has norm tail asymptotic positive finite constant times Gbar, by analogous test/threshold argument or direct scalar B tail after replacement; positive since g(s)>0 almost everywhere on (0,T).

We recall and prove the finite Poisson single-large-mark passage needed here. For fixed q≥1, iid Z_j with norm tail O(Gbar(t)), each pair with norms >εt has probability O(Gbar(t)^2) for fixed ε>0. Excluding those pairs, at most one mark has norm >εt; if none then sum norm≤q εt, which lies outside support of any test function vanishing on fixed radius a>0 for ε<a/q. If one, sum differs from that single mark by at most q εt. Whenever test difference possibly nonzero the big mark must have norm≥(a−qε)t, so scaled expectation error ≤modulus(qε) times q O(Gbar(t)) plus O(Gbar(t)^2) for pair events. In particular the sum's normalized vague measure tends to q times the single-mark measure. This remains true after deterministic shift (nx,0), which is o(t).

To pass random q, for all q≥1, event sum norm ≥a t implies some mark norm≥at/q by triangle inequality, giving q P(||Z||≥at/q). By regular variation and Potter bounds, for at/q≥t0 this expression divided by Gbar(t) ≤ C_a q^{α+ε+1} (choose any ε>0). For q>at/t0, use trivial ≤1/Gbar(t)≤C t^{α+ε}≤C' q^{α+ε}. The same bound accommodates deterministic shift for all large t, replacing a by a/2. This polynomial dominates test expectations uniformly, integrable under Poisson Q. Dominated convergence gives E[Q]=λT times single-mark limit. This is exactly (B). For example joint upper rectangles have limits
 P(EL>ut, EF>zt)/Gbar(t) → λ C_B∫_0^T min{(h(s)/u)^α,(λg(s)/z)^α}ds
for u,z>0, since boundary radial levels have zero ν_α measure; control arbitrarily large marks by norm tail and Potter as above. Marginal constant for LCFS is λ C_B∫h^α ds, equivalent to source Eq57; FCFS constant λ C_B λ^α ∫g^α ds = λ^(α+1)C_B x^α(V+x/(α+1)). Prior Theorems3–4 and Remark14 concern univariate tails and are credited, not claimed as new. The joint measure and ray argument answer the source's specific new question.

## 4. Exact stationary FCFS tail
Under source stationary arrival setup, W is independent of next customer's X and future Poisson/service randomness. Source Theorem1 decomposition holds conditionally at each deterministic W,X, with common law of compound Poisson S independent of those input variables, so may construct independent W,X,S for analyzing EF. Set β=α−1∈(0,1) and c=λ E[N]=λ/(1−ρ)>0. The mean N identity follows classical branching or busy-period arrival martingale; it is also given in source Eq26. Compound Poisson S2 has E[S2(u)]=cu and a.s. S2(u)/u→c by renewal-reward law or Poisson and iid SLLNs.

The stationary M/G/1 workload has
  P(W>t)∼ρ/(1−ρ) · (1/m)∫_t∞ Gbar(y)dy
   ∼ρ/[m(1−ρ)β] · t Gbar(t).                                      (W)
For clarity, Pollaczek–Khinchine representation is geometric sum of iid residual-size distribution with density tail Gbar(t)/m and survival (1/m)∫_t∞Gbar. Number has P(K=k)=(1−ρ)ρ^k, independent residuals. Karamata gives residual tail RV exponent −β. Finite geometric random sum tail equivalent E[K] times residual tail, by ordinary subexponential regular variation or the same single-large-mark proof and polynomial domination in §3, hence (W). This existing stationary workload theorem is prior.

Claim: P(S2(W)>t)∼P(W>t/c)∼c^β P(W>t). Prove with no variance requirement or light-tail marks. For ε∈(0,1), lower bound from W>(1+ε)t/c and independent S2((1+ε)t/c)>t, second probability→1 by SLLN and monotonicity. For upper choose δ>0 small, split W≤δt, δt<W≤(1−ε)t/c and W>(1−ε)t/c. First term by conditional Markov:
 P(S2(W)>t,W≤δt) ≤ c E[W1{W≤δt}]/t.
Karamata upper on ∫_0^{δt}P(W>u)du gives limsup of ratio to P(W>t) ≤ c δ^{1−β}/(1−β) (exact truncated coefficient not necessary). On middle event independence and monotonicity give ≤P(W>δt) P(S2((1−ε)t/c)>t) = o(P(W>t)) for fixed δ,ε by SLLN. Last term ratio tends (c/(1−ε))^β. Send δ→0 then ε→0; lower similarly. This is why β<1 matters, and it does not assume finite variance of S2 or integrability of W (which has infinite mean).

Write source exact integral as EF(X,W)=X S2(W)+R, where
 0≤R=∫_0^X[S2(W+y)−S2(W)]dy ≤ X[S2(W+X)−S2(W)].
The first factor S2(W) independent of X by construction, has tail RV -β. Since E[X^(β+η)]<∞ for some η>0 (β<α), Breiman's lemma gives
 P(XS2(W)>t)∼E[X^β] P(S2(W)>t).
We can cite classical Breiman theorem for nonnegative independent factors, or derive by conditioning X, scalar RV, Potter bounds dominated by X^(β±η), with X huge tail negligible as E[X^(β+η)] finite. No moment condition on S2(W) itself.

Choose p satisfying β<p<min(1,α/2), possible since α<2 and β<α/2, β<1. Conditional W=w,X=x, stationary increments of S2 independent inputs yield E[(S2(w+x)−S2(w))^p] ≤ (cx)^p by Jensen concavity for 0<p<1. Thus E[R^p]≤c^p E[X^(2p)]<∞. Hence P(R>εt)=O(t^-p)=o(P(W>t)) for every fixed ε>0 since p>β and L slowly varying. Nonnegative R may be dependent on main term, but lower bound by main term and upper by main exceeding (1−ε)t or remainder exceeding εt, followed by ε→0, yields (C). This is exact tail equivalence and proves conjectured exponent with constant. No unjustified uniform law for S2(W+X) or treating both heavy times as light; moment argument controls transient increment directly.

## 5. Source and prior
Direct primary journal PDF https://pure.tue.nl/ws/portalfiles/portal/307934874/s11134-023-09878-8.pdf pp5–6 Theorem1, pp18–22 (Eq53 and §6.1.3–4), journal article https://link.springer.com/article/10.1007/s11134-023-09878-8 checked 26 Dec 2026. Exact §6.1.3 asks joint RV of (B,N) and coupled (EL,EF). Exact §6.1.4 conjectures stationary FCFS index 1−ν when ν∈(1,2) (here α). We answer both in their intended scope. Existing compound-Poisson representation, busy period scalar asymptotic, Pollaczek–Khinchine and residual-tail computation, source univariate marginal estimates, classical Potter/Karamata/Breiman are credited. New candidate is explicit bivariate tail measure and stationary FCFS exact constant and proof. Source's unrelated open problems, e.g. other service disciplines, are not asserted resolved.

Conventional direct DOI/title/author plus joint regular variation stationary FCFS searches found source and related 2024 papers, no corresponding joint proof or stationary-tail equivalence. Jacobovic–Mandjes, Externalities in Queues as Stochastic Processes, Stochastic Systems 2024 DOI10.1287/stsy.2022.0021 concerns the underlying representation and transforms, moments/Gaussian analysis; its supplied abstract does not assert these heavy-tail results. Jacobovic–Levering ORL2024 DOI10.1016/j.orl.2024.107205 concerns LCFS-PR prediction variance. Exact internal repository searches DOI s11134-023-09878-8, author string and title zero. Specialist archives not asserted checked; priority remains provisional. No external acceptance or formal proof.

References:
Jacobovic, R., Levering, N., Boxma, O., Queueing Systems 104 (2023), 239–267, doi:10.1007/s11134-023-09878-8.
De Meyer, A., Teugels, J.L., On the asymptotic behaviour of the distributions of the busy period and service time in M/G/1, Journal of Applied Probability 17(3) (1980), 802–813, DOI10.2307/3212973 (source reference 8).
Classical Breiman product-tail lemma, Pollaczek–Khinchine, Karamata theorem, Potter bounds.
