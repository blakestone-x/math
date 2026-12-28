# Full finite-mean random-outdegree DAG laws: Seneta–Heyde descendant scale and exact truncated-drift first-missing scale

Two independent internal mathematical audits passed; external review and historical priority remain provisional. This supersedes the normalization restriction of the earlier finite-LlogL companion, not a separate named source answer. It gives nondegenerate limits on survival even when the usual exponential branching martingale vanishes.

## Source and prior

Janson arXiv:2302.12467v2 https://arxiv.org/html/2302.12467v2, DOI10.1002/rsa.21195 fixed integer d≥2 single-root descendant law and gamma seed; Burghart arXiv:2606.30475v1 https://arxiv.org/html/2606.30475v1 fixed d first moments and earliest non-descendant threshold Theorem8; He WRS-P003463-v1 Dec4 2026 https://worldresearchstate.com/research/papers/WRS-P003463/v/1/ exact common-descendant distribution adjacent roots, fixed d; credit all. Our previous exact finite-d marked Cox candidate17941B and random-outdegree finite-LlogL26071B (independently audited) contain elementary exploration/coupling, now extending to all finite mean μ>1. For arbitrary branching process normalizing generating function, classical Seneta–Heyde norming is prior; no claim first branching-process theorem. Here we derive a convenient bounded martingale normalization directly and its transfer to a nonlinear DAG and the distinct smaller-scale missing-point law. Conventional searches random out-degree descendants, Seneta-Heyde random recursive directed DAG yield only unrelated or fixed-d results. Live WRS exact source prior He fixed d; random outdegree search12 unrelated; non-descendant search16 unrelated; Diderot330 descendant no match; Luminary complete titles index descendant no match. Janson and Burghart official publication lists only known fixed-d descendant works. Direct external specialty gate on this precise Seneta–Heyde transfer still provisional.

## 1. Statement (all finite mean supercritical)

Let D be any nonnegative integer-valued offspring law, μ=E D∈(1,∞), β=μ−1; no log moment or higher moment. At integer vertex j≥2 draw iid D_j~D; conditional on D_j choose D_j iid uniform targets from [j−1]. Roots have descendants along descending arrows (include vertex itself); root 1 has no outgoing edges. Fix finite r distinct deterministic labels m_{i,n}/n→a_i>0.

Let f be offspring pgf, q the usual GW extinction probability. Let F_t(z)=E z^{Z^1(t)}, where Z^1 is rate-1 exponential-lifetime continuous-time Markov branching starting from one particle. Fix any z0∈(q,1), and define z(t)∈(q,1) by F_t(z(t))=z0 (unique), u(t)=−log z(t), c(t)=1/u(t). Then u(t)↓0, c(t+s)/c(t)→exp(βs) for each fixed real s. Define b_n>0 by

  c(log(n/b_n)) = b_n,                                           (1)

using the unique solution b_n∈(0,n) for large n (continuously interpolate real b). This sequence diverges, b_n/n→0 and is regularly varying in n with index β/μ.

Define m(k)=E min(D,k), k≥2, and

  L(j)=exp(Σ_{k=2}^j m(k)/(k−1)), j≥1;  L(1)=1,

extend by piecewise log-linear interpolation on real j≥1. Then L is regularly varying with index μ. Define h_n≥1 by unique solution

  h_n L(h_n) = L(b_n).                                            (2)

It diverges, h_n/b_n→0, and h_n is regularly varying in n with index β/(μ+1). Both scales can have nontrivial slowly varying factors; formula (2) is the exact additional correction from truncated drift, important when E[D log(1+D)]=∞.

For Z(t) started with D_0~D independent initial particles, define

  W^* = lim_{t→∞} u(t) Z(t).

This limit exists a.s., is finite, nonzero exactly on nonextinction; P(W^*=0)=q. Let W_i^* iid copies, ξ_i=a_i^β W_i^*, ξ_A=Σ_{i∈A}ξ_i, H={i:ξ_i>0}.

Then (i) the finite vector of ALL nonempty union descendant measures

  b_n^{-1} Σ_{k∈∪_{i∈A}D_i} δ_{k/b_n} ⇒ [ξ_A/(ξ_A+t^μ)]dt

jointly in weak finite-measure topology, also with early seeds and survival indicators; zero density for ξ_A=0. Total mass limit κ_μ ξ_A^{1/μ}, κ_μ=π/[μ sin(π/μ)]. All exact nonempty Venn counts/measures follow by finite inclusion-exclusion. No mean/UI claim at this new scale under infinite log moment.

(ii) Let H_n be early-positive-frontier roots defined in §3. For labels k≥1 below every root count missing marks only among H_n. At scale h_n, the marked nonempty missing point measures converge jointly with H_n⇒H and ξ to, conditional on H,ξ, independent Cox processes of each nonempty mark S⊂H with intensity

  Λ_S(ξ,H) x^μ dx,  Λ_S=Σ_{B⊃S, B⊂H} (−1)^{|B|−|S|}/ξ_B
                             =∫_0^∞ e^{−ξ_S v}∏_{i∈H not in S}(1−e^{−ξ_i v})dv.
                                                                    (3)

In particular first non-descendant of a single root n divided by h_n has limit [(μ+1)W^* E]^{1/(μ+1)}, E Exp(1) independent, including atom0 on extinction. For union A replace W^* by ξ_A. On all relevant roots extinct, smallest missing is exactly1 with probability tending to one on that conditional branch, and finite descendant counts there converge to finite GW progenies. No first-non-descendant moment convergence claimed. If H empty the nonempty marked process is empty.

In the LlogL finite regime prior companion gives usual power scale and first-moment convergence. This new formulation is equivalent up to deterministic constants there: c(t)∼C e^{βt}, b_n∼C^{1/μ} n^{β/μ}, L(j)∼C'j^μ and h_n∼b_n^{μ/(μ+1)}. The seed W^* differs by reciprocal C from the standard W (since u~C^{-1}e^{-βt}); probabilities therefore invariant. In the infinite-log case c(t)/e^{βt}→0: since standard W=0 on survival but u(t)Z(t)→positive on survival, the deterministic ratio Z e^{-βt}/(uZ)=c(t)e^{-βt}→0. Thus b_n=o(n^{β/μ}) and the original unnormalized-power law indeed collapses. Now h_n includes explicit extra L ratio, not asserted simply b_n^{μ/(μ+1)}.

## 2. Convenient classical Seneta–Heyde seed

Finite mean and nonexplosion: expected number of generation j births before time T is μ^j P(Gamma(j,1)≤T)≤(μT)^j/j!, summable. First-split decomposition gives ∂_t F_t(z)=f(F_t(z))−F_t(z), continuous Lipschitz vector field on [0,1] (f'≤μ), F_0=z. On (q,1), f(z)<z by convexity and μ>1; F_t strictly increasing in z and flows decreasing toward q, so invert at z0. More precisely z(t) solves z'=z−f(z)>0, z(0)=z0; tends 1 as t→∞. u'=(f(z)−z)/z, u'/u→−β since f'(1)=μ, u∼1−z. Therefore c'/c→β, c(t)→∞. This proves ratio limit, uniformly for bounded s, and for any η∈(0,β) exponential ratio bounds e^{(β−η)s}≤c(t+s)/c(t)≤e^{(β+η)s} for s≥0 and t large.

The bounded process ℳ_t=z(t)^{Z^1(t)} is a martingale: conditional at time t, E[z(t+s)^{Z^1(t+s)}|F_t^branch]=F_s(z(t+s))^{Z^1(t)}=z(t)^{Z^1(t)} by the flow identity. Hence U∞∈[0,1] exists a.s. and E U∞=z0. Define W^*_1=−log U∞ in [0,∞]. First split decomposition gives

  W^*_1=e^{-β T} Σ_{j=1}^{D} W^*_{1,j},

with independent Exp(1) T and iid subtree limits, using u(t)/u(t−T)→e^{-βT}, and finite D per split. The zero probability solves r=f(r) and is <1 since E U∞=z0<1; hence r=q, exactly extinction (extinction always implies zero). The infinity probability p satisfies 1−p=f(1−p), so p=0 or p=1−q. The latter would force W^* only 0 (prob q) or ∞ (1−q), contradict E e^{-W^*}=z0>q. Thus p=0, positive finite on survival. For D_0 particles the limit is sum of that many i.i.d. copies, finite and positive iff survival; P(W^*=0)=E q^D=q. This proves the needed Seneta–Heyde branch normalization directly without extra integrability; classical method acknowledged.

For (1), b↦c(log(n/b)) is strictly decreasing on (0,n], from ∞ to c(0); equality with b unique for n>c(0). If b bounded on subsequence then log(n/b)→∞ contradiction, and if n/b bounded then c bounded contradiction. To show regular variation use b_{lambda n}/b_n; for any fixed multiple r>0,

  c(log(lambda n/(r b_n)))/(r b_n) → (lambda/r)^β/r.

The ratio in b is decreasing; choose r just below and above λ^{β/(β+1)}, sandwich. This proves index β/μ and in particular b_n=n^{β/μ+o(1)} (also follows from log c(t)/t→β). For L, m(k)↑μ and for fixed λ>0 sums over (j,λj] tend μlog λ by uniform convergence and harmonic approximation. Thus L RV index μ. Log-linear interpolation preserves ratios and continuous nondecreasing. Equation (2) unique as h L(h) strictly increasing, tends∞; h→∞ and h/b→0, and ratio proof by testing fixed factors gives h as RV in b index μ/(μ+1) (or inverse RV). In particular h=n^{β/(μ+1)+o(1)}, sufficient log n/h→0. Also L(k)/k^μ→finite positive iff ∑(μ−m(k))/k<∞ equivalently E D log(1+D)<∞ by Fubini/harmonic estimates (finite small terms). For finite log, prior standard branching mart W positive on survival and mean finite; comparing both limits on that event shows c(t)e^{-βt}→C>0. The stated equivalence of scales follows. For infinite log, prior classical KS zero standard W yields ratio0 as discussed; no guessed slowly varying expression.

## 3. Exact early coupling and seeds

Retain prior companion §3 finite-mean CT early coupling, for completeness details. Downward exploration leaves endpoints of each distinct pending edge independent uniform on [k] given full multicolor history F_k. Vertex array D_k and targets introduced only when first hit, inherited colors all roots reaching that vertex; forced terminal roots introduced at their own labels. Below all roots, for each finite union A,

  Z_{A,k}|F_k~Bin(Y_{A,k},1/k), J=1{Z>0},
  Y_{A,k−1}=Y_{A,k}−Z_{A,k}+D_k J_{A,k},                           (4)

D_k independent of F_k and current hit vector, shared across hit unions. No independence across A.

Choose k0=floor(min_i m_i/log n), Θ(n/log n)≫b_n. For each root start independent CT branching at time0 with D_{m_i} particles. At label k<m_i use time log((m_i−1)/k); a cell k→k−1 has length log(k/(k−1)), primary split probability exactly1/k. Couple primary events to known pending-edge hits and offspring to fresh D_k when one hit. Failure if ≥2 primary events in same cell (across all roots), any child splits again in cell, or a designated root is hit by another earlier exploration. Stop if any CT population exceeds L e^{βt}. The ordinary nonnegative mart e^{-βt}Z(t) (mean μ at finite times, no LlogL needed) gives stop probability≤rμ/L. On stopped range at cell start active total ≤CL(n/k)^β. Conditional failure from ≥2 primary splits ≤active²/(2k²); extra child split≤active·(1/k)μ log(k/(k−1))≤C active/k² by offspring first moment. A root label forced start hit has probability≤C_L/n (all root labels Θ(n)). Accumulated errors from k≥k0 bounded by C_L[n^{-1}+n^{2β}Σ k^{-2β−2}+n^βΣ k^{-β−2}]→0. Then L→∞. Thus exact CT forests and graph agree at all reached labels above k0 with probability→1; root pending counts add for all union A.

For k≤k0 write t_k=log(n/k) (positive). Put C_{A,n}=u(t_{k0})Y_{A,k0}; early coupling gives additivity C_{A,n}=Σ_{i∈A}C_{i,n} whp, and (C_i)⇒(a_i^β W_i^*) by CT limit and u(t_ref)/u(t_i)→a_i^β. Define H_n={i:Y_{i,k0}>0}. On success this equals positivity of CT branches at t_i(k0)→∞, so jointly (C_i,H_n)⇒(ξ_i,H). Extinction branch completes finite whole progeny before k0 whp, since finite number of finite lifetimes on extinction; then DAG agrees and has no low labels≤k0. This establishes all extinction assertions. Same argument valid if a_i equal or distinct; no independent branching assumption after early coupling.

## 4. Bounded pgf process: macroscopic transfer beyond LlogL

This is the key new argument. For each union below k0, define V_k=exp(−u(t_k)Y_k)=z(t_k)^{Y_k}. Let p=z(t_{k−1}) (near 1, >q); Δ=log(k/(k−1)). Independent splitting of each pending edge would give one-cell pgf g=(1−1/k)p+(1/k)f(p). The exact CT pgf of one particle over cell is F_Δ(p)=z(t_k) by inverse-flow identity. Uniformly near p=1,

  |g−F_Δ(p)|≤C(1−p)/k².

Indeed CT ODE vector field f(x)−x Lipschitz with constant μ+1, |f(p)−p|≤C(1−p), and Gronwall over Δ=O(1/k) yields Taylor-integral error O((1−p)Δ²); Δ−1/k=O(1/k²). Both g and F_Δ(p)≤p since f(p)<p. Therefore for integer Y≥0,

  |g^Y−z(t_k)^Y| ≤ C k^{-2}

using Y(1−p)p^{Y−1} bounded (Y=0 gives zero).

The actual shared-vertex update (4) has conditional pgf E[p^{Y−Z}f(p)^J|F_k], while free splitting gives E[p^{Y−Z}f(p)^Z]=g^Y. Their difference is nonnegative; since f(p)≤1, 1−f(p)≤μ(1−p),

  0≤actual−free ≤ μ(1−p) E[p^{Y−Z}(Z−1)_+|F_k]
                ≤ C(1−p) E[p^{Y−Z} Z(Z−1)|F_k]
                = C(1−p)Y(Y−1) k^{-2}
                         [p(1−1/k)+1/k]^{Y−2}
                ≤ C/[k²(1−p)].

The last follows for Y≥2 from exponential suppression (base≤exp[−(1−p)/2]) and sup x² exp(−x/2)<∞; Y≤1 zero. This uniform-in-Y bound avoids requiring a second moment. Consequently, on the reverse filtration,

  −C/k² ≤ E(V_{k−1}−V_k|F_k) ≤ C[1+c(t_{k−1})]/k²            (5)

for all k≤k0 (t large), since (1−p)∼u(t_{k−1}). The same holds with any fixed shifted trajectory u(t+s) for t+s≥0 and large t; c(t+s) comparable c(t). Also for positive shift s large enough to ensure p≥z0 throughout t≥0, the lower bound −C/k² holds for all levels and constants can be uniformly bounded (ODE Lipschitz).

Let j=⌊R b_n⌋, R≥1 fixed. Since c(t_{k−1})≤c(t_j) for k>j (monotone), sum conditional absolute drift bounds from k0 through j gives at most C(1+c(t_j))/j. By definition (1) and ratio c(t_j)/b_n→R^{-β}, this is O(R^{-μ}) in limsup n, for each R. Now we show V_j−V_{k0} small in L² in iterated n→∞ then R↑∞. Set s=−log2/β, V'_k=e^{−u(t_k+s)Y_k}; t_k+s≥0 eventually. Since u(t+s)/u(t)→2, uniformly over t≥t_{k0} the difference sup_Y|e^{−u(t+s)Y}−e^{−2u(t)Y}|→0 (use sup x e^{-cx} finite). Thus V'_k−V_k²→0 uniformly deterministically on all Y,k∈[j,k0]. Applying (5) to both shifted and original processes gives

  |E V_j²−E V_{k0}²|≤C R^{-μ}+o(1),
  |E[V_{k0}(V_j−V_{k0})]|≤C R^{-μ}+o(1).

Second bound by summing conditional drifts against F_{k0}-measurable 0≤V_{k0}≤1, using reverse-filtration inclusion. Since E(V_j−V_{k0})²=E V_j²−E V_{k0}²−2E[V_{k0}(V_j−V_{k0})], we obtain limsup_n E difference²≤C R^{-μ}. This is exact bounded-martingale L² control, no unbounded branching moments.

Now V_{k0}=exp(−C_n), and C_n tight by (5 of §3). On C_n≤L the inverse log is Lipschitz whenever |V_j−V_k0|≤e^{-L}/2, so the preceding L² yields

  lim_{R↑∞} limsup_n P(|u(t_j)Y_j−C_n|>δ)=0.

Since Q_j=Y_j/j=(c(t_j)/j) u(t_j)Y_j and c(t_j)/j→R^{-μ}, it follows in the same iterated sense that K_{n,R}:=R^μ(exp(Q_j)−1)−C_n→0 in probability: for fixed compact C and small error, Q_j≈R^{-μ}C, Taylor yields O_L(R^{-μ}) remainder. This transfers early Seneta–Heyde seed to the fluid window without any log moment.

## 5. Fluid profile and finite-measure tail tightness

Below roots the exact Q=Y/k equation is

  Q_{k−1}−Q_k = (Q_k−Z_k+D_k J_k)/(k−1).                         (6)

For k≥l→∞, replace D_k by D_k^c=min(D_k,k). This can be done in the graph after the chosen starting level, keeping current pending state. Probability any differing D_k among k≥l is ≤Σ_{k≥l}P(D>k)→0 from finite mean. Thus estimates for clipped process transfer to original in probability. Conditional mean of clipped (6) is m(k)(1−p_k)/(k−1) where p_k=(1−1/k)^{Y_k}; conditional variance ≤C[Q_k+E min(D,k)^2]/(k−1)^2. This uses Var binomial≤Q, independent D, Var(D^c J)≤E (D^c)^2·p_hit, and sum variance bound.

For fixed positive band [εb_n,Rb_n], Q_j is tight by §4, drift nonnegative and bounded by μ/(k−1). Stop if Q exceeds a deterministic L larger than starting compact bound+μ log(R/ε)+1. The stopped centered cumulative martingale has L² maximal variance bound

  C L/(εb_n) + C Σ_{k≥εb_n} E min(D,k)^2/k² →0.

Last tail finite with E D<∞: summation for fixed D splits k≤D contribution ≤D, k>D ≤C D via ∑ k^{-2}, dominated convergence. Therefore on bounded-start event stopping probability tends zero, since deterministic cumulative drift≤μlog(R/ε)+o(1) and centered max→0 including the crossing jump (variance bound at pre-step). Let start compact bound ↑∞. Thus Q tight, cumulative noise o_P(1), clip irrelevant whp, m(k)→μ uniformly band, binomial p→exp(−Q) on bounded Q, Euler/Gronwall gives uniform log(1+K_{n,R}/t^μ) as in prior proof. Together with iterated R result §4 this yields

  max_{εb_n≤k≤Tb_n}|Q_{A,k}−log(1+C_{A,n}/(k/b_n)^μ)|→0     (7)

in probability for each fixed ε,T, all finitely many A.

Predictable descendant-count sums on compact positive band converge by (7) and bounded-J conditional mart variance O(1/b_n) after normalization to corresponding density integrals. Small labels k≤εb_n contribute at most ε+1/b_n deterministically. Large-tail normalization needs a new tightness argument because simple first moment at scale n^{β/μ} is insufficient. We prove:

For one root m_i, use t_i(k)=log((m_i−1)/k), k from m_i−1 down to j=⌊Tb_n⌋. Define shifted test V^s_k=exp(−u(t_i(k)+s)Y_k), s>0 fixed large. The lower bound in (5) holds throughout (take p≥z0). Then 1−V^s_k plus the remaining error budget CΣ_{l=j+1}^k l^{-2} is a nonnegative supermartingale downwards: its expected increment ≤C/k²−C/k²=0. At start, E[1−exp(−u(s)D)]+O(1/j) tends to zero as s→∞ after n→∞. Therefore probability max_{k≥j}(1−V^s_k)>1/2 can be made arbitrarily small by s large, uniformly large n and T≥1. For each fixed such s, inf_{t≥0} u(t+s)/u(t)>0 by continuity, positivity and positive asymptotic ratio. Choose L so u(t_i(k))Y_k>L implies 1−V^s_k>1/2. Hence for every δ>0, some L such that uniformly in fixed T≥1,

  limsup_n P(sup_{k≥Tb_n}^{m_i−1} u(t_i(k))Y_k > L)<δ.        (8)

This is the needed probabilistic domination, not a moment bound.

Stop before first violation in (8). Conditional hit chance while active ≤L c(t_i(k))/k. Thus expected number of hits before stop above Tb_n ≤L Σ_{k≥Tb_n}^{m_i−1} c(t_i(k))/k. This sum ≤C L(1+c(t_i(⌊Tb_n⌋))) by comparison to ∫_0^{t_i(j)} c(t)dt: harmonic steps Δt≍1/k and monotonicity c, using right endpoints or a bounded endpoint ratio, and for t large c'/c≥β/2 so integral≤constant c(end), initial bounded. Dividing by b_n and using c(log((m_i−1)/(Tb_n)))/b_n→a_i^β T^{-β}, expected stopped rescaled tail ≤C_L T^{-β}+o(1). Markov plus stop-failure δ, then T↑∞ and δ↓0, gives tight large tail in probability. Union tails ≤sum over roots. Limiting measure h_C integral finite and tails vanish in probability since C finite a.s. Thus compact tests plus tight tails prove weak finite-measure joint convergence with seeds and H_n as stated. No exchange of unbounded moments used. Integral h_C and Venn identity as before.

## 6. Full finite-mean smallest-label drift (second new idea)

We now work on surviving early H_n, localizing all its individual C_i∈[a,A_0] with 0<a<A_0<∞; omitted probability arbitrarily small by joint seed-indicator convergence. Fix any nonempty A⊂H_n, omit subscript; union seed positive and compactly bounded. For 0<η<M fixed let l=floor(η h_n), k_*=floor(ε b_n), ε small fixed. Then Mh_n≪k_*. From (7),

  Q_{k_*}=log(1+C_n/ε^μ)+o_P(1).                               (9)

Replace D by min(D,k) for k∈[l,k_*], same starting Q; failure probability ≤Σ_{k≥l}P(D>k)→0. This is vital: replacing the mean by μ across the whole growing band would not be valid for infinite log moment. In clipped process let centered increments in (6) be ΔM_k. Conditional variance as in §5. Stop before Q exceeds B log n for B>μ+2, with initial Q tight (9). Before stop the cumulative centered max squared expectation ≤C B log n/l + CΣ_{k≥l} E min(D,k)^2/k²→0, because l polynomial in n. Drift cumulative ≤μlog(k_*/l)+o(1)≤μlog n+O(1), so stop probability→0 by the same crossing-jump argument. Thus R_n=max_{l≤k≤k_*}|Σ_{j=k+1}^{k_*}ΔM_j|=o_P(1) and Q=O_P(log n) on whole band.

Exact clipped telescoping:

  Q_k = Q_{k_*}+Σ_{j=k+1}^{k_*} m(j)/(j−1)
                   −Σ_{j=k+1}^{k_*} m(j)p_j/(j−1) + O(R_n).   (10)

Choose ε so log(1+a/ε^μ)>log2+3. Nonnegative drift implies Q_k≥Q_{k_*}−R_n, so p_k≤exp(−Q_k)≤1/2 w.h.p. Also m(j)≥μ/2 for j≥l large. Hence drift≥μ/[4(j−1)], giving Q_k≥Q_{k_*}+(μ/4)log(k_*/k)−o_P(1) uniformly. Thus p_k≤O(1)e^{-Q_{k_*}}(k/k_*)^{μ/4}. Summing weighted p in (10) ≤μ C_μ ε^μ/a with constant depending on μ (positive exponent implies power-sum finite). This again uses no expectation of reciprocal seed. Equation (9) and (10), plus deterministic finite-ratio identity

  log L(⌊b_n⌋)−log L(k_*) = μ log(1/ε)+o(1),

from m(j)→μ, show uniformly l≤k≤k_*,

  Q_k = log C_n + log L(b_n)−log L(k) + error,
  sup |error| ≤ C_μ ε^μ/a + o_P(1).                            (11)

Here interpolation rounding at b_n is o(1), and log(1+C_n/ε^μ)−log(C_n/ε^μ)≤ε^μ/a. Choose ε arbitrarily small after localized seed bounds; n→∞. Then on η h_n≤k≤M h_n, the error is o_P(1) localized. Transfer from clipped process by rare modification probability. Since log p_k=−Q_k+O(Q_k/k), Q_k=O_P(log n), and k≥ηh_n, the binomial log error vanishes. Hence

  p_{A,k}=(1+o_P(1)) L(k)/(C_{A,n} L(b_n))

uniformly on band. Using h_n L(h_n)=L(b_n) and regular variation uniform on compact positive ratios (direct harmonic sums), obtain

  max_{ηh_n≤k≤Mh_n}|h_n p_{A,k}−(k/h_n)^μ/C_{A,n}|→0          (12)

in localized probability. This exact hazard gives the new h. Dropping truncation and replacing m(j) with μ in (10) could introduce divergent log drift for infinite LlogL; (2) is therefore retained, not simplified.

## 7. Marked Poisson coupling and removal of cutoff

Same elementary marked categorical mechanism as previous fixed-d proof, repeated to make standalone. On H_n=B nonempty, event A⊂missing mark means Z_{A,k}=0, predictable p_{A,k}. Thus exact mark law q_{S,k}=Σ_{A⊃S}(-1)^{|A|−|S|}p_{A,k} for nonempty S⊂B. Replace C_A by additive individual seed sums whp (early coupling). By (12), uniform h_n q_{S,k}≈(k/h_n)^μ Λ_S(C,B) on compact positive band. Reference conditional independent categorical marks with probabilities (k/h_n)^μ Λ_S(C,B)/h_n, empty residual; normalize if sum exceeds1 (never on compact seed events for large n). Generate actual marks with fresh independent U_k uniforms via inverse CDF in fixed finite ordering, then remaining graph variables from exact conditional law given mark. Reference use same uniforms. Conditional mismatch bound ≤constant finite-r sum probability differences. Total predictable mismatch bound over [ηh_n,Mh_n]→0 in probability on seed event. Stop before it first exceeds δ (including that index); expected mismatches before stop≤δ, probability stop→0, δ↓0. This yields equality with high probability, not relying on L¹ of unbounded reciprocal seed. Localization arbitrary small omitted mass.

Reference product conditional Laplace functional for nonnegative continuous f_S on band is

  ∏_k [1−Σ_S p^*_{S,k}(1−e^{-f_S(k/h_n)})],

log tends uniformly on compact positive seed sets to −Σ_S Λ_S(C,B)∫_η^M x^μ(1−e^{-f_S(x)})dx by Riemann sums and O(h_n^{-1}) squared-probability sum. Joint with H_n and ξ via bounded test multiplication and localization. Tight compact counts from conditional bounded mean and same coupling. This identifies independent conditional PPP with intensities (3), empty H process empty.

For lower cutoff l=floor(ηh_n), every pending edge of any active root i has uniform destination [l] given F_l, so any label≤l with an existing hit necessarily descendant. Conditional probability any surviving root misses some label≤l is ≤min(1,Σ_{i∈B} l p_{i,l}). Use (12) at l with harmless rounded η and compact seeds≤C_r η^{μ+1}/a+o_P(1), then expectation by boundedness, η↓0 and loosen seed localization. This proves no mass at0 and full vague limit on [0,∞). Conditional rate for simultaneous missing in all of a set A⊂B is Σ_{S⊃A}Λ_S=1/ξ_A; first such label has survival exp(−x^{μ+1}/((μ+1)ξ_A)) by void law, tight finite first point. Inactive roots have no low-label descendants, so for any union A of original roots, active subset A∩B determines the limit, and when empty the earliest unscaled is1 w.h.p. (given early extinction). First moment of first missing not asserted.

## 8. Scope and verification priorities

This is all iid finite mean supercritical random-outdegree, not infinite mean, not non-iid environment or preferential targets. All normalizing constants fixed by the explicit choice z0 and exact inversion (1)–(2). Different arbitrary z0 choices rescale seed and b,h consistently; no hidden universal multiplicative constant. Existing fixed d source means and He adjacent law are prior; classical Seneta–Heyde and KS growth are prior. The genuinely new mechanism is bounded PGF approximation (5) for merging DAG and the exact additional truncated-drift scale (2) for offspring log-moment failure. Require cold scrutiny of the uniform drift sign, shifted-square L² control, truncated graph coupling, large-tail stopping and all normalization ratios. No mean/UI at new b when infinite log; previous proof only collapse at old scale in mean, and finite log first moments at usual power.


Explicit classical continuous-time branching normalization prior: Thomas G. Kurtz, [*Genealogical constructions and asymptotics for continuous-time Markov and continuous-state branching processes*](https://doi.org/10.1017/apr.2018.80), Adv. Appl. Probab. 50(A) (2018) 197–209, Theorem 2.1 ODE norming and Theorem 3.1 LlogL. The 1−z norming there is asymptotically equivalent to −log z here; Lyons–Peres, *Probability on Trees and Networks*, p.155, earlier bounded generating-function martingale proof. New scope is DAG transfer, nonlinear descendant profile and truncated-drift first-missing scale, not classical branching norming itself. [Audit 1](Audit-Seneta-Heyde-Prior.md) · [Audit 2](Audit-Seneta-Heyde-Hypercube.md).