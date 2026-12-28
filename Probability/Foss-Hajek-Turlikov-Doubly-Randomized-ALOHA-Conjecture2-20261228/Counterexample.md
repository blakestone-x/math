# Doubly randomized success/failure ALOHA: variance-dominated estimator phase, full negative answer to Conjecture 2

## Scope and source
S. Foss, B. Hajek, A. Turlikov, Doubly Randomized Protocols for a Random Multiple Access Channel with “Success–Nonsuccess” Feedback, Problems of Information Transmission 52 (2016), 151–160. Original arXiv:1304.7626v3, 9 July 2016, https://arxiv.org/pdf/1304.7626, §2 pp.3–4 and §4 pp.8–9. Final journal primary PDF also directly inspected https://hajek.ece.illinois.edu/Papers/FossTurlikovHajek15.pdf, printed p.159 Conjecture 2. Their model has iid integer arrivals of mean λ, one common probability for each queued packet, binary independent estimator coin I, exactly one attempted transmission is success J, and N'=N−J+ξ. Their A3 estimator selects p=(1−ε_h(S))/S if I=0 and p=1/S if I=1. Upon no success S'=S+C; upon success I=0 S'=S+h(S), I=1 S'=max(S−h(S),1). Allowed h(1)=0, h increasing unbounded, s−h(s) increasing unbounded (both nondecreasing), h(s)/s→0; ε_h∈(0,1/2], ε_h(s)→0, h(s) ε_h(s)^2→∞. Definition 2 declares transient if for some initial state N_t+S_t→∞ a.s.; Definition 3 calls that unstable, in contrast to stable Harris ergodicity. Conjecture 2 states every A3 stabilizes at λ<1/e. Their Theorem 1 proves existence for fixed update A1, not all A3.

**Candidate theorem:** Fix arbitrary C=1, any a∈(1/2,1) and b>0 satisfying 2b<a and a+b>1. For example a=9/10, b=3/10. Let h be the continuous piecewise-linear interpolation at integer k≥1 of floor(k^a−1), and let ε(s)=s^−b/2. For every iid nonnegative integer arrival law with finite second moment and unbounded support, mean λ>0, the exact A3 chain with these parameters satisfies for every deterministic finite initial N∈Z_≥0,S≥1
 N_t/t→λ, (1/t)Σ_{i<t}J_i→0, S_t→∞ almost surely.
In particular Poisson(λ) arrivals for every 0<λ<1/e give an original integer-state counterexample; no invariant probability, no finite mean recurrence, no weak/TV stability. The throughput is asymptotically zero. This is an intrinsic variance effect, not a technical real-state Harris obstruction. The theorem actually works all λ>0 in the stated arrival class. No assertion about all other A3 parameters or Conjecture 1.

Check admissibility: since x^a has derivative ≤a<1 on x≥1, consecutive floor increments are 0 or1. Hence h and s−h are continuous nondecreasing, h(1)=0, h(s)∼s^a and s−h(s)∼s→∞. Also 0≤h(s)≤s−1, so lower update is just s−h(s). ε(s)∈(0,1/2], decreases to zero and hε²∼s^{a−2b}/4→∞. With integer S_0 all updates are integer, as C=1. The theorem uses only these simple deterministic functions.

## 1. Uniform drift and fluctuation estimates
Write p_−=1/s and p_+=(1−ε)/s. Given state (n,s), define j_±=(1/2)n p_±(1−p_±)^{n−1} for n≥1, zero if n=0, including the natural unit probability at n=1,p=1. Set j=j_++j_−. The estimator jumps +h with probability j_+, −h with j_−, +C with 1−j. For s≥2 and any n≥0,
 |j_+−j_−|≤K ε(s),   j≤min(1,n/s).
Indeed f_n(p)=np(1−p)^{n−1}, derivative n(1−p)^{n−2}(1−np) for n≥2; on 1/(2s)≤p≤1/s≤1/2 the derivative times 1/s is bounded by a universal constant via n/s and exponential decay in n/s (for n=1 simply derivative1). The mean value theorem gives the stated bound. Also on any fixed compact 1≤s≤L, j(n,s)→0 exponentially uniformly as n→∞: p_±≥1/(2L), so j≤n(1−1/(2L))^{n−1}.

Let q=2−2a∈(0,1), and for a constant R≥0 use F(s)=(R+s)^q. Later choose R large but finite. For s→∞, h=o(s), and on [s−h,s+h],
 −F''(u)=q(1−q)(R+u)^{q−2}∼q(1−q)s^{−2a} uniformly.
Taylor's integral remainder gives for sufficiently large s (threshold depends on R, fixed), with universal c=q(1−q)/8>0 independent of R, 
 F(s±h)−F(s)≤±F'(s)h−c.
For instance eventually h² s^{−2a}≥1/2 and min(−F'')≥q(1−q)s^{−2a}/2, so curvature half-factor permits c. Also F(s+C)−F(s)≤C F'(s). Therefore drift d_F(n,s)=E[F(S')−F(s)|state] satisfies
 d_F(n,s)≤C F'(s)+F'(s)h(s)|j_+−j_−|−c j 
 ≤ e_R(s)−c j,
where e_R(s)→0, uniformly n, since F'hε=O(s^{q−1+a−b})=O(s^{1−a−b})→0. This is the key bias-versus-variance comparison: the first-order corrective drift disappears, while the symmetric estimator jumps give a definite loss of concave potential per success.

Globally there is a finite K_R such that
 E[(F(S')−F(s))²|n,s] ≤ K_R(1+n^q).                           (1)
On large s, each success increment magnitude ≤K_R s^{q−1+a}=K_R s^{1−a}, by h=o(s); failure increment uniformly bounded. Thus conditional square ≤K_R(1+j s^q). For s≤max(n,1), j s^q≤max(n,1)^q. For s>max(n,1), j≤n/s and q<1 give j s^q≤n max(n,1)^{q−1}≤n^q. Bounded s gives bounded increments including at S=1. Since Eξ² finite, the same bound holds with another constant for each centered increment of F(S_t) and of V_t=N_t−kF(S_t) at any fixed k.

## 2. Global outward drift except a finite-size region
Set k=2/c. Choose R sufficiently large to have k C sup_{s≥1} F'(s)≤λ/8. For large s≥L (depending on R), k e_R(s)≤λ/4, so
 E[V'−V|n,s]=λ−j−k d_F(n,s)≥3λ/4+(kc−1)j≥3λ/4.
For 1≤s≤L, all success increments of F are bounded uniformly, j→0 uniformly in s as n→∞, and the failure increment ≤C sup F'. Consequently for n≥K sufficiently large,
 d_V(n,s)≥λ−k C sup F' −j(1+k M_L)≥λ/2.
Combining, d_V≥λ/2 whenever n≥K, independent of s; also d_V≥λ/2 whenever s≥L, independent of n. There is no assertion V is nonnegative: V≤N everywhere and is bounded below only when S is bounded. Escape proof uses the upper bound V≤N, not a positive Lyapunov function.

## 3. Uniform escape, including all finite initial states
Take initial n=m large and s bounded by L_0. Let τ be first t≥0 with N_t<K. Until τ, the drift of V is ≥λ/2. The stopped martingale
 M_t=V_{t∧τ}−V_0−Σ_{i<t∧τ}d_V(N_i,S_i)
has second moment ≤K' Σ_{i<t} E(1+N_i^q) ≤ K'' t(1+m+t)^q: use N_i≤m+Σ_{l≤i}ξ_l, concavity q<1 and mean λ. Constants independent of m,s (R fixed). At τ finite, V_τ≤N_τ<K. Uniformly for s≤L_0, V_0=m−kF(s)≥3m/4 for sufficiently large m. Therefore on τ finite the stopped M must fall below −m/2−λτ/2 (increase m so m/4≥K). By L² Doob maximal inequality at horizon ceil(m), probability this happens for τ≤m is O(m^{q−1}). For 2^j m<τ≤2^{j+1}m, denominator squared ≥const (2^j m)^2, numerator O((2^j m)^{q+1}), giving O((2^j m)^{q−1}). Summing geometric series (q<1) gives
 sup_{s≤L_0} P_{m,s}(τ<∞)≤K_{L_0} m^{q−1}→0.            (2)
In particular take m large and bounded S_0 to get a positive probability N always ≥K. More is true.

For arbitrary compact size bound B, from any state n+s≤B, N'≥ξ−1 and S'≤B+h(B)+C=:L_B, regardless of the slot outcome. Because arrivals unbounded and independent, choose one arrival event ξ∈[m,m'] with m sufficiently large and finite m' such that P>0 and conditional escape bound (2) applied with threshold K_B=max(K,ceil(B)+1) is <1/2 uniformly over all resulting N'≥m−1 (the same proof replaces K by K_B). This produces a uniform δ_B>0 chance never to return to n+s≤B after the very next step. It does not require every arrival value or all small states communicate. Strong Markov at consecutive visits gives P(number visits≥r) bounded by (1−δ_B)^{r−1} after the first visit (visits at distinct times). Thus every integer B compact is visited finitely many times a.s. Countable intersection yields N_t+S_t→∞ from every finite initial state, establishing the source’s instability definition.

## 4. Almost-sure linear growth and vanishing throughput
For the unstopped centered-increment martingales of V and F, conditional variance (1) implies E[M_{t+1}−M_t]^2≤K(1+t)^q for fixed initial N_0. Thus Σ (t+1)^−2 E(ΔM_t)^2<∞. The weighted martingale series converges a.s. and in L²; Kronecker’s lemma gives M_t/t→0. This applies separately to each martingale, and to J_t−j(N_t,S_t), whose increments are bounded. Since the joint process eventually stays outside the compact n<K,s<L and d_V≥λ/2 there, Cesàro sum gives liminf V_t/t≥λ/2. As V≤N, eventually N_t≥(λ/3)t.

For any fixed L_0, j(n,s)≤n(1−1/(2L_0))^{n−1} on s≤L_0. On n≥λ t/3 this probability is uniformly O(e^{−c_L t}) for large t. The conditional Borel–Cantelli first lemma implies almost surely only finitely many successes while S_t≤L_0, using eventually N_t≥λ t/3. To infer S_t→∞ rigorously: for any B≥1, choose L_0≥B with s−h(s)>B for all s>L_0, possible as s−h(s)→∞. After the last success at s≤L_0, no step can cross from s>B to s≤B, whether starting above L_0 or in (B,L_0]; all failures increase S by C and successes upward do likewise. If S_t≤B at that time, consecutive failures leave B in finitely many steps. Hence eventual S>B; intersect integer B.

Now d_F≤e_R(S_t)−c j for all sufficiently late times and e_R(S_t)→0. Martingale decomposition, F≥0 and M^F_t/t→0 imply
 0≤limsup (1/t)Σ_{i<t} j_i ≤ 0.
Indeed c Σ j ≤ F(S_0)−F(S_t)+M_t^F+Σ e_R(S_i)+finite initial random error. Thus actual J sample averages also tend to0. By the ordinary arrival SLLN, (N_t−N_0)/t=(Σ ξ−Σ J)/t→λ. This proves the stated full-law instability and zero throughput. If an invariant probability existed, integrate the almost-sure finite-start escape conclusion under it; for each B stationary mass of {N+S≤B} would be constant but converge to0 by bounded convergence, contradiction. This also shows lack of weak limit probability on the finite state space or on R².

## 5. Priority and interpretation
Direct primary arXiv and journal PDF both have exactly the A3 class and universal conjecture. Their fixed-step A1 stable theorem and prior ternary-feedback capacity result remain intact. The source allows h arbitrary real functions but our counterexample preserves integral estimator states. There is no reliance on an irrational orbit, λ=0, deterministic empty arrivals, or missing irreducibility hypotheses. Earlier Foss survey arXiv:0909.0462 §6 asks existence of a stabilizing binary feedback protocol, answered positively by the very FHT A1 result; no claim that all binary feedback fails. The new mechanism uses the condition a+b>1, not excluded by h ε²→∞ with a>2b. A necessary additional asymptotic balance for the proposed universal A3 assertion would at least have to exclude variance-dominated schedules of this kind; no sufficiency claim for the complementary regime.

Current direct internal GitHub search exact 1304.7626 on blakestone-x/math at head f1cafb08ec74bbee9a58a5b90e86deddba4a6c97 returned zero paths. Direct live World Research State library (13,749 works on 28 Dec 2026), search exact 1304.7626 and ALOHA both zero. Indexed searches exact title, source ID, author names + Conjecture 2, A3 stability, doubly randomized feedback, Diderot/WRS/Luminary sites returned source and no matching later resolution; registry completeness not asserted. Priority remains provisional; two independent internal mathematical/source audits passed. Classical conditional martingale variance, Foster theory contrasts and Doob are credited standard tools. No external peer review or external announcement.
