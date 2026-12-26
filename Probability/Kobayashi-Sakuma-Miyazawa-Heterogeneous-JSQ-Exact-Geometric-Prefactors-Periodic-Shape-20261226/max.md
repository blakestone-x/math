# Heterogeneous JSQ: exact maximum, every individual queue tail, full joint exceedance profile, and positive moment domain

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `dae19b1ca02d8bf4e04b7384c2bce946945cc341a31fb2ae1581fbc7f6bcf3bf`. Source §5 asks marginals and full moment domain; this determines positive-orthant original-coordinate domain only, not all mixed signs or minimum/difference domain.


Companion to exact 20,910-byte SHA772f9dede45990849b57bbfc75f7ee6172eff30b94aa493b62e7c727f6126877 KSM total/minimum/profile manuscript (independent internal audits passed). Source Kobayashi–Sakuma–Miyazawa arXiv:1212.0397, §5, directly asks further marginal distributions and full moment generating convergence domain D, following only pointwise minimum-tail Theorem2.1 and logarithmic Corollary2.1. This companion determines maximum and all coordinate marginals with exact prefactors, and an exponentially accurate joint exceedance law; it also determines the domain for nonnegative exponential weights on the original queue lengths, NOT the full D in minimum/difference coordinates or mixed-sign original weights. We use the preceding source-derived diagonal prefactor and source notation/attributions unchanged. The new mechanism is a level-crossing excursion identity at the *maximum* threshold rather than the minimum. No elementary closed form for tilted shape ν claimed. Conventional exact source/maximum/marginal queries surfaced original minimum theorem and two-queue or jockeying models, no matching all heterogeneous k exact result; priority provisional. Same research program, not a new named solve count.

## 1. Model and theorem

Take k≥2 fixed, uniform shortest-queue tie breaks, positive arrival λ and rates μ_i>0, μ=Σμ_i>λ, ρ=λ/μ, r=λ+μ. Original uniformized Markov chain on Z_+^k: arrival at shortest queue with probability λ/r; service at i with probability μ_i/r if occupied, otherwise self-loop. Let π be stationary, M=min L_i, W=max L_i, S=Σ L_i, H=L−M1, Hset={min h=0,h∈Z_+^k}. Let ν be stationary phase of tilted always-service chain with arrivals μ/r, service ρ μ_i/r, on Z^k, and C=μ^(−1)Eπ[ρ^(−S)Σ μ_i1_{L_i=0}] from the parent theorem. In particular parent diagonal prefactor
  π(j1)=ρ^(kj)(k C ν_0+O(e^(−cj))), j→∞.                    (1)
Here C,ν_0 strictly positive.

Define a different *unreflected original-rate chain* X on Z^k with the same arrival probability λ/r at a uniformly random shortest coordinate and service probabilities μ_i/r at every coordinate regardless of sign (not the tilted rates). Start X_0=e_I where I uniform over the k coordinates, and stop at τ=inf{t≥0:max_i X_i(t)≤0}. Define its finite occupation measure
  U(x)=E[Σ_{0≤t<τ}1{X_t=x}], x∈B={x∈Z^k:max_i x_i≥1}.
Set
  K_0=(λ/r)k C ν_0 ρ^(−k)>0.
Then for some constants A,c>0 depending on the fixed model, as n→∞,
  Σ_{x∈B}|ρ^(−kn) Pπ(L=(n−1)1+x)−K_0 U(x)|≤ A e^(−cn),    (2)
where negative queue states have zero stationary probability. U is exactly expressible by ν:
  U(x)=r/(λν_0) · ρ^Σ_i x_i · ν_(x−(min x)1), x∈B.          (3)
As a result U has exponentially convergent finite-path descriptions, with positive total mass Eτ<∞. Conditional on W≥n, shifted vector L−(n−1)1 tends in full countable-space TV at exponential rate to U/Eτ. This is a genuine joint law allowing arbitrary negative relative coordinates as well as positive ones, not just bounded nonnegative excesses.

In particular let J=max_i H_i, and let J_i=H_i under ν. Then
  Eν[ρ^(|H|−kJ)]<∞.                                        (4)
Indeed there is some δ>0 for which Eν[ρ^(|H|−kJ)e^(δ J)]<∞. For every queue i and maximum,
  Pπ(W≥n)=ρ^(kn)[D_W+O(e^(−cn))],
  D_W= k C/(1−ρ^k) Eν ρ^(|H|−kJ);
  Pπ(L_i≥n)=ρ^(kn)[D_i+O(e^(−cn))],
  D_i= k C/(1−ρ^k) Eν ρ^(|H|−kJ_i).                        (5)
All constants strictly positive and finite. Probability mass at level n is respective tail coefficient multiplied by 1−ρ^k, with same exponential relative error. Formula (2) also gives exact coefficients for any *fixed* relative-threshold joint event inside B, universally in total absolute error: simply sum U on the specified set. For any set of coordinates and thresholds n+b_i with fixed integer b_i, choose baseline n+min_i b_i; the joint upper-tail event requires W at least this baseline, and (2) applies with new fixed shifts. No assertion of uniformity for shifts growing with n.

The raw queue-length exponential moment domain in its nonnegative orthant is exactly
  {θ∈[0,∞)^k: Eπ exp(Σ θ_i L_i)<∞}
   ={θ∈[0,∞)^k: Σ θ_i<k log(ρ^(−1))}.                     (6)
We do not claim the entire phase/minimum mixed-sign domain D from original source (their D involves θ_0 M+Σ θ_i H_i).

## 2. Exact excursion entrance formula for the maximum

Let B_n={l∈Z_+^k:W≥n}, n≥1. From its complement the sole possible transitions into B_n occur by an arrival from the all-equal state (n−1)1: an arrival increases a shortest coordinate, so it can reach n only if every coordinate was already at least n−1; as W<n all equal n−1. At that state any coordinate chosen uniformly. Thus in stationarity entrance probability per uniformized step is
  a_n=(λ/r)π((n−1)1).
Conditioned on entrance, shift by (n−1)1; the initial vector is uniform e_I. The ensuing shifted chain is exactly X as defined above, except service is suppressed at any coordinate equal to −(n−1). Call this chain X^(n), stopping time τ_n first entry into max≤0, and occupation U_n(x)=EΣ_{t<τ_n}1{X^(n)_t=x}, x∈B. In particular negative relative coordinates are allowed down to −(n−1); no state with original negative queue lengths is permitted.

We prove, for all n,
  Pπ(L=(n−1)1+x)=a_n U_n(x), x∈B.                         (7)
Indeed realize the original chain two-sided stationary. Every time in B_n has a unique most recent entrance from its complement almost surely. To justify this, §3 below proves forward exit almost surely for every starting state in B_n. By stationarity the probability that the past T steps and present all lie in B_n equals the probability that the present and next T steps all lie in B_n; the latter tends0 by conditional first exit from any finite state and dominated convergence. Thus on currently being in B_n there is almost surely a finite most recent entrance. Split by its age t≥0, and use stationarity + Markov property at that entrance: the probability that the entrance occurred t steps previously and at present the vector equals shifted x without intervening exit is exactly a_n P(X^(n)_t=x,t<τ_n). Sum nonnegative terms to obtain (7). This does not assume independently distributed successive excursions or a renewal law for entrance times.

## 3. Uniform exponential hitting bound for all lower barriers, including none

For any shifted x∈Z^k, let x^+_i=max(x_i,0), R_+(x)=||x^+||_2. The set B has R_+>0; its complement R_+=0. For both chains X and X^(n) and x∈B, positive-coordinate services always occur (their original queue is ≥n). A service at nonpositive coordinate has no effect on R_+², whether accepted or suppressed. If min_i x_i≤−1, the arrival targets a negative coordinate and does not change any positive part; if min_i x_i≥0, the arrival changes its squared norm by 2 min_i x_i+1. Thus, writing m_+=min_i x_i^+=max(min_i x_i,0),
  E[ΔR_+²|x] ≤ (2/r)(λ m_+−Σ μ_i x_i^+) +1
              ≤−c_0 Σ x_i^++1 ≤−c_0 R_++1.                (8)
Here take c_0=(2/r) min((μ−λ)/k, min_i μ_i)>0; expand Σ μ_i x_i^+=μ m_++Σ μ_i(x_i^+−m_+). The constant 1 bounds all squared-increment terms after probability averaging. The same inequality holds for all barriers n and unreflected chain. Step changes |ΔR_+|≤1. For R_+>0, concavity of square root gives E ΔR_+≤ E ΔR_+²/(2R_+), negative uniformly outside R_+≤R_0 for fixed sufficiently large R_0. Thus for small η>0 and some a<1,
  E[e^(ηR_+(X_next))|x]≤a e^(η R_+(x)), R_+>R_0,         (9)
uniformly in all barriers and unreflected. This is exactly bounded-increment Taylor as in parent §3. A stopped nonnegative supermartingale until first hit of R_+≤R_0 gives E a^(−σ)≤e^(ηR_+(x)), in particular finite a.s. hitting.

Within R_+≤R_0, although the negative coordinates may be arbitrarily large in absolute value, the positive integer coordinates have sum ≤√k R_0. By successively selecting services at each positive coordinate until zero (no arrival), the chain reaches R_+=0 in at most a fixed m=ceil(√k R_0) steps with probability at least b=(min_i μ_i/r)^m>0; choices can be determined from the current positive parts, and all required services are allowed regardless of reflection. If already R_+=0 exit has occurred. Make an m-step attempt, stopping early at exit; on failure R_+≤R_0+m. Return to the small ball by (9), which gives uniform exponential moment for this delay. For sufficiently small β>1,
  sup_{x:R_+≤R_0} E_x[β^(m+delay) 1{attempt fails}]<1,
uniformly over all barriers and X: at β=1 failure probability≤1−b; continuity at β=1 is uniform from the uniform bound at some fixed β_0>1 (e.g. split time at large deterministic N and use β_1<β_0 for the tail, then β↓1 on finite times). Iterate by Markov property; success contribution≤β^m. Combining the geometric sum with initial ball hitting gives
  E_x β^τ_n ≤ K e^(ηR_+(x)),  E_x β^τ ≤ K e^(ηR_+(x))       (10)
with uniform constants for all barriers and unreflected, first hitting max≤0. This includes all finite initial states and proves the exit fact used in (7). In particular for initial uniform e_I, R_+=1 and all τ_n and τ have common exponential moment bound. The lower barrier cannot create large waiting from negative queues because the service-only success path uses positive coordinates only.

## 4. Exponential convergence of the occupation measures

Couple X^(n) and X started at the same uniform e_I using common arrival/service types, common tie-break when their states coincide, and reflect only when X^(n) at a lower barrier would step to −n. Before such first attempted service the paths agree exactly; from a nonnegative starting vector and unit steps, it cannot occur earlier than time n (at least n−1 previous coordinate decreases needed and then another). Hence the stopped paths agree through all occupation times t<n−1, including early common exit if it occurs there. Subsequent paths need not be compared. Absolute summed measure difference bounded by the total expected remaining occupation on both paths:
  Σ_{x∈B} |U_n(x)−U(x)|
   ≤ E[(τ_n−n+1)_+]+E[(τ−n+1)_+]=O(e^(−cn)),              (11)
by uniform (10). This establishes full TV-type control without restrictions on negative relative coordinates. All masses finite, with Eτ≥1. Also starting at e_I and each step moving at most one coordinate by one, Σ|X_t,i|≤1+t, so for sufficiently small δ_0>0,
  Σ_{x∈B} e^(δ_0 Σ|x_i|) U(x) ≤ E Σ_{t<τ}e^(δ_0(1+t)) <∞. (12)
All these occupation quantities admit finite path truncations with exponential error by (10); no polynomial complexity guarantee.

Insert (1) and (11) into exact stationary identity (7). The scalar a_n/ρ^(kn) converges to K_0 exponentially, and U_n total masses uniformly bounded by (10). Therefore triangle inequality gives (2). Dividing by P(W≥n)/ρ^(kn)→K_0 Eτ>0 gives the claimed exponential conditional TV convergence.

## 5. Evaluate occupation and tail constants via the parent profile

For fixed x∈B, the original state l=(n−1)1+x is nonnegative for large n. Its total is S=k(n−1)+Σ x_i, its phase h=x−min x 1, and the phase residue is compatible. Parent total-level Theorem (2) gives pointwise limit
  ρ^(−kn) π((n−1)1+x) → k C ρ^(Σ x_i−k) ν_h.
The companion equation (2) gives the same limit K_0 U(x). Dividing by positive K_0 proves (3). In particular (3) is an equality of a killed occupation measure with an explicitly tilted full phase weight; its finiteness is now proved independently by the unreflected original-rate excursion.

Write each x uniquely as j1+h with j=min x∈Z and h∈Hset. For x∈B, j≥1−J where J=max h. Its total is kj+|h|. Sum (3) over j using the convergent geometric series:
  Σ_{j≥1−J} ρ^(kj+|h|)
   = ρ^(k+|h|−kJ)/(1−ρ^k).
Since Σ_x U(x)=Eτ<∞, (4) follows. Moreover the term at j=1−J has max x=1 and min x=1−J, hence Σ|x_i|≥J−1. Applying weighted bound (12) just to those terms gives Eν[ρ^(|H|−kJ)e^(δ_0 J)]<∞, with constant factor absorbed. Thus hypothesis sufficient for maximum tail transfer is actually proved here, not assumed from the earlier small exponential phase moment.

Equation (2) summed over B gives D_W=K_0 Eτ. Evaluating this by the preceding geometric sum and (3) yields formula (5). For coordinate i exceedance L_i≥n the corresponding subset of B is x_i≥1. In the j,h representation this condition is j≥1−h_i, which already implies j≥1−J. Sum j to obtain ρ^(k+|h|−kh_i)/(1−ρ^k). Its ν expectation is finite because h_i≤J and ρ<1, and positive since all weights positive. Combining with (2) gives corresponding D_i in (5). Subtraction at n and n+1 gives mass coefficients (1−ρ^k)D, with exponent error controlled by both terms. Similarly for arbitrary fixed relative events, (2) directly bounds their probability errors and gives occupation coefficients, no unproved interchange of n and growing shifts.

## 6. Exact nonnegative raw moment domain

If θ_i≥0 and a=Σ θ_i<k logρ^(−1), then Σ θ_i L_i≤a W. From (5) there is a finite constant Q with P(W≥n)≤Q ρ^(kn) all n. The usual summation of exponential weights (or bound P(W=n)≤P(W≥n)) gives E e^(a W)<∞, hence raw exponential moment finite. Conversely on the mutually disjoint all-equal events L=j1, Σ θ_i L_i=aj. Parent diagonal prefactor (1) has positive leading constant, so Σ_j e^(aj)π(j1) diverges whenever a≥k logρ^(−1), including equality. This establishes (6) precisely. Necessity of the sum condition even extends to mixed-sign θ by the same diagonal argument, but sufficiency is only asserted in the nonnegative orthant. No claim for all minimum/phase-coordinate D or for dedicated arrivals.

## Scope and priority

Parent proof exact all-k normalization and exponential TV used only via its final diagonal and total profile result. The finite-negative-barrier coupling, maximum threshold entrance law, exponential positive-part return estimate, full exceedance occupation, max/all-coordinate prefactors and raw positive-orthant domain are distinct additions. These respond to source §5 marginal-distribution and moment-domain directions with explicit scope. All computations finite-path regenerative convergent formulas, not claimed efficient numerics or exact algebraic ν. The source's two-server prior, earlier QBD methods and Lemma3.5 already credited in parent. No external review, originality or full D claim.
