# Renewal NOB on the diffusion scale: stationary reflected Brownian limit, actual empty-start path law, and joint vanishing-budget optimum

Two independent internal mathematical/source audits passed, 27 December 2026. Same source program, not an additional named problem count.

Primary source J. Spencer, M. Sudan, K. Xu, *Queuing with future information*, Ann. Appl. Probab. 24 (2014), 2091–2142, arXiv:1211.0618 https://arxiv.org/pdf/1211.0618, §8 (physical p45) suggests non-Poisson inputs and diffusion approximations. Its original objective (§2.4, Def4) is expected limsup event-indexed average number waiting in a potential-service-token queue. The fixed-p renewal parent manuscript establishes the exact NOB future-deficit identity and the policy-independent finite-window lower bound. Here p also tends to zero. We explicitly credit classical Kingman heavy traffic and Iglehart–Whitt renewal functional heavy traffic: Kingman (1961) https://doi.org/10.1017/S0305004100036094 and (1962) https://doi.org/10.1111/j.2517-6161.1962.tb00465.x; Iglehart–Whitt (1970) *Multiple channel queues in heavy traffic I*, Adv. Appl. Probab. 2, 150–177 (direct author PDF https://www.columbia.edu/~ww2040/MultipleChannel1970one.pdf), and II, 355–369 https://www.columbia.edu/~ww2040/MultipleChannel1970II.pdf. No claim of a new ordinary-queue reflected Brownian theorem. The specific contribution is transfer to actual anticipative NOB, including empty-start path law and joint optimal-cost scaling from a budget-aware lower bound; no claim of first priority, necessity of lookahead or actual assigned-workload GI/GI/1. The already-settled lookahead necessity is due to Xu (2015) https://web.stanford.edu/~kuangxu/papers/LB_Xu15.pdf.

## 1. Statement

Independently stationary renewal arrival and service-token streams have intensities \(\lambda,s=1-p\), with gaps \(X/\lambda,Y/s\) for fixed strictly positive nonarithmetic gap distributions, \(EX=EY=1\), and \(E X^{2+\kappa}+E Y^{2+\kappa}<\infty\), \(\kappa>0\). Set \(\delta=\lambda-s>0\) and \(\epsilon=1-\lambda\ge0\), and consider a sequence with \(\lambda,s\to1\), so \(\delta,\epsilon\to0\). The deletion budget per calendar-time unit is \(p=1-s=\delta+\epsilon\). Write \(\sigma^2=\operatorname{Var}(X)+\operatorname{Var}(Y)>0\). The stationary law \(P\) and merged-event Palm law \(P^0\) depend on \(\lambda,s\) throughout. Under \(P^0\), exclude the event at zero from all future counts and use a mixture of an arrival-Palm renewal independent of stationary service, and vice versa, with weights \(\lambda/(\lambda+s)\), \(s/(\lambda+s)\). Rates can be restricted to \([1/2,2]\).

Define the stationary future deficit, with ordinary right-continuous convention,
\[
R(t)=\sup_{u\ge0}\{S(t,t+u]-A(t,t+u]\}.
\]
Let \(Q^0\) be the physical no-deletion queue started empty at 0 under either initial input law; let \(Q^{NOB}\) be source NOB on this queue. Its budget and eventual equality to \(R\) are as in the parent proof, by the deterministic future-minimum identity. In particular it is not initially stationary.

**A (stationary path limit).** Under both \(P\) and \(P^0\),
\[
(\delta R(t/\delta^2):t\ge0)\ \Rightarrow\ (W(t):t\ge0)
\quad\text{in }D_{\rm loc}\text{ with }J_1,
\]
where \(W\) is stationary reflected Brownian motion of variance rate \(\sigma^2\) and drift \(-1\). Also \(\delta E R(0)\to\sigma^2/2\) under each law. Thus the scaled NOB event and calendar long-run costs converge to the same exact constant. This conclusion requires only \(\lambda,s\to1\), not any assumption on their relative gaps.

**B (actual empty-start NOB path limit).** Let \(Z(t)=\sigma B(t)+t\), \(U(t)=Z(t)-\min_{0\le v\le t}Z(v)\). Under either initial input law,
\[
(\delta Q^{NOB}(t/\delta^2):t\ge0)\ \Rightarrow\
\left(U(t)-\inf_{v\ge t}U(v):t\ge0\right).
\]
The limit is continuous, starts from zero, and is anticipative (involves the whole future). We do not replace it by a stationary process at time zero or assert its law at the first deletion epoch.

**C (joint vanishing-budget optimum).** Let \(C^*_{\lambda,\infty}(\alpha)\) be the full offline optimum, for \(\alpha=\mathrm{time},\mathrm{event}\), exactly as defined in the parent: infimum over all policies respecting deletion rate budget \(p\), of the expected limsup average queue in calendar time or over merged-event slots. If \(\epsilon/\delta\to0\), then
\[
\lim\delta C^*_{\lambda,\infty}(\alpha)
=\lim\delta C_{\lambda}^\alpha({\rm NOB})
=\sigma^2/2.
\]
This is an actual optimum over arbitrary offline policies with a.s. rate constraint, not simply a stationary queue approximation. We do not claim optimality with the same constant when \(\epsilon/\delta\) fails to vanish. Since \(p=\delta+\epsilon\), in the stated regime one may replace \(\delta\) with \(p\) in the cost scaling alone. No conclusion on optimal finite-window scaling is included.

## 2. Delayed-renewal estimates uniform in the rates

Fix \(q\in(2,\min(2+\kappa,4)]\). Consider a rate-\(r\) renewal count \(N_r(t)\) excluding zero, with inter-event gaps \(G/r\), \(EG=1,E G^q<\infty\), and first strictly positive point \(D\). Under a stationary start, \(D\) has equilibrium residual law \(P(rD>x)=E[(G-x)_+]\); thus \(E D^{q-1}=E G^q/(q r^{q-1})\), uniformly bounded. Under a Palm start \(D\sim G/r\); the same uniform bound holds. Future gaps after the first point are iid \(G_i/r\). Write \(\tau_k=D+(G_1+\cdots+G_{k-1})/r\), \(k\ge1\).

We need the uniform estimate
\[
P\left(\sup_{0\le v\le T}|N_r(v)-rv|\ge a\right)
\le C_q\{T^{q/2}a^{-q}+a^{-(q-1)}\},
\quad T\ge1,\quad 2\le a\le T.
\tag{1}
\]
To verify, take \(M=\lceil 8T\rceil+2\). On \(N_r(T)<M\), each v with \(N_r(v)=k\ge1\) satisfies \(\tau_k\le v<\tau_{k+1}\); for k=0 use \(0\le v<\tau_1\). Therefore deviations are bounded by
\[
1+\max_{1\le j\le M}|r\tau_j-j|
\le |rD-1|+1+\max_{0\le i<M}\left|\sum_{j=1}^i(G_j-1)\right|.
\]
If \(N_r(T)\ge M\), then \(\tau_M\le T\), hence \(|r\tau_M-M|\ge M-2T\ge6T\ge a\). In either case, a deviation of size a implies the displayed upper bound at least a (for a in a bounded interval enlarge C). Doob's L^q maximal inequality and Rosenthal's moment inequality give
\[
E\max_{0\le i<M}\left|\sum_{j=1}^i(G_j-1)\right|^q
\le C_q\left(M E|G-1|^q+(M \operatorname{Var}G)^{q/2}\right)\le C_q'T^{q/2}.
\]
With Markov's inequality at threshold a/3 for this maximum and \(|rD-1|\), obtain (1). Independence of D and the later gaps is standard renewal structure but not necessary for this bound.

Let \(H(t)=S(0,t]-A(0,t]\), of mean drift \(-\delta\) in the sense that its deterministic centering is \(-\delta t\). Under either input law, (1) and union bound control \(\sup_{[0,T]}|H(v)+\delta v|\) by twice the two count maxima. For small enough \(\delta\), for \(T\ge K/\delta^2\), \(K\ge1\), the event that some \(v\in[T,2T]\) has \(H(v)\ge-\delta v/2\) entails a deviation of at least \(\delta T/2\) for one of the sums, thus for at least one count a deviation \(\delta T/4\). Applying (1) at horizon \(2T\), summing \(T=2^j K/\delta^2\), yields
\[
P\left(\exists v\ge K/\delta^2:H(v)\ge-\delta v/2\right)
\le C\{K^{-q/2}+(\delta/K)^{q-1}\}.
\tag{2}
\]
Constants independent of \(\lambda,s\), and of time/Palm law.

For \(x\ge1\), let \(T=x/\delta^2\). On \([0,T]\), \(H(v)>x/\delta\) implies \(H(v)+\delta v>x/\delta\). On \([2^jT,2^{j+1}T]\), \(H(v)>x/\delta\) implies a deviation \(>\delta 2^jT\). Apply (1) at horizons T and \(2^{j+1}T\), thresholds \(x/(2\delta)\) and \(\delta 2^jT/2\), respectively, then sum. This proves
\[
P(\delta R(0)>x)\le C\{x^{-q/2}+(\delta/x)^{q-1}\},\quad x\ge1.
\tag{3}
\]
The RHS is integrable uniformly in x and tends to zero in integrated tail as the lower integration limit tends to infinity because \(q/2>1,q-1>1\). Hence \(\{\delta R(0)\}\) is uniformly integrable under both laws. All uses of (1) take a between 2 and T for sufficiently small \(\delta\), uniformly in \(x,K\ge1\).

## 3. Functional limit and infinite-future localization

The iid Donsker theorem and inverse mapping for the partial-sum process give the standard renewal FCLT
\[
\delta(N_r(t/\delta^2)-rt/\delta^2)
\Rightarrow \sqrt{\operatorname{Var}G}\,B(t),\qquad r\to1.
\]
The first delay does not alter it: \(\delta D\to0\) in probability by the uniform \(q-1\) moment, and \(\delta^2D\to0\), so its count centering and scaled time shift vanish. For clarity, under a fixed mean-one law, the inverse of the graph of successive times has centered fluctuation minus the Brownian partial-sum fluctuation; scaling at rate r amounts to evaluating the unit-rate inverse count at time \(rt/\delta^2\), with r→1. The sign of Brownian motion has no distributional consequence. Apply jointly to the independent streams under stationary law and each Palm component. Thus
\[
H_\delta(t):=\delta H(t/\delta^2)\Rightarrow H_*(t):=\sigma B(t)-t,
\tag{4}
\]
in \(D_{\rm loc}\); same limit under either mixture. The deterministic \(-\delta\) drift gives \(-t\) after scaling.

For \(0\le t\le L<K\), define the finite-horizon future-max map
\[
F_K(h)(t)=\sup_{t\le v\le K}h(v)-h(t).
\]
It is 2-Lipschitz in the sup norm on [0,K]. For càdlàg f it is càdlàg: the running future supremum is nonincreasing and right-continuous (including the endpoint value by right continuity of f), with finite left limits. The original \(\delta R(t/\delta^2)=\sup_{v\ge t}H_\delta(v)-H_\delta(t)\) agrees exactly with \(F_K(H_\delta)\) on [0,L] whenever \(\sup_{v\ge K}H_\delta(v)<\inf_{0\le t\le L}H_\delta(t)\). By (2), the first quantity is at most \(-K/2\) except with probability \(C(K^{-q/2}+(\delta/K)^{q-1})\); by (4), the inf over [0,L] is tight. Consequently the discrepancy probability tends to zero in the iterated limit \(\lim_{K\to\infty}\limsup_{\delta\to0}\). The same localization holds almost surely eventually in K for Brownian \(H_*\), since \(H_*(v)\to-\infty\). At continuous h the \(J_1\) convergence implies uniform convergence on compact intervals, so the continuous mapping and converging-together theorems prove the claimed process convergence to
\[
W_*(t)=\sup_{v\ge t}H_*(v)-H_*(t).
\tag{5}
\]
Compact intervals suffice because the limit is continuous. Stationarity and identification in law: extend H_* to a two-sided Brownian motion with drift −1. Set \(\widehat H(t)=-H_*(-t)\), again a two-sided Brownian motion of identical drift and variance. Then \(W_*(-t)=\widehat H(t)-\inf_{u\le t}\widehat H(u)\), exactly the stationary reflection of a negative-drift Brownian motion. This is the standard stationary reflected diffusion, solving \(dV=\sigma dB-dt+dL\) with local regulator L. It is reversible: its exponential density \((2/\sigma^2)e^{-2x/\sigma^2}\) on \(x\ge0\) satisfies zero-flux detailed balance, and its generator \(\sigma^2 f''/2-f'\) with \(f'(0)=0\) is symmetric under that density by integration by parts (the reflecting diffusion semigroup is the self-adjoint semigroup of this regular one-dimensional Neumann form). Thus its reversal has the same law, and (5) is in law W of A. Alternatively the marginal exponential follows by elementary Brownian drift first passage \(P(\sup H_*>x)=e^{-2x/\sigma^2}\). The mean limit follows from (3). Stationarity of the *input* under P gives the exact NOB long-run costs by the earlier deterministic eventual identity and stationary/Palm averaging, even though the physical queue starts empty. The Palm initial law itself need not be stationary in time, but (4)–(5) show its scaled limit is stationary and the costs use stationary event averages.

## 4. Empty start

Pathwise, \(Q^0(t)=-H(t)-\min_{0\le v\le t}(-H(v))\) and source NOB satisfies
\[
Q^{NOB}(t)=Q^0(t)-\inf_{v\ge t}Q^0(v).
\tag{6}
\]
Indeed the future minimum of the original no-deletion count is nondecreasing, can increase only at an arrival by one, and increases iff that arrival is never matched under source NOB. The cumulative deletions equal that future minimum (initial minimum zero); the queue recursion is preserved because at a service with Q^0 positive and dropping by one its previous future minimum is at most the new Q^0, so the deleted queue still has a customer to serve. Originally idle tokens remain idle. This establishes (6) directly for every path with positive net arrival drift.

From (4) and the past-reflection Lipschitz map, \(\delta Q^0(t/\delta^2)\Rightarrow U(t)\) on compact intervals; Brownian sign symmetry gives the Z of B. To make (6) a continuous mapping in the limit, truncate its infimum at K. Whenever \(\inf_{v\ge K}\delta Q^0(v/\delta^2)>\sup_{t\le L}\delta Q^0(t/\delta^2)\), the finite-K and full inf agree on [0,L]. Since \(Q^0(t)\ge-H(t)\), (2) bounds the former from below by K/2 except with probability tending uniformly to zero as K→∞. The latter quantity is tight by convergence on [0,L]. The limiting reflected positive-drift path also goes to +∞. Finite-K future inf is as Lipschitz and càdlàg as the max in §3. Converging together proves B. This is the actual initial empty queue, not a stationary-start proxy. Its limiting value at zero is zero because U(0)=0 and U nonnegative. No claim about the convergence of random times of first deletion, which are not continuous functionals in general.

## 5. Optimal cost, not just NOB

We give the finite-window lower bounds, in order to explicitly connect the diffusion to the source objective. For any feasible policy, denote by \(D^\pi(t)\) its discarded arrivals through t, by \(I^\pi(t)\) unused service tokens, and by Q its queue. Conservation over \((t,t+u]\) yields
\[
Q(t+u)=Q(t)+A(t,t+u]-D^\pi(t,t+u]-S(t,t+u]+I^\pi(t,t+u].
\]
Nonnegativity and monotonicity of \(D^\pi,I^\pi\) therefore imply
\[
Q(t)\ge \sup_{0\le u\le w}H(t,t+u]-I^\pi(t,t+w].
\tag{7}
\]
If the policy has a finite pathwise limsup average queue, \(Q(t)/t\to0\) on that path for calendar mean: a putative \(Q(t)\ge\eta t\) forces \(Q(v)\ge\eta t/2\) over \(v\in[(1-c)t,t]\) for c small using the arrival LLN and the upper bound on queue increases by arrivals, hence creates a mean of order t. For the event mean, the same reasoning uses increments bounded by one, \(Q_j/j\to0\), and \(T_j/j\to1/(\lambda+s)\). Conservation with deletion budget rate \(\le p\), arrival rate \(\lambda\), service rate s then gives \(\limsup I^\pi(t)/t\le p-\delta=\epsilon\). Paths with infinite corresponding queue mean automatically satisfy any finite lower bound. On finite-mean paths,
\[
\limsup_{T\to\infty}\frac1T\int_0^T I^\pi(t,t+w]\,dt
\le w\epsilon,
\]
because each idle event is counted in at most a length-w window, and \(\limsup_{T\to\infty}I^\pi(T+w)/T\le\epsilon\). Stationary ergodic averaging of the truncated deficit in (7) now gives \(C_\mathrm{time}^*\ge E_P R_w(0)-w\epsilon\), where \(R_w(0)=\sup_{u\le w}H(u)\). This bound holds for every policy, not just stationary or causal ones; independence/ergodicity concerns only the input. Similarly for an event-index window of the next \(\ell\) merged events, each idle event is counted at most \(\ell\) times, unused tokens per event at most \(\epsilon/(\lambda+s)\). Let \(T_\ell\) be the \(\ell\)th merged event strictly after zero; \(T_0=0\). Palm ergodic averaging yields
\[
C_\mathrm{event}^*\ge E_{P^0}\sup_{u\le T_\ell}H(u)-\ell\epsilon/(\lambda+s).
\tag{8}
\]
Average of nonnegative truncated deficit exists in extended sense by ergodic theorem; here it is even integrable by (3) (for all sufficiently small δ). Joint renewal stationary and event-Palm ergodicity holds under our nonarithmetic hypothesis. The objective is expectation of pathwise limsup in the source, not limsup of expected queue; the pathwise argument specifically covers it.

Fix K>0 and take \(w=K/\delta^2\) in (7). By (4), uniform integrability from (3), and continuity of the running maximum at the Brownian limit,
\[
\delta E_P R_w(0)\to E\sup_{0\le t\le K}H_*(t).
\]
For (8) take \(\ell=\lfloor(\lambda+s)K/\delta^2\rfloor\). The renewal LLN on diffusion time scale, indeed (4)'s individual renewal FCLTs, give \(\delta^2T_\ell\to K\) in probability under the Palm mixture: the combined counts at \((K\pm h)/\delta^2\) differ on the \(\delta^{-2}\) scale, so squeeze the inverse clock. Consequently \(\delta\sup_{u\le T_\ell}H(u)\Rightarrow\sup_{t\le K}H_*(t)\) by (4) and compact continuity; dominated in UI by \(\delta R(0)\), so expectations converge under \(P^0\) too.

The scaled budget penalties in (7)–(8) are at most \(K\epsilon/\delta\), which tend to zero for fixed K exactly in the stipulated regime. Thus \(\liminf\delta C^*_\alpha\ge E\sup_{0\le t\le K}H_*(t)\) for every fixed K. Let K↑∞ by monotone convergence to \(\sigma^2/2\). A provides the matching upper bound from feasible NOB and its exact component costs. This proves C. No interchange of optimization with a diffusion limit or assumption on the asymptotic existence of stationary optimal policies is used.

## Priority and scope

Conventional exact-source and author-title search for NOB, non-Poisson diffusion, reflected Brownian and vanishing-budget admission control returned the original paper, its Poisson lookahead follow-up, and ordinary queue heavy-traffic papers (Kingman, Iglehart–Whitt and later stationary interchange work, all credited). No identical anticipative NOB empty-start path formula and joint-budget renewal optimal constant was located in those searches. Existing repo search for arXiv:1211.0618 returned no hits before this internal program; parent main was not yet released at checking. This is provisional priority screening, not first-priority certification. No specialist registry result is inferred from absence in general search. Main fixed-p theorem remains separate and no separate named-solve count is requested for this companion.
