# Exact Gaussian crossover of finite-window predictive information at input cancellation

**Source and scope.** Hon Wai Lau, *Predictive Information Beyond Output Statistics*, arXiv:2612.47184v1 (29 December 2026), §V, Fig. 6 and Appendices E.3 and F.4, identifies binary two-state devices in which output-only predictive information jumps from zero to one bit at a regular interior input-cancellation point, while the observation length needed to reach a fixed target is of order the inverse square of the small probability difference. Appendix E.3 proves the order bound and compares numerical rescaled curves. We prove the exact limiting crossover function and its hitting-time constant for the class in which each output specifies the permutation of the two hidden states, with an arbitrary finite output alphabet and a regular interior cancellation. This is not a general theorem for all hidden-state processes or singular/boundary cancellation. The order result of Lau and classical likelihood/normal-approximation theory are credited.

## 1. A stationary binary phase device

Let S_j∈{0,1} denote an internal state at time j, and Y_j∈A a finite-alphabet output. Given S_j=s, the output has probability p_(s,ε)(y)>0, and the update is

  S_(j+1)=S_j⊕f(Y_j),    f:A→{0,1} fixed,

where ⊕ is addition modulo two. The conditional draws at each step use independent fresh randomness (in Lau's input-driven example p_(s,ε) is the result of averaging over fresh IID inputs). The update is thus a permutation for every output symbol. Use the unique stationary law of the internal two-state Markov chain and a two-sided stationary process. Assume regular interior cancellation:

  p_(0,0)(y)=p_(1,0)(y)=p(y)>0,
  p_(1,ε)(y)−p_(0,ε)(y)=ε d(y)+o(ε),
  p_(s,ε)(y)=p(y)+O(ε),    ε→0,

with d not identically zero; finite alphabet makes all expansions uniform. Since each p is a probability law, Σ_y d(y)=0. Assume at least one f(y)=1, so the switching probability r=Σ_(f(y)=1) p(y)>0. We allow r=1, including deterministic phase alternation (Lau's g5061 example).

The stationary probabilities satisfy π_(s,ε)=r_(1−s,ε)/(r_(0,ε)+r_(1,ε)), r_(s,ε)=Σ_(f(y)=1)p_(s,ε)(y). Both tend to 1/2. If r=1, the two-state chain is periodic but stationary with π=uniform; no mixing of initial phases is required. Define

  J=Σ_y d(y)²/p(y)>0.

Use natural logarithms for likelihood ratios and base-2 logarithms for information quantities. Let

  E_ε(L)=I(Y_(−L:0);Y_(0:L))

be mutual information of the two length-L records adjacent to the boundary at 0, using the half-open indexing convention Y_(a:b)=(Y_a,…,Y_(b−1)).

For u≥0 define the scalar Gaussian binary information function

  F(u)=1−E h₂(1/(1+exp(−Z_u))),
  Z_u∼Normal(u/2,u),

where h₂(p)=−p log₂p−(1−p)log₂(1−p) with its continuous endpoint values, and Z_0=0. Equivalently F(u) is the mutual information of a uniform binary sign S∈{−1,+1} observed through √u S/2+G with independent standard normal G. Under the true sign the log likelihood ratio has distribution Z_u; this proves the equivalence (posterior entropy is symmetric under negating the log odds).

**Theorem.** Along any ε→0 and integers L=L(ε) with Lε²→t∈[0,∞), we have

  E_ε(L) → Ψ(Jt),   Ψ(u)=2F(u)−F(2u).                      (1)

The function Ψ is continuous, strictly increasing from 0 toward 1 (never equal to 1 at finite u). In particular, writing L_e(ε)=min{L≥0:E_ε(L)≥e} for fixed 0<e<1, this minimum exists for all sufficiently small nonzero ε and

  ε² L_e(ε) → Ψ^(-1)(e)/J.                                (2)

At exact cancellation ε=0, E_0(L)=0 for every L. At nonzero ε sufficiently small, its infinite-window limit is H₂(π_ε), not necessarily exactly one bit when the stationary law is not uniform. The finite-window profile (1) resolves the regular local crossover independently of this slight stationary imbalance.

## 2. Exact information identity from permutation updates

For any L let b_ε(L)=H(S_0|Y_(0:L)). We claim

  E_ε(L)=H(S_0)−2b_ε(L)+b_ε(2L).                         (3)

First, the past record P_L=Y_(−L:0) and the future record F_L=Y_(0:L) are conditionally independent given S_0: future transitions/emissions use fresh independent randomness and depend on the past only through the boundary state. The chain rule therefore gives

  I(P_L;F_L)=H(S_0)−H(S_0|P_L)−H(S_0|F_L)+H(S_0|P_L,F_L).

For each fixed past word, the update maps S_(−L) bijectively to S_0: the accumulated xor of f's is known from that word. Conditional entropy is invariant under this known permutation, so H(S_0|P_L)=H(S_(−L)|P_L)=b_ε(L), the latter by stationarity. For the full length-2L word the same relabeling gives H(S_0|P_L,F_L)=H(S_(−L)|Y_(−L:L))=b_ε(2L). This proves (3) exactly, without requiring the output process to be time reversible or the initial distribution to be exactly uniform. The identity fails in this form for arbitrary noninvertible updates.

At cancellation, given either initial phase, every output word has probability Π p(y_j) because the output law is independent of the state. Thus each record and S_0 have zero mutual information and (3) yields E_0(L)=0.

## 3. Conditional true log likelihood and its local normal limit

Fix initial state s∈{0,1}, for the moment not averaging over the stationary prior. A word y_0,…,y_(L−1) determines its hidden path from each of the two possible initial states. Since each update is a permutation, the two paths remain complements at every step. Hence the true-hypothesis log likelihood ratio against the opposite initial state is

  Z_(ε,L)=Σ_(j=0)^(L−1) ℓ_ε(S_j,Y_j),
  ℓ_ε(s,y)=log[p_(s,ε)(y)/p_(1−s,ε)(y)],                (4)

where S_j is the actual path from the true initial state. Let ℱ_j denote the record through time j−1 together with the true initial state; S_j is ℱ_j-measurable. The conditional law of Y_j given ℱ_j is p_(S_j,ε).

The elementary expansions of the two discrete likelihoods give, uniformly for s=0,1,

  E_s ℓ_ε(s,Y) = ε² J/2+o(ε²),
  E_s [ℓ_ε(s,Y)²] = ε² J+o(ε²),
  max_y |ℓ_ε(s,y)|=O(|ε|).                               (5)

For completeness, let q=p_(1−s,ε), Δ=p_(s,ε)−q, and expand log(1+Δ/q). Since the limiting p(y) is strictly positive uniformly over the finite alphabet, all denominators remain bounded away from zero, Δ=O(ε), and Σ_y Δ=0. Multiplying by q+Δ and summing gives (1/2)Σ_y Δ²/q+O(ε³)=ε²J/2+o(ε²), because Δ/ε tends to d or −d depending on s. Squaring gives the second identity similarly. The conditional variance therefore also equals ε²J+o(ε²).

Let M_(ε,L)=Σ_j [ℓ_ε(S_j,Y_j)−E(ℓ_ε(S_j,Y_j)|ℱ_j)]. This is a martingale sum with bounded increments tending uniformly to zero. Its conditional quadratic variance converges to Jt along Lε²→t, deterministically in the sense of a uniform bound between the sums of the two state variance extrema. The conditional drift of (4) likewise converges to Jt/2 uniformly over all paths. The triangular martingale central limit theorem (bounded increments give the conditional Lindeberg condition) gives, conditional on either initial state,

  Z_(ε,L) ⇒ Normal(Jt/2,Jt).                               (6)

For t=0 one may instead use the conditional variance bound and Chebyshev directly, whether L diverges or not, to get convergence in probability to zero. This proof does not require stationarity or ergodicity of the conditional path and remains valid for deterministic switching. Classical local asymptotic normality and martingale CLT methods are not claimed new; the special two-phase invertibility makes the limiting variance explicit and identical under both hypotheses.

Now restore the stationary prior. The posterior log odds favoring the true initial state after observing the word equals Z_(ε,L)+log[π_(s,ε)/π_(1−s,ε)]. The prior term tends to zero uniformly in s. The posterior entropy as a function of these log odds is the bounded continuous function z↦h₂(1/(1+exp(−z))), whose value is independent of which label is the true state. Taking the expectation over both possible true initial states (6) yields

  b_ε(L) → 1−F(Jt).

The same reasoning for 2L gives b_ε(2L)→1−F(2Jt). Also H(S_0)=h₂(π_(0,ε))→1. Substitution in (3) proves (1). In particular we use a bounded posterior entropy, not an unjustified limit of an unbounded log-likelihood function.

## 4. The exact observation-length constant

The Gaussian representation of F proves that it is continuous with F(0)=0, tends to one as u→∞ by the vanishing binary decoding error, and is strictly increasing and strictly concave on finite u≥0. For a precise standard justification, the I–MMSE identity of Guo, Shamai and Verdú (IEEE Trans. Inf. Theory 51 (2005), 1261–1282, arXiv:cs/0412108, Theorem 1 in natural information units) gives

  F'(u)= [1/(8 ln 2)] mmse(S | √u S/2+G),

where S is a uniform sign of variance one. For finite u the posterior mean-square error is strictly positive, since Gaussian likelihoods are everywhere positive and the posterior assigns both signs positive probability. It decreases strictly with u: observing an additional independent Gaussian signal of positive signal-to-noise ratio produces a nonconstant posterior mean update for a nondegenerate binary posterior; the conditional variance decomposition gives a strictly positive reduction in expected squared error. The combined experiment is equivalent to one Gaussian channel with the sum signal-to-noise ratio (orthogonally rotate the two Gaussian observations). Thus F'>0 and F' strictly decreases. Consequently for u>0,

  Ψ'(u)=2F'(u)−2F'(2u)>0.

We also have Ψ(0)=0 and Ψ(u)→1 as u→∞. Hence Ψ maps [0,∞) continuously and strictly increasingly onto [0,1), giving a unique inverse value for every e∈(0,1).

For fixed ε, E_ε(L) is nondecreasing in L by nested windows and data processing. Fix e and choose u_-<Ψ^(-1)(e)<u_+ positive (with u_- allowed arbitrarily close to the root). Apply (1) to L_±=floor(u_±/(J ε²)): for small nonzero ε, E_ε(L_-)<e<E_ε(L_+). This establishes existence and brackets L_e between those lengths. Letting u_± tend to the inverse value proves (2).

To verify the infinite-window statement, for any sufficiently small nonzero ε, the two conditional output laws differ because d is not identically zero. In (4), for this fixed ε, the two conditional expected log increments are the two strictly positive KL divergences. Their minimum is strictly positive. Bounded martingale increments give M_(ε,L)/L→0 in probability, so Z_(ε,L)→+∞ in probability conditional on either true initial state. The posterior entropy is bounded and tends to zero, so b_ε(L)→0. Formula (3) gives E_ε(∞)=H(S_0). This is consistent with the exact cancellation E_0=0 and the stationary probabilities tending to uniform from either side.

## 5. Source relation and a numerical illustration of the constant

The source's g5061 alternates the hidden state every step and has two output probabilities separated near input cancellation. It is precisely the deterministic-switching subcase f(y)≡1; the other source binary devices selected in Appendix F.4 satisfy that the output specifies whether the state switches. Where their two marginal output laws are strictly positive at cancellation, have a first-order difference, and have positive switching probability, the theorem applies. For a binary output with cancellation probability p(1)=p∈(0,1) and slope difference d(1)=d, one has J=d²/[p(1−p)]. If ε itself denotes the small difference rather than a change in input parameter, take d=1.

For instance, the inverse target Ψ^(-1)(0.9) is a single universal positive numeric constant, obtainable by one-dimensional Gaussian quadrature and root-finding; the accompanying diagnostic evaluates it. This turns the source's Θ(ε^(-2)) and numerical collapse into an explicit asymptotic profile and coefficient, retaining the same perturbative interpretation and stationary process. It does not assert that every arbitrary source graph has a regular interior cancellation.

## 6. Prior scope

Lau arXiv:2612.47184v1 §IV–V and Appendices E.3/F.4 give the order result and numerical scaling collapse for output cancellation; classical LAN for HMMs (Bickel–Ritov 1996 and subsequent work), martingale central limit theory, and the Guo–Shamai–Verdú I–MMSE identity are antecedents. The present result is the exact two-window information identity and explicit regular local Gaussian crossover/hitting-time constant for binary permutation updates, not a new central limit theorem. The exact source ID was absent in the user's repository before investment; the expanded WRS title/register and targeted recent/historical searches for predictive information, input cancellation and observation-time scaling gave no exact crossover match. This is not a general HMM LAN theorem and excludes support-changing marginal output laws, noninvertible updates and multi-state models.
