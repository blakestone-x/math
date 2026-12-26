# The critical neutral-delay boundary: fixed-sign exponential stability and arbitrary-sign failure for every positive delay bound

Candidate companion, 26 December 2026, to Berezansky–Braverman–Gopalsamy main exact13246B SHA76c6bbb7d45d9aa680a08a5c604133013f14e4ae7ae017520cb7a6178a89b528 (independently audited). Same source Berezansky–Braverman, *On stability of linear neutral differential equations with variable delays*, Czechoslovak Math J 69 (2019) 863–891, DOI10.21136/CMJ.2019.0534-17, arXiv1904.12888. Their Eq(1.2), §3(a3) and critical half cutoff question §6(1) are the established source context. Main candidate establishes strict robust threshold B/A+2C<1 over arbitrary delays and has constant positive b,c critical failure using unbounded delays. This companion treats **bounded delays at equality**, distinguishing a fixed-sign neutral coefficient from arbitrary measurable signs. We prove uniform exponential stability in the former class if C>0, and explicit bounded nondecaying solutions in the latter for every positive prescribed delay bound, even at B=0 with the source's undelayed damping term. This does not contradict strict supercritical constructions or unbounded-delay critical failure of the main theorem. No priority, accepted erratum, or practical device claim.

## 1. Model and statements

Fix A>0, B≥0, 0≤C<1 and B/A+2C=1, so C≤1/2. Consider
 x'(t)=−A x(t)+b(t)x(h(t))+c(t)x'(g(t)),                       (1)
with measurable |b|≤B, |c|≤C, 0≤t−h(t),t−g(t)≤D for all relevant times (a.e. suffices), g satisfying null-preimage property: g^{-1}(E) null whenever E null. Solutions are locally Lipschitz, satisfying equation a.e., with bounded state and essentially bounded derivative histories as in the main proof; state and derivative history need only agree as prescribed by source convention, and our witness uses consistent actual Lipschitz histories. The estimates below hold for every such solution. Assume C>0 unless specified.

(A) For every finite D, if c(t)≥0 a.e. or c(t)≤0 a.e. (one fixed sign throughout the time interval under consideration), every solution satisfies uniform exponential bounds for x and x', with constants depending only on A,B,C,D and starting history norm, not the detailed coefficients or delay maps. The sign of b may be arbitrary. In particular constant b,c at critical equality with bounded independent delays always give exponential stability, even though constant positive b,c with unbounded delays can fail by main theorem.

(B) For every D>0 arbitrary measurable coefficient signs permit a counterexample at equality, with |b|=B, |c|=C, bounded causal measurable lag maps satisfying g nonsingularity, and an actual bounded locally Lipschitz solution x bounded strictly away from zero for all t≥0. At B=0,C=1/2 this sharpens the source §6(1) result to the critical bounded-delay equality with arbitrary sign possible. If both delays are identically zero and C>0, all signs give uniform exponential stability by a scalar ODE. If C=0, B=A, constant b=A and h=t gives nonzero constants regardless of the class, so exception necessary.

By scaling u=At, normalize A=1 and replace B by B/A and D by AD. Indeed writing z(u)=x(u/A), (1) becomes z'(u)=−z(u)+(b(u/A)/A)z(Ah(u/A))+c(u/A)z'(Ag(u/A)). Null-preimage and bounded delay survive. We prove normalized case B+2C=1.

## 2. Invariant rectangular history bound at equality, all signs

Let H≥0 bound the needed recent history |x(s)|≤H, |x'(s)|≤2H for s∈[−D,0] (derivative a.e.), and |x(0)|≤H. If H=0, the estimates below give zero solution. Define f(t)=b(t)x(h(t))+c(t)x'(g(t)), F_T=ess sup_{0≤t≤T}|f(t)| for finite T. Local solution class and nonsingularity guarantee finiteness. If F_T>H, variation of constants on the current interval yields
 X_T := sup_{0≤t≤T}|x(t)| ≤ H+(1−e^{−T})(F_T−H),
 Y_T := ess sup_{0≤t≤T}|x'(t)| ≤ 2H+(2−e^{−T})(F_T−H).
Indeed |x(t)|≤e^{-t}H+(1−e^{-t})F_T and |x'|≤|x|+F_T. These displayed upper bounds also cover history norms H and 2H. Thus
 F_T ≤ B[H+(1−e^{-T})(F_T−H)]
       +C[2H+(2−e^{-T})(F_T−H)]
     = H+[1−(B+C)e^{-T}](F_T−H),
using B+2C=1. Since B+C=1−C>0, this contradicts F_T>H. Consequently F_T≤H, and ODE bounds give X_T≤H,Y_T≤2H. Since T arbitrary,
 |f(t)|≤H a.e., |x(t)|≤H, |x'(t)|≤2H a.e.                  (2)
for every t≥0. This argument does not assume coefficient sign. It also proves the corresponding statement with unlimited bounded histories and unbounded past lag if history bounds given globally.

## 3. Uniform contraction under fixed sign of c

Set L=D+1 and choose
 δ=min{e^{−L}/4, C(1−e^{−1})/4, C/[4(1+C e^L)]}>0.
We show for a.e. t≥L, |x'(t)|≤2(1−δ)H. Assume H>0 and suppose at a time t where all differential and feedback identities hold that x'(t)≥2(1−δ)H. From f(t)≤H and x'=−x+f, we obtain x(t)+H≤2δH. For each s∈[t−L,t], variation of constants for x+H with forcing f+H≥0 gives
 x(t)+H ≥ e^{−(t−s)}[x(s)+H],
hence
 0≤x(s)+H≤2δ e^L H.
By (2) and differential equation, therefore
 x'(s)=−x(s)+f(s)≥−2δ e^L H   for a.e. s∈[t−L,t].           (3)
All differential lower bounds here follow outside the fixed universal null set where (2) or ODE fail. The additional restriction to an interval depending on t does not create a new exceptional set for composition: g nonsingularity takes the preimage of that universal null set to null. Thus the following calculations at a.e. t, and a.e. times s in preceding intervals, are legitimate even for singular-looking measurable delays.

If c≥0, then for s∈[t−L+D,t], the bounded lag puts g(s)∈[t−L,t], so (3) implies
 f(s) ≥ −B H−2Cδ e^L H = −H+2C(1−δ e^L)H     a.e.
Integrate the equation for x+H over this interval of length L−D=1, with nonnegative initial x+H, yielding
 x(t)+H ≥ 2C(1−δ e^L)(1−e^{-1})H.
This exceeds 2δ H by chosen δ (δe^L≤1/4 and 2δ≤C(1−e^{-1})/2), contradiction.

If c≤0, at time t itself g(t)∈[t−L,t], so from (3) and b(t)x(h)≤BH,
 f(t)≤BH+2Cδ e^L H=(1−2C+2Cδ e^L)H.
On the other hand f(t)=x'(t)+x(t)≥(1−2δ)H by x(t)≥−H. Chosen δ satisfies δ(1+C e^L)≤C/4<C, contradiction. This excludes large positive derivative in both cases. Apply exactly the same argument to solution −x with unchanged coefficients and history bound to exclude large negative derivative, proving
 |x'(t)|≤2(1−δ)H  a.e. t≥L.                                 (4)

For t≥L+D use (4) at g(t), and state bound H throughout, to obtain
 |f(t)|≤BH+2C(1−δ)H=(1−2Cδ)H.
Variation of constants then shows for all t≥L+D+log2,
 |x(t)|≤[1−2Cδ+2Cδ exp(−(t−L−D))]H≤(1−Cδ)H.              (5)
Meanwhile (4) bounds derivative by 2(1−δ)H≤2(1−Cδ)H, as C≤1/2. Choose block length T_*=L+2D+log2. The full recent history interval [T_*−D,T_*] meets (5),(4); restart the entire argument at T_* with H'=(1−Cδ)H. Coefficients and lag maps translated to new origin retain all hypotheses with same sign and lag bound, as do subsequent restarts. Thus iterating (2)–(5),
 |x(t)|≤H(1−Cδ)^{floor(t/T_*)},
 |x'(t)|≤2H(1−Cδ)^{floor(t/T_*)} a.e.
Both are bounded by fixed constant times e^{-γt}H where γ=−log(1−Cδ)/T_*>0. Time-scaling restores original A. If c sign becomes fixed only after some finite time, same reasoning from that time gives subsequent exponential decay (not uniform prior transient independent of switch time). For D=0 the same proof works for fixed sign; arbitrary signs at D0 addressed below.

## 4. Bounded-delay critical failure for arbitrary signs, every positive D

Assume D>0, choose fixed phase length L_0=min{1,D/3}>0 and times t_n=nL_0, n≥0. Choose a positive summable pulse-length sequence d_n<L_0/4 with Σ_{n≥0}2d_n≤1/4, for example d_n=(L_0/16)2^{-n}. Put m_{−1}=1 and m_n=m_{n−1}−2d_n≥3/4.

Construct a bounded compatible history on t≤0 as follows. Let x(t)=−1 outside [−L_0,−L_0/2]; on [−L_0,−3L_0/4] give it slope +2, and on [−3L_0/4,−L_0/2] give it slope −2, continuously returning to −1. Because L_0≤1, |x|≤1, |x'|≤2 a.e., x(0)=−1. On initial spike I_{−1}=(−L_0,−3L_0/4), x'=2=2m_{−1} a.e.

Inductively on phase n, define h(t)=t_n and let g(t) be the increasing affine bijection from the open current phase (t_n,t_{n+1}) onto the earlier open spike interval I_{n−1}, where I_n=(t_n,t_n+d_n) for n≥0. Set endpoints g(t_n) consistently to one earlier endpoint, arbitrary isolated values. On I_n use b(t)=−B, c(t)=+C; on rest of phase use b(t)=+B, c(t)=−C. These maps have lag≤2L_0≤D, including initial g mapping into [−L_0,0], and arguments→∞ as phase index grows. g is nonsingular because it is piecewise increasing affine on countably many disjoint phases, with exceptional endpoints countable. State lag needs no equivalent nonsingularity.

Suppose |x(t_n)|≤1 with x(t_n)≤−m_{n−1} and previous spike has x'(s)≥2m_{n−1} a.e., |x'|≤2 there. This holds initially by history. The forcing
 f(t)=b(t)x(t_n)+c(t)x'(g(t))
is fully defined from past plus fixed starting state, so extend solution on current phase by standard variation of constants for x'=-x+f. Since B+2C=1, on pulse I_n we have m_{n−1}≤f(t)≤1 a.e. and on rest −1≤f(t)≤−m_{n−1} a.e. (nonsingular affine g preserves the previous almost-everywhere bounds). Hence |x|≤1 and |x'|≤2 over phase. During pulse, x(t)≤x(t_n)+2(t−t_n)≤−m_{n−1}+2d_n=−m_n. Also
 x'(t)=−x(t)+f(t)≥m_n+m_{n−1}≥2m_n
a.e. on its open spike. On remaining phase, initial state≤−m_n and forcing≤−m_{n−1}≤−m_n imply x(t)≤−m_n by variation of constants. This yields next endpoint and spike hypotheses. Concatenation is globally continuous and locally Lipschitz, satisfying (1) a.e.; all delayed derivative values legitimate. In particular x(t)≤−m_n≤−3/4 on the entire nth phase. Thus bounded nondecaying solution for any prescribed positive D. Scaling by an arbitrarily small scalar shows failure of asymptotic/exponential stability in the source's linear sense, though (2) continues to give uniform boundedness and Lyapunov stability under bounded history norm. At B=0 only c(t) changes sign, establishing failure at |a|=1/2 for source Eq(1.2) even h=t (choose that state lag since B=0).

If D=0, all h=g=t. Rearranging gives x'=[(b(t)−1)/(1−c(t))]x. Since b≤B=1−2C and denominator in [1−C,1+C], coefficient≤−2C/(1+C)<0, giving exponential decay for all coefficient signs. Thus positive bound D and actual nonzero derivative lag essential to this critical arbitrary-sign counterexample. This does not assert failure for every positive lag map or constant-lag model.

## 5. Prior and exact scope

Source Berezansky–Braverman arXiv1904.12888 / final published DOI above, §3 (a3) nonsingularity and §6(1) asks optimal strict half cutoff; Cor4.3 established strict <1/2 for its hypotheses. Source Proposition2.9 cites earlier vector-delay sufficient condition with nonnegative sum neutral coefficients and inequality allowing equality, in particular at B=0,h=t and nonnegative neutral sign C=1/2 bounded delays. This positive special case is prior, not claimed new. Our fixed-sign theorem also allows nonpositive c and additional bounded independent state feedback B>0 exactly at critical envelope with arbitrary b sign, uniformly bounded delays, proved directly without relying on source proposition. The arbitrary-sign bounded-delay critical witness is distinct from main constant-positive unbounded-delay construction; no claim of failure at critical bounded delays with constant coefficients (indeed this companion proves their stability). Conventional exact searches of neutral delay critical 1/2 sign, all-bound measurable coefficient threshold, and same-author later articles show related small-gain/Hale-form literature but no same full fixed-sign versus arbitrary-sign critical classification. Priority provisional, requires independent review. No claims outside standard locally bounded derivative solutions or about stability under arbitrary unbounded physical inputs.
