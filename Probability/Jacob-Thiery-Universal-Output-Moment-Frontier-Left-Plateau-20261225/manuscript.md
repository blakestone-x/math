# The exact universal moment frontier for nonnegative unbiased mean factories on a half-line

Candidate theorem, December 25, 2026. Independent mathematical and priority audits required. This is a different refinement from the accompanying Jacob–Thiery mean-existence theorem: it imposes finite output moments separately for every integrable input law, not merely finite mean or uniformly finite expected input count.

## Abstract

In the universal nonnegative unbiased mean-factory model, an estimator of f(E X) must work for every iid nonnegative integrable input law. We characterize exactly the targets for which one such factory has finite output second moment for every law. In addition to the mean-factory criterion (nondecreasing lower-semicontinuous target and a polynomial lower bound at zero unless identically zero), the function must be locally constant from the left at every positive argument. Necessity is stronger: for any target that increases along some sequence approaching a point from below, every universal almost-surely terminating nonnegative unbiased factory has a single integrable input law under which **all** moments of order strictly greater than one are infinite. A diagonal tail-contamination coupling proves this without any expected sample-cost assumption. Conversely every target satisfying the left-local plateau criterion admits a factory having all finite exponential moments, individually for every input law, by a positive Bernstein residual construction with exceptionally small deterministic error budgets. The input count is almost surely finite and chosen independently of data, but the positive moment construction does not assert finite expected sample count. In particular smooth increasing functions such as 1−exp(−μ), while admitting unbiased nonnegative factories, necessarily entail infinite variance on some integrable input law.

## 1. Definitions and main theorem

For any law P supported on [0,∞) with mean μ=∫x dP(x)<∞, let X_1,X_2,… be iid P. A universal factory uses these samples and an independent auxiliary uniform, stops at a finite index τ almost surely under every P, and produces Y≥0 with E_P Y=f(μ) for a fixed finite nonnegative f on [0,∞). The stopping rule and output maps must be the same for all P. This is precisely the scalar model of Jacob and Thiery, *On nonnegative unbiased estimators*, Annals of Statistics 43(2) (2015), 769–784 DOI10.1214/15-AOS1311, arXiv:1309.6473v4 Definitions2.1–2.2. Their model does not impose finite expected sample count or bounds on Y, although variance and computational concerns are discussed in §1 and §4.2. The factory may depend on the entire specified target f; as in the mathematical source model no computability requirement for arbitrary real-valued f is added.

We say f has the left-local plateau property if for every μ>0 there exists δ∈(0,μ] such that
f(t)=f(μ) for every t∈[μ−δ,μ].
This allows discontinuous right-upward jumps and countably many jumps accumulating at the right side of a point (for example a dyadic staircase near zero). It is not the same as local constancy on a two-sided neighborhood, or continuity.

**Theorem.** The following are equivalent for finite f:[0,∞)→[0,∞):
(A) A universal nonnegative unbiased factory exists for which, for some fixed exponent p>1, E_P[Y^p]<∞ for every nonnegative integrable law P.
(B) Either f≡0, or f is nondecreasing and lower semicontinuous, there are c>0 and an integer m≥1 such that
f(x)≥c min(x,1)^m for every x≥0,
and f has the left-local plateau property.
(C) A universal nonnegative unbiased factory exists for which E_P exp(λY)<∞ for every λ>0 and every nonnegative integrable law P, with its a.s. finite sample count selected independently of the input sequence.

The nonzero case with f(0)>0 automatically satisfies the displayed polynomial lower bound; we may use a constant positive baseline. Constant nonnegative targets are included. Condition C does not assert any uniform bound across P on exponential moments or any finite expected sample count. The preceding Jacob–Thiery mean-existence manuscript proves (B) without the plateau condition is exactly the criterion for a universal factory (and even uniform finite expected input count). This theorem identifies a separate stronger existence frontier for universal pointwise output moments; the mean-existence result does not imply output variance finite. Reflection and translation give the corresponding characterization on any one-sided closed scalar half-line, with local plateaus measured in the increasing direction away from the endpoint.

**Stronger necessity claim.** If f admits a universal nonnegative unbiased factory but fails the left-local plateau condition at even one μ>0, then for every such factory there is one integrable input law P_* with mean μ such that E_{P_*}Y^p=∞ for **every** real p>1. P_* is allowed to depend on the factory. This claim makes no assumption of finite E_P τ, even for fixed P.

## 2. Basic mean-factory necessities

We recall their short proofs, so the moment classification does not depend on accepting the earlier mean-existence manuscript.

First f must be nondecreasing. For x≤y use deterministic input x and the contaminated law (1−ε)δ_x+εδ_{x+(y−x)/ε} of mean y. Coupling through N mixture bits gives
f(y)≥(1−ε)^N E_x[Y 1_{τ≤N}].
Take ε↓0 and then N↑∞ to obtain f(y)≥f(x). This is the exact original source Lemma3.1 rare-contamination mechanism and is credited. Next, on any compact interval [0,K], take input law supported on {0,K} with prescribed mean x∈[0,K]. For each fixed finite word w, the expected output contribution from stopping on w is a finite nonnegative coefficient (using any full-support law on this alphabet shows finiteness). Tonelli writes f(x) as a nonnegative series of these coefficients times the continuous Bernoulli word probabilities. Thus f is lower semicontinuous on each compact interval and on the entire half-line. In particular f is left-continuous at every μ>0 by monotonicity and lower semicontinuity; it may have right jumps. This stopping-word representation is the prior method in Jacob–Thiery Theorem3.1 necessity.

If f is not identically zero and f(0)=0, choose a>0 with f(a)>0. Under deterministic a input there is a positive expected contribution C at some finite stopping length n. For any x>0 choose θ=min(1/2,x/(2a)), and w=(x−θa)/(1−θ)≥0. The law θδ_a+(1−θ)δ_w has mean x; its all-a length-n component event gives f(x)≥Cθ^n≥c min(x,1)^n for some c>0. At x=0 RHS zero. (If a zero-sample convention allowed and n=0, replace the exponent by 1.) If f(0)>0 the constant lower bound follows by monotonicity. This proves all the mean criteria in (B) other than the plateau property.

## 3. A diagonal tail coupling: the impossibility of any higher moment

Suppose a universal factory exists but its target fails the left-local plateau property at μ>0. Monotonicity implies that there is a strictly increasing sequence 0≤μ_0<μ_1<⋯↑μ with
Δ_j:=f(μ)−f(μ_j)>0
for all j: if f were equal at any lower point in some left neighborhood, it would by monotonicity equal throughout the intervening interval, contradicting failure. Lower semicontinuity also implies Δ_j→0, and Δ_j≤f(μ)<∞.

We recursively construct positive masses p_i>0 and atom values w_i≥μ_0 for i≥1. Every stage law will have finite support and known mean μ_j; the final law will have integrable mean μ. Let
P_0=δ_{μ_0}.
For j≥1, after choosing p_i for i≤j, set
w_i=μ_0+(μ_i−μ_{i−1})/p_i,
P_j=(1−Σ_{i≤j}p_i)δ_{μ_0}+Σ_{i≤j}p_i δ_{w_i}.
Its mean is μ_j. We choose masses small enough that their total ≤1/4.

Given j≥0 and P_j already fixed, define
a_j=[Δ_j/((j+2)(1+Δ_j))]^{j+2} >0.
Since the factory terminates a.s. under P_j, choose a deterministic finite integer N_j≥1 with P_j(τ>N_j)≤a_j/2. This is possible independently of any expected-cost property, including when E τ is infinite. Set future contamination budget b_j=min(1,a_j/(2N_j))>0. For the next atom choose, for example,
p_{j+1}=2^{−(j+1)−2} min(1,b_0,…,b_j).
These positive numbers have total at most Σ_{i≥1}2^{-i-2}=1/4. For every already fixed j, the tail mass T_j:=Σ_{i>j}p_i is at most b_j, because every future p_i≤2^{-i-2} b_j. The recursive choices are legitimate: the current P_j uses only previously chosen p_i and atoms; N_j depends only on P_j and the fixed factory; future choices do not alter P_j.

Define one final law
P_*=(1−Σ_{i≥1}p_i)δ_{μ_0}+Σ_{i≥1}p_i δ_{w_i}.
Its support is nonnegative and
∫x dP_*=(1−Σp_i)μ_0+Σp_i[μ_0+(μ_i−μ_{i−1})/p_i]=μ_0+Σ(μ_i−μ_{i−1})=μ<∞.
The weights are allowed tiny and the atom values very large; the preceding identity proves finite mean and no additional moment assumption is needed. If atom values happen to coincide, interpret this construction using latent mixture indices; the law remains well defined.

For each j couple an iid sequence of P_* samples and a P_j sequence using independent identically distributed latent indices I_1,I_2,… with P(I_t=i)=p_i for i≥1 and remaining mass at i=0. P_* outputs w_i for i≥1, μ_0 for i=0. P_j outputs w_i only for i≤j and replaces every higher index by μ_0. Use the same auxiliary randomness for the two factory runs. Let τ_j be stopping index of the P_j run and Y_j its output; let Y_* be output on P_* input. Denote D_j the event that some latent index greater than j appears during the first τ_j samples of the P_j run. On D_j^c, the entire P_j stopping prefix, including auxiliary randomness, agrees with the P_* prefix, so the P_* run stops at exactly τ_j and its output equals Y_j. (Earlier stopping would contradict identical decisions at all earlier prefixes.) The event τ_j>N_j is measured in the P_j marginal. By the union bound for the independent latent indices,
Pr(D_j) ≤ P_j(τ>N_j)+Pr(∃ t≤N_j:I_t>j) ≤ a_j/2+N_j T_j ≤ a_j.
No optional stopping or independence between τ_j and the current sample is needed.

Using f-factory unbiasedness and nonnegativity,
Δ_j=E Y_*−E Y_j
   = E[(Y_*−Y_j)1_{D_j}] ≤ E[Y_*1_{D_j}].
Suppose there were a p>1 with E_{P_*}Y_*^p finite. Hölder implies
(E_{P_*}Y_*^p) ≥ Δ_j^p/(Pr(D_j))^{p−1} ≥ Δ_j^p/a_j^{p−1}.
The event D_j has positive probability because Δ_j>0, so the expression well-defined. For sufficiently large j one has 0<Δ_j≤1 and (j+2)(p−1)>p. Therefore
Δ_j^p/a_j^{p−1}
= Δ_j^{p−(j+2)(p−1)} [(j+2)(1+Δ_j)]^{(j+2)(p−1)}
≥ (j+2)^{(j+2)(p−1)} → ∞.
This contradicts finite p-th moment. The same single P_* construction was independent of the choice p, so its output has infinite moments for all p>1. This proves the stronger claim and (A)⇒(B).

The conceptual prior is rare contamination, used directly in Jacob–Thiery Lemma3.1 and more broadly in R. R. Bahadur and L. J. Savage, *The Nonexistence of Certain Statistical Procedures in Nonparametric Problems*, Annals of Mathematical Statistics 27 (1956), 1115–1122, DOI10.1214/aoms/1177728077. Our theorem is not their fixed-sample testing/confidence bound; the new diagonal uses final fixed integrable law, a.s.-finite sequential stopping under every finite-support approximant, and yields failure of every higher output moment at that same law.

## 4. Exponential moments via a positive residual with target-dependent accuracy schedule

Assume (B). If f≡0 or f is a positive constant, output that constant and take zero (or one unused) sample. For the remaining cases choose the polynomial baseline B(μ)=min(μ,1)^m and lower constant c as in (B) when f(0)=0. When f(0)>0, take B(μ)=1 with c=f(0)>0. In either case B continuous, nondecreasing, and f≥cB.

For each j≥1 define continuous lower approximant
h_j(u)=inf_{v≥0}(f(v)+j|u−v|),  f_j(u)=max(h_j(u),cB(u)).
As in standard infimal Lipschitz regularization, h_j≥0 finite, j-Lipschitz, index increasing, and h_j≤f. To see monotonicity in u, for u≤u′ replace any v by min(u,v); this decreases f and cannot increase |u−min(u,v)| relative to |u′−v|. For convergence at any u, a near minimizer v_j has |u−v_j|≤(f(u)+1/j)/j, hence v_j→u and lsc yields h_j(u)→f(u). Then f_j↑f, continuous monotone, cB≤f_j≤f.

For an input law of X, let
t_k=E min(X,k)/k, k≥1, and u_j=j t_j=E min(X,j).
For each finite j the feasible vectors (t_1,…,t_j) form a compact convex polytope K_j, the convex hull of the j+1 vectors from deterministic X=0,1,…,j (the truncated-coordinate curve is affine between consecutive integers and constant after j). Projection consistency holds. On all feasible vectors u_j≥u_{j−1}, and u_j positive iff u_1 positive. They converge monotonically to μ for every integrable law. Let r=B(u_1), fixed across all stages, and G_j=f_j(u_j), continuous on K_j. These satisfy G_j≥cr, monotonicity along projections, and if r=0 then u_j=0, f(0)=0, so G_j=0. The actual r has a baseline estimator R∈[0,1] with fixed sample count: either constant 1 or product of m independent coins of mean t_1, each implemented by fresh input X and uniform probability min(X,1). Therefore r is attainable exactly and the baseline is bounded by one.

**Key plateau consequence.** For any actual input law, G_j is eventually exactly F=f(μ). If μ=0, X=0 a.s., all u_j=0, and h_j(0)=f(0) by monotonicity; therefore G_j=F from the start. If μ>0, choose δ>0 with f(v)=F on [μ−δ,μ]. For all sufficiently large j one has u_j∈[μ−δ/2,μ]. If v≥μ−δ then f(v)≥F by monotonicity; if v<μ−δ then |u_j−v|≥δ/2 and j|u_j−v|≥F for all sufficiently large j, since F finite. Hence the infimum defining h_j(u_j) is at least F; choosing v=u_j makes it at most f(u_j)=F. Since f_j is between h_j and f, G_j=F. This exact eventual plateau is the essential improvement over merely pointwise convergence of G_j; there is no uniform index across all laws.

### 4.1. A target-dependent residual schedule

We need a very fast decreasing sequence of deterministic approximation budgets, which can be chosen before any Bernstein degrees or input law. Let q_j=2^{-j}. Define the finite deterministic positive envelope
M_j=1+c+2j f(j).
Set ε_0=1 and recursively choose
0<ε_j ≤ min(ε_{j−1}/2, 2^{−(j+1)} exp[−(j+1) M_{j+1}/q_{j+1}]).
These choices depend only on f, not the unknown law, the observed data, or future polynomial degrees.

Construct S_0=0 and positive tensor-Bernstein polynomials P_j so that S_j=S_{j−1}+rP_j increases and 0≤S_j≤(1−ε_j)G_j. Set δ_j=c(ε_{j−1}−ε_j)>0. For r>0 normalize residual
H_j=((1−ε_j)G_j−S_{j−1})/r ≥ δ_j
by induction, projection consistency and G_j≥G_{j−1}, G_j≥cr. It is continuous off r=0. Use a continuous cutoff θ_j(r), zero for r≤1/(2j), one for r≥1/j, affine between. Define
L_j=δ_j/2+θ_j(r)(H_j−δ_j/2)
when r>0, and δ_j/2 at r=0. It is continuous on compact K_j; at r>0, δ_j/2≤L_j≤H_j, with equality L_j=H_j for r≥1/j. Moreover L_j≤M_j on all K_j: whenever the cutoff possibly nonzero, r≥1/(2j) and S_{j−1}≥0, whence H_j≤G_j/r≤2j f(j), since u_j≤j and f is nondecreasing. The constant term δ_j/2≤c, so the convex interpolation never exceeds M_j. This envelope is fixed independently of residual coefficients and degrees, which is why the accuracy schedule is noncircular.

Project the stage cube continuously onto nonempty compact convex K_j by nearest point. The extended L_j remains in [δ_j/2,M_j]. Its tensor-product degree-n Bernstein polynomial equals expectation of L_j at projected independent binomial count fractions, hence converges uniformly by uniform continuity and uniform binomial variance. Choose finite degree n_j with error at most
e_j=min(δ_j/8, ε_j).
Subtract e_j from every Bernstein coefficient, obtaining P_j with all coefficients in [δ_j/2−e_j,M_j], strictly positive, and on K_j
L_j−2e_j≤P_j≤L_j.
Consequently 0≤S_j≤(1−ε_j)G_j, and when r=0 all these sums zero. For any actual law with r>0, eventually r≥1/j; thereafter
(1−ε_j)G_j−2r e_j≤S_j≤(1−ε_j)G_j.
This gives S_j→F since G_j eventually F, and all increments rP_j nonnegative. If r=0 then F=0 as noted and sum identically zero.

### 4.2. Nonnegative stage output and all exponential moments

At stage j generate the independent binomial coin blocks of means t_1,…,t_j using fresh samples and uniforms and output the selected Bernstein coefficient, multiply by independent baseline estimator R. Let W_j be the resulting stage output. It is between 0 and M_j pointwise because baseline≤1. Its expectation is rP_j=S_j−S_{j−1}; it uses finite deterministic sample count depending on n_j. This construction works for every input law, no dependence of degree or stage probability on the unknown law.

Choose J with probability q_j=2^{-j} and return Y=W_J/q_J, executing only stage J. Its sample count is finite almost surely and is selected independently of input draws. Expectation equals Σ_j E W_j=F by Tonelli, and Y nonnegative finite. This sampling probability differs intentionally from the cost-weighted distribution in the preceding mean-existence paper; we do **not** claim that expected sample count in this moment theorem is finite, since the approximation degrees may be huge.

Fix any actual input law. If r=0 then R=0 a.s. (being nonnegative of mean zero), so Y=0 a.s. and all moments trivial. Otherwise from the eventual exact plateau G_j=F and the lower residual approximation at j−1, for all sufficiently large j,
E W_j=S_j−S_{j−1}
≤F−[(1−ε_{j−1})F−2r e_{j−1}]
≤(F+2r) ε_{j−1}.
There is no assertion that the onset of this estimate is uniform over laws.

For any fixed λ>0 and 0≤w≤M_j, elementary integration gives
exp(λ w/q_j)−1 ≤ (λ w/q_j) exp(λ M_j/q_j).
Hence
E exp(λY)−1
=Σ_j q_j E[exp(λW_j/q_j)−1]
≤ λ Σ_j exp(λ M_j/q_j) E W_j.
The finitely many early terms each finite. For all sufficiently large j with j≥λ and j≥2, use the preceding expectation estimate and the chosen budget:
exp(λ M_j/q_j) E W_j
≤ (F+2r) exp(λ M_j/q_j) ε_{j−1}
≤ (F+2r) 2^{-j} exp[−(j−λ) M_j/q_j]
≤ (F+2r)2^{-j}.
The tail sum converges. Since λ was arbitrary, this single factory has every positive exponential moment finite at each admissible law. In particular every positive polynomial moment is finite. The same auxiliary uniform can generate independent stage and all coins, as original source permits. This proves (B)⇒(C), and (C)⇒(A) immediate. ∎

## 5. Examples and significance

For any nonconstant continuous nondecreasing f on the half-line, there is some μ>0 where f is not locally constant from the left. Otherwise the only changes could be right jumps, impossible under continuity. For completeness, if f continuous and left-locally constant on (0,∞), choose a<b with f(a)<f(b), and consider the earliest point where f attains an intermediate level; continuity makes it attain that level, but its left plateau would force attainment earlier. Thus such f must be constant. Hence every nonconstant continuous admissible target (including x, sqrt x, 1−exp(−x), exp x) lacks a universal pointwise-finite-variance factory over all nonnegative integrable laws. The stronger claim says that for each universal factory some single allowable law makes all moments>1 infinite, not merely that supremum variance over laws is unbounded. This applies even when f is bounded or when the algorithm has no time limit and fully adaptive stopping.

On the positive side, a target such as 1+1_{μ>1} is nondecreasing lsc, bounded below by one, and locally constant from the left at every μ>0 (including μ=1, whose value is the lower one). It has a universal factory with all positive exponential moments finite for each law, although it cannot have a globally bounded output because lower semicontinuity of both Y and a constant minus Y would force continuity of f. Another example with f(0)=0 is a dyadic staircase, equal to 2^k on each interval (2^k, 2^{k+1}], k over all integers. It obeys f(μ)≥μ/2 on μ>0, has the left-local plateau property, and extends lsc at zero; thus it admits the strong moment factory. These examples illustrate that the moment restriction does not simply force every admissible target to be constant. It singles out a class with eventual exact left plateaus, so input tail truncation encounters no asymptotic bias at a fixed law after finite stage.

The all-exponential-moment conclusion is pointwise in P: no assertion of uniform moment bound across input laws or across a neighborhood of mean parameters. It uses a predetermined stage probability distribution and an aggressive accuracy budget, so sample count finite a.s. but expected count may be infinite. The earlier mean-only theorem provides uniformly finite expected input count, with no variance control. The present result does not establish simultaneous finite expected count and finite second moment on the plateau class, or a practical computational-time bound; those are separate questions. It also does not cover signed estimators, whose cancellation could invalidate the necessity inequality.

## 6. Prior gate

Original Jacob–Thiery Definition2.1/2.2 and Section3.1/4.2 exact; the source explicitly discusses that variance may be a concern and that expected computational time need not be finite, but does not give this universal pointwise moment criterion. Classical rare contamination (Bahadur–Savage 1956 and Jacob–Thiery 2015) and positive-sum random truncation (original §3.1) credited. Our preceding positive Bernstein residual construction is reused with different stage weights and target-dependent tolerances; Paes Leme–Schneider's bounded continuous multiparameter Bernoulli-factory residual paradigm arXiv:2202.07216 is prior, not claimed as novelty. Their output is a bounded coin over bounded parameters, and does not establish this half-line heavy-tail moment classification.

Indexed searches December 25, 2026 for nonnegative unbiased factory finite variance universal law, Jacob Thiery factory finite moments and arbitrary nonnegative integrable inputs, and sequential unbiased estimators with finite variance across all finite-first-moment laws produced the original paper, classical nonparametric inference work and distinct bounded support/moment-assumption results, but no matching left-plateau criterion or single-law failure of every higher moment for smooth f. This is provisional, not proof of originality; a supplementary direct WRS gate returned zero title/summary matches for nonnegative unbiased factory finite variance universal heavy tail and Jacob Thiery factory finite moments left constant, and zero fulltext matches for Jacob Thiery factory finite moments. No formal proof or external peer review claimed.
