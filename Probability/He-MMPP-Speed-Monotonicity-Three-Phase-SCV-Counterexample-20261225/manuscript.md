# Markov-modulated Poisson interarrival times: strict speed monotonicity, a minimal three-phase SCV counterexample, and the sharp residual bound

**Internally reviewed mathematical candidate, 25 December 2026.** All proofs below concern the ordinary finite-state model, not a physical implementation. Two independent internal cold mathematical reviewers accepted the exact preceding v2 source (21,749 UTF-8 bytes; SHA256 `19f10c9998ce3bb5a7eb0bd99bab875224d9a49eaf1bb2a357f7ec56578c62c9`). This status revision makes no mathematical changes. Priority is provisional; no external referee acceptance or Lean verification is claimed.

## Abstract

Qi-Ming He (2021, J. Appl. Probab. 58, 880–889, §4.3) listed several numerical observations about Markov-modulated Poisson process (MMPP) phase-type distributions. Shmalo (2026) already disproved the conjectured comparison between time-stationary and event-stationary gaps and the conjectured convexity in modulation speed, leaving monotonicity unaddressed. We prove that the time-stationary mean and the event-stationary squared coefficient of variation (SCV) are strictly decreasing with speed for every irreducible modulator having nonconstant arrival rates, including irreversible modulators and zero rates. In fact the entire symmetric part of the killed resolvent decreases in Loewner order, yielding opposite Laplace-transform orders for the two gap laws. The additional observation that the time-stationary SCV is at least one is false already for three phases, with strictly positive rational rates; this order is minimal by the original reversible theorem. Its sharp dimension-free lower bound is one third. Convexity in the arrival-rate vector and stochastic domination of the homogeneous exponential law follow directly from pathwise conditioning. We also record the all-order Palm gap versus Erlang convex comparison for stationary Cox processes as an application of classical count/Palm stop-loss identities. The earlier event-stationary SCV lower bound is He’s theorem and is not claimed as new.

## 1. Exact source, setting and truth table

Let Q be an irreducible continuous-time Markov generator on a finite set of m states, let π be its stationary row probability, let D=diag(d_i), with d_i≥0 not all zero, and let λ=πD1>0. For x>0 the background generator is xQ. Denote by X_x the time from a stationary time to the next event, and by Y_x the gap following a typical event (He’s X_{D,x}). Their phase-type representations are

    X_x : (π, xQ−D),
    Y_x : (α, xQ−D),    α=πD/λ.

The source is He [1], §2, equations (2.1), definitions on p.881 and §4.3, pp.888–889. Theorem 3.1 proves E X_x≥1/λ, equality iff D=λI, and its slow/fast limiting means. Theorem 3.2 establishes SCV(Y_x)≥1, and Theorem 3.4 establishes speed monotonicity and SCV(X_x)≥1 for reversible Q. The complete future-research list has four bullets. The first combines two stochastic comparisons, the second says SCV(X_x)≥1, the third combines convexity and monotonicity of E X_x and SCV(Y_x) in x, and the fourth says E X_x is convex in the diagonal rates.

Here is the resulting truth table, distinguishing prior work.

* X_x≥st Y_x: false by Shmalo [2], who proved explicit exact 12-state counterexamples and a universal periodic-Cox counterexample mechanism. No new claim on this already answered clause.
* X_x≥st Exp(λ): true by the standard Cox void/Jensen identity (see §4).
* SCV(X_x)≥1: false; §3 gives a minimal-order, strictly positive rational three-state counterexample. The sharp universal infimum is 1/3.
* Convexity in speed x of E X_x and SCV(Y_x): false by Shmalo [2], who gives an exact six-state counterexample with negative second derivative at x=0 and explicitly does not address monotonicity.
* Nonincreasing in speed x of E X_x and SCV(Y_x): true and strict except for constant d_i; §2 proves it without reversibility. The extended x=0 endpoint is permitted.
* Convexity of E X_x in (d_i): true, indeed strict, by finite-time occupation conditioning (§4).

The first stochastic-order conjecture and the Palm SCV conjecture also appeared in Asanjarani–Nazarathy [3] (journal Conjectures 3.8–3.9; earlier arXiv numbering 4.1–4.2). The Palm SCV conjecture is already answered positively by He [1], Theorem 3.2. Our central new candidates are the universal strict speed monotonicity, the stronger symmetric-resolvent and Laplace orders, and the minimal counterexample to the *time-stationary* SCV conjecture and associated sharp bound.

## 2. A monotone symmetric resolvent without reversibility

Use the real Hilbert inner product ⟨f,g⟩_π=Σ_i π_i f_i g_i. Let L=−Q, and L*=adjoint in this inner product. Put

    S=(L+L*)/2,   A=(L−L*)/2.

S is symmetric positive semidefinite and A*=−A. Indeed stationarity gives

    ⟨f,Sf⟩_π=(1/2) Σ_{i,j} π_i q_{ij}(f_i−f_j)^2≥0,

where diagonal terms are zero. Irreducibility identifies ker S as the span of 1. Both L1 and L*1 vanish, so A1=S1=0. Let B be any nonzero nonnegative diagonal multiplication operator (in particular D+sI with s≥0). For every x>0, K_x=B+xS is positive definite: zero quadratic form implies a constant vector also annihilated by B, hence zero. Consequently K_x+xA=B−xQ is invertible, since a zero vector in its kernel would have zero K_x quadratic form.

The key identity is the standard symmetric-inverse formula for a positive symmetric part plus a skew part, as in Duncan–Lelièvre–Pavliotis [6], Lemma 3, equation (29). We reproduce its finite-dimensional proof, then apply it with the symmetric part itself varying with speed. The formula is

    Sym[(B−xQ)^−1] = [K_x + x² A* K_x^−1 A]^−1.       (1)

Here Sym is taken in the stationary inner product. To verify it, put T=xK_x^−1/2 A K_x^−1/2; T*=−T. Then

    (B−xQ)^−1 = K_x^−1/2 (I+T)^−1 K_x^−1/2,
    Sym[(I+T)^−1]
      = ((I+T)^−1+(I−T)^−1)/2
      = (I−T²)^−1 = (I+T*T)^−1.

The last equality follows because I±T commute and are invertible. Conjugating and taking the inverse yields (1), since K_x^1/2 T*T K_x^1/2=x² A* K_x^−1 A.

Set H_x=K_x+x²A*K_x^−1 A. Its derivative is

    H'_x = S + A* [2x K_x^−1−x²K_x^−1 S K_x^−1] A
          = S + x A* K_x^−1 (2B+xS) K_x^−1 A.       (2)

This is positive semidefinite for x>0; the middle operator 2B+xS is positive definite. Thus H_x increases in Loewner order, so H_x^−1 decreases. Moreover the kernel of H'_x is exactly the constants: if its form vanishes then S has zero form and f is constant, and A annihilates constants. For every fixed real vector f,

    d/dx ⟨f,(B−xQ)^−1 f⟩_π = −⟨H_x^−1 f,H'_x H_x^−1 f⟩_π ≤0.     (3)

This is an operator statement; it does not require detailed balance or commutativity of B and S.

Taking f=1, B=D, yields E X_x=⟨1,(D−xQ)^−1 1⟩_π strictly decreasing unless D is constant. Indeed equality in (3) requires H_x^−1 1=c1; since H_x1=B1, this requires 1=cD1. If D=λI, X_x is exponential for every x and the mean is constant. If all rates are positive, the x=0 limit equals Σπ_i/d_i by matrix continuity; if some vanish, the extended limit is infinity. For the latter statement, on a starting zero-rate phase i one needs at least the first background jump, whose expected time is 1/(x(−q_ii)), and π_i>0. Therefore the nonincreasing assertion extends to x=0 whenever the convention permits that endpoint.

The event-stationary relation follows either from standard Palm inversion or direct multiplication. With C_x=D−xQ,

    πC_x=πD,   αC_x^−1=π/λ,
    E Y_x=1/λ,
    E Y_x²=2 E X_x/λ,
    SCV(Y_x)=2λ E X_x−1.                                  (4)

Thus the same strict speed monotonicity holds for SCV(Y_x).

There is also a distribution-level strengthening. For every s>0, integration of the survival function gives

    1−E exp(−s X_x) = s⟨1,(D+sI−xQ)^−1 1⟩_π.

Apply (3) with B=D+sI. The Laplace transform of X_x is increasing with x, strictly so for nonconstant rates. The exact identity

    P(X_x>t)=λ E[(Y_x−t)_+]

or equivalently the relation between their densities yields

    E exp(−sY_x) = 1−(s/λ) E exp(−sX_x).

Hence the Palm-gap Laplace transform decreases with x, again strictly unless rates are constant. Ordinary stochastic monotonicity in speed is not asserted. In particular the resolvent comparison cannot be converted to convexity in x, which the existing six-state counterexample disproves.

## 3. Minimal-order counterexample to SCV(X_x)≥1, and universal sharp infimum

### 3.1 Explicit three-phase rational witness

Let x=1 and consider the irreducible directed three-cycle having transition rates 10 from 0 to 1 and 1 from 1 to 2 and from 2 to 0. Thus

    Q=[[-10,10,0],[0,-1,1],[1,0,-1]], π=(1,10,10)/21.
    D=diag(1000,1/1000,1/1000).

Every arrival rate is strictly positive. Set C=D−Q; the elementary PH moment formulas in [1] give E X=π C^-1 1 and E X²=2π C^-2 1. Exact rational elimination gives

    C^-1 1 =
      (21012001/1002021010,
       202201000/100202101,
       102201100/100202101)^T,

    C^-2 1 =
      (30481484146014001/1004046104481420100,
       30765244521010000/10040461044814201,
       10535044741230010/10040461044814201)^T.

These vectors may be checked directly by multiplication with C, without any floating point approximation. In particular

    E X=1450534381/1002021010,
    E X²=1968131940304096381/502023052240710050,

and the difference controlling the conjecture is

    E X²−2(E X)² = −13591805015895678/50202305224071005 <0.

Equivalently SCV(X)=1832213890145139601/2104049990463053161<1. This is an exact counterexample within the strict-positive-rate subclass. The one-state case is exponential; all irreducible two-state continuous-time generators are reversible (π_0 q_01=π_1 q_10), so the original Theorem 3.4(ii) guarantees SCV(X)≥1. Three phases is therefore the minimum possible number of phases for such a counterexample.

### 3.2 The sharp dimension-free replacement

For any stationary simple point process of finite positive intensity λ with no empty component, let G be its first Palm gap. The forward residual X observed from a stationary time is uniform conditional on the length-biased containing gap G^*: Palm inversion gives

    E f(X)=λ E^0[ ∫_0^G f(t) dt ].

Here E^0 G=1/λ and the law of G^* is λg times the law of G. Equivalently X has the law of U G^*, with U independent uniform on [0,1]. When the first two moments are finite,

    E X= (1/2) E G^*,     E X²= (1/3) E (G^*)²
         ≥(1/3)(E G^*)²=(4/3)(E X)².

Thus SCV(X)≥1/3. Equality is equivalent to G^* constant almost surely, and hence to G constant under Palm (G>0). This is the classical residual/length-bias inequality, not a new general point-process principle. Finite irreducible MMPPs have finite moments, and their PH gap distributions are nondegenerate with continuous densities, so equality is impossible.

To prove sharpness in the MMPP class let m≥2 and take the directed m-cycle with every background transition rate 1. Let killing/event rate M>0 be present only at phase 0. The stationary phase is uniform. Let R denote the time to the first event starting at phase 0. It can be represented as

    R = E + I(B+R'),

where E is Exp(M+1), I is Bernoulli(1/(M+1)), B is Erlang(m−1,1), R' is an independent copy of R, and all four variables are independent. Competing exponential clocks yield this representation, because I indicates completion of the phase-0 background jump before an event. Elementary first and second moment equations give

    E R=m/M,     E R²=m(m−1)/M + 2m²/M².

Starting from the stationary phase law, one first needs K background transitions to reach phase 0, where K is uniform on {0,...,m−1}. Let B_K be Erlang(K,1) (zero when K=0), independent of R. Then X=B_K+R. Consequently

    E X=(m−1)/2 + m/M,
    E X²=(m−1)(m+1)/3 + 2m(m−1)/M + 2m²/M².

Let M=m² and m→∞. The mean is asymptotic to m/2 and the second moment to m²/3, so SCV(X)→1/3. This already proves sharpness for rates permitted by the primary definition. To obtain strictly positive rates, for each fixed m replace the zeros by δ_m>0 sufficiently small. Since D−Q remains invertible at δ_m=0, both moments and SCV depend continuously on δ_m. Choose δ_m small enough to change the SCV by at most 1/m. Thus the sharp infimum remains 1/3 even when all arrival rates are strictly positive. If a fixed mean event rate is required, simultaneously rescale all time rates by a positive scalar; SCV is invariant under deterministic time rescaling.

This result concerns the forward time from a stationary time, not the gap seen from an event. The latter has SCV≥1 by [1].

## 4. True stochastic comparison and convexity in diagonal rates

Condition on a stationary sample path J of the background chain with generator xQ. Let A_t=∫_0^t d_{J_s} ds. Conditional Cox Poisson event counts have

    P(X_x>t)=E exp(−A_t),  E A_t=λt.

Convexity of z↦e^-z and Jensen give P(X_x>t)≥exp(−λt). For nonconstant rates and t>0, staying in either of two phases with distinct rates until t has strictly positive probability, so A_t is not constant, and the inequality is strict. The source's stochastic comparison with Exp(λ) therefore holds without reversibility. This is the standard Cox-process argument, not a new method.

Fix x>0 and Q. The vector d enters A_t linearly through occupation times. For d,d' nonzero nonnegative and 0<θ<1,

    exp(−∫_0^t [θd+(1−θ)d']_{J_s} ds)
      ≤ θ exp(−∫_0^t d_{J_s} ds)
         +(1−θ) exp(−∫_0^t d'_{J_s} ds).

Taking expectations and integrating t∈[0,∞) proves convexity of E X_x. If d≠d', choose a phase i with d_i≠d_i'; the event of starting there and making no background jump by t>0 has positive probability, giving strict pathwise inequality there. The integrated inequality is strict. The finiteness of the time means follows from irreducibility and a nonzero rate (or the finite killed resolvent). For x=0 the same statement holds on strictly positive d, and extends in the usual extended-real sense with infinite value at a zero rate. Again the proof is a direct Feynman–Kac/occupation-time argument rather than a claimed original convexity principle.

## 5. Related classical count/Palm transfer and all-k Cox consequence

This section records a broader useful comparison while giving explicit priority to the underlying classical identity. For a stationary simple point process N on the real line with intensity λ∈(0,∞) and no empty component, let T_k be the time of the kth event strictly after the Palm origin. Palm point-shift stationarity gives E^0 T_k=k/λ. For every t≥0,

    λ E^0[(T_k−t)_+] = E[(k−N(0,t])_+].           (5)

A direct proof: pathwise (k−N(0,t])_+=k−min(k,N(0,t]). Each of the first k events contributes one to the minimum. Campbell's formula applied to events at s∈(0,t] gives

    E min(k,N(0,t]) = λ ∫_0^t P^0(T_k^- >s) ds,

where T_k^- is the distance from the Palm point to its kth preceding event; endpoint conventions may be chosen consistently and do not affect the integral. The Palm point-shift by k events shows T_k^- and T_k have the same marginal law: each is a sum of k consecutive stationary Palm gaps. Thus

    E min(k,N(0,t]) = λ E^0 min(t,T_k).

Subtract from k=λ E^0 T_k to obtain (5).

This identity also follows immediately from the more general classical formula in Baccelli–Brémaud [4], pp.229–230, quoted by Kulik–Szekli [5], §2 p.572:

    E f(N(0,t]) = λ Σ_{n≥0} Δ² f(n) E^0[(t−T_n)_+],

for appropriate f with f(0)=0, with Δ²f(0)=f(1)−f(0). Choose f(j)=(j−k)_+ and use equal means. We do not claim priority for the count/Palm identity or this classical transfer mechanism.

In particular, for two such stationary processes with the same intensity, the following are equivalent:

* their ordinary interval counts N_1(0,t]≤cx N_2(0,t] for every t≥0;
* their kth Palm gaps T_{1,k}≤cx T_{2,k} for every k≥1.

Indeed (5) equates all integer-threshold put functions of the counts with all real-threshold stop-loss functions of the gaps. Both pairs have equal means, and integer-valued distributions need only integer thresholds (interpolation between adjacent integer points).

Now let N be a stationary Cox process directed by a diffuse locally finite random measure Ξ of finite positive mean intensity λ, still without an empty component. For t≥0, condition on M_t=Ξ(0,t]; the count is Poisson(M_t). For k≥1 the function

    F_k(z)=E[(k−Pois(z))_+],  z≥0,

satisfies

    F'_k(z)=−P(Pois(z)≤k−1),  F''_k(z)=P(Pois(z)=k−1),

as follows by differentiating its finite polynomial-exponential sum. It is strictly convex on [0,∞), because the second derivative is positive on (0,∞). Stationarity gives E M_t=λt. By Jensen, (5) gives

    E^0[(T_k−t)_+] ≥ E[(G_k−t)_+],
    G_k∼Erlang(k,λ),

where the equality for the homogeneous Poisson comparator follows from (5) or the usual independent exponential gaps. Thus T_k≥cx G_k for every k, and all its convex moment inequalities follow. Strictness at a given t>0 is equivalent to M_t being nonconstant. If equality of gap distributions holds for even one k, then equality at all t forces Ξ(0,t]=λt almost surely for every rational t>0. By stationarity, the same holds simultaneously on every rational interval, and uniqueness of locally finite measures gives Ξ=λ Lebesgue measure almost surely. Conversely homogeneous Poisson gives equality of all these laws.

For nonconstant finite-state MMPP rates strictness holds for every t>0 by the no-background-jump event used in §4. In particular the Palm SCV theorem [1] follows for k=1, but He already proved it. The extension to all k is an application of classical count convexity and transfer, not an assertion that those foundational principles are new. We emphasize the no-empty-component hypothesis: otherwise E^0 T_k=k P(N is nonempty)/λ, and the cited version of (5) would need correction.

## 6. References and provisional priority

[1] Q.-M. He, Bounds on the mean and squared coefficient of variation of phase-type distributions, Journal of Applied Probability 58 (2021), 880–889, DOI 10.1017/jpr.2021.18. Author-hosted complete reprint: https://www.engineering.uwaterloo.ca/~q7he/Z_PDF_PS_Published/2021_Reprint_JAP_SCV.pdf. Directly inspected definitions §2, Theorems 3.1–3.4, and exact future-research bullets §4.3 on pp.888–889.

[2] Y. Shmalo, The time-stationary and Palm inter-arrival times of a Markov-modulated Poisson process need not be ordered (8 November 2026), DOI 10.5281/zenodo.24069918, https://github.com/yspennstate/mmpp-stationary-order . Directly inspected complete author TeX https://raw.githubusercontent.com/yspennstate/mmpp-stationary-order/main/paper/main.tex ; §§1–3 stochastic-order counterexamples and §5 speed-convexity counterexample. Introduction explicitly says speed monotonicity is not addressed.

[3] A. Asanjarani and Y. Nazarathy, Stationary Markovian arrival processes: results and open problems, ANZIAM Journal 64 (2022), 54–68, DOI 10.1017/S1446181122000013, https://arxiv.org/abs/1905.01736 . The Palm SCV question is already answered in [1].

[4] F. Baccelli and P. Brémaud, Elements of Queueing Theory: Palm-Martingale Calculus and Stochastic Recurrences, Springer, 1994, pp.229–230, classical count/Palm identity as explicitly cited in [5].

[5] R. Kulik and R. Szekli, Sufficient conditions for long-range count dependence of stationary point processes on the real line, J. Appl. Probab. 38 (2001), 570–581, §2 p.572, https://mysite.science.uottawa.ca/rkulik/papers/JAP2001.pdf#page=1 . Direct primary full text shows the classical count/Palm formula and its citation to [4]. No first general count/gap relation is claimed here.

[6] A. B. Duncan, T. Lelièvre and G. A. Pavliotis, Variance Reduction Using Nonreversible Langevin Samplers, Journal of Statistical Physics 163 (2016), 457–491, DOI 10.1007/s10955-016-1491-2, Lemma 3, equation (29), https://pmc.ncbi.nlm.nih.gov/articles/PMC4939425/ . Direct full primary text establishes the same symmetric-inverse identity, with fixed symmetric part and a varying skew component. We claim no priority for the identity itself; the distinction here is simultaneous speed scaling of both components, giving (2) and the strict MMPP application.

Direct WRS screening of exact arXiv1905.01736, exact DOI10.1017/jpr.2021.18, title and fulltext queries for Cox Palm interval convex order, MMPP time-stationary SCV, and modulation speed mean monotonicity found no matches; broad Markov modulated Poisson returned unrelated queue papers. Internal repository exact source ID/DOI and phrases returned no matching candidate. Primary conventional literature searches located [1], [2] and [5] and these are expressly credited. Direct live Hexagon catalog (9525 works) returned zero results for `Markov-modulated Poisson`, `MMPP` and exact DOI10.1017/jpr.2021.18. Direct Evidence Press public structured release index (454 papers) returned zero for exact DOI, Markov-modulated Poisson, Markov modulated Poisson, modulation speed, Cox Palm interarrival and 1905.01736; the single literal MMPP substring match was an unrelated release about stable twisted equilibria on random geometric tori. These direct supplemental catalog searches found no matching result. This is a provisional priority assessment, not a claim of exhaustive literature coverage. The exact greatest distinction from [2] is the proof of strict nonreversible speed monotonicity that its introduction explicitly left unaddressed; also [2] does not give the three-phase time-stationary SCV witness above. No claim of first proof of a general Cox void inequality, classical Palm inversion, the previously resolved Palm SCV question, or the previously disproved speed convexity and stochastic-order clauses.
