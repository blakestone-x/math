# Rare input retention yields an exact Gaussian–Poisson predictive-information crossover

Companion to *Exact Gaussian crossover of finite-window predictive information at input cancellation*, frozen SHA256 40d62d37b31775dc576f048b5ae4de8bc8f4527943deed558c54cae959dba09d. Hon Wai Lau arXiv:2612.47184v1 §VI explicitly proposes studying observers who keep all outputs but only some of the input settings, to determine whether observation-time savings survive. We analyze one concrete retention protocol, independent Bernoulli retention at each time, near regular interior output cancellation. This extends the baseline Gaussian law to a joint vanishing-retention/weak-signal regime, including recorded inputs that individually reveal the hidden phase. It is not a result about arbitrary adaptive recording schedules.

## 1. Model and two-parameter scaling law

Retain the binary permutation-update state process of the baseline: S_j∈{0,1}, output y∈A finite, S_(j+1)=S_j⊕f(y), with f fixed. At each step a fresh independent input x∈B (finite) and output y have joint probability

  q_(s,ε)(x,y)=μ_ε(x) P_ε(y|s,x)

given state s. More generally only the finite conditional joint law q is needed; conditional draws are independent of earlier randomness given the present state. Assume q_(s,ε)(x,y)→q_s(x,y) for all labels. The output marginal p_(s,ε)(y)=Σ_x q_(s,ε)(x,y) satisfies the baseline regular interior assumptions, with p common positive at cancellation, first-order difference εd(y), and J=Σ d(y)²/p(y)>0. The switching probability r=Σ_(f(y)=1)p(y)>0, allowing r=1. Use stationarity of the state, whose probabilities tend to 1/2 as before. No common support assumption on the *joint* input-output laws q_s is made.

Independently at each time, record the input with probability α_ε, otherwise omit it. The observer sees every output and the marker indicating which records retain an input. Thus the observable record Z_j is either (0,y) (missing input), or (1,x,y) (recorded input), with probabilities (1−α_ε)p_(s,ε)(y) and α_ε q_(s,ε)(x,y) given state s. Since y is always known, the state update remains a known permutation at every step.

Consider sequences ε→0, α_ε→0, integer L→∞ with

  L ε²→u≥0,    L α_ε→v≥0,

both limits finite. (The case u=v=0 also follows for bounded windows by continuity.) Let E_(ε,α)(L)=I(Z_(−L:0);Z_(0:L)) in bits.

Define a score mark J_* on the extended real line: draw s uniformly in {0,1}, then draw m=(x,y) with probability q_s(m). Set

  J_*= log[q_s(m)/q_(1−s)(m)] if q_(1−s)(m)>0,
  J_*= +∞ if q_(1−s)(m)=0.

A mark with q_s(m)=0 is never drawn. Let N_v be Poisson with mean v, and draw independent score marks J_1,…,J_(N_v) of this law. Let G_u independent be Normal(uJ/2,uJ), with G_0=0, and define

  Z_(u,v)=G_u+Σ_(l=1)^(N_v) J_l,

where any +∞ mark makes the sum +∞. Put h(z)=h₂(1/(1+exp(−z))) on R and h(+∞)=h(−∞)=0; this is the continuous bounded posterior entropy function in bits. Finally set

  B(u,v)=E h(Z_(u,v)).
 
**Theorem.** The exact predictive-information limit under the rare-retention scaling is

  E_(ε,α)(L) → 1−2B(u,v)+B(2u,2v).                      (1)

Equivalently it is 2F(u,v)−F(2u,2v) with F=1−B. For v=0 it reduces to the regular Gaussian crossover Ψ(Ju) of the baseline. For u=0 it is a pure Poisson-recorded-mark profile. In particular if the two cancellation joint laws q_0,q_1 have disjoint supports (each retained input-output pair identifies the present phase), then

  B(u,v)=e^(−v) B(u,0);
  E-limit = 1−2e^(−v) B(u,0)+e^(−2v) B(2u,0).           (2)

At exact cancellation u=0 in that case the profile is simply (1−e^(−v))². This is the probability that each half-window contains at least one perfectly informative retained input. The range v of order one corresponds to retaining an input only every order-L outputs on average. No general asymptotic equivalence to arbitrary information sampling is claimed.

## 2. Conditional log likelihood for mixed marks

Given the true initial phase s, each observed word determines the true state path and its opposite-hypothesis path; they are always complements because f(y) is independent of the marker and input. The true log likelihood ratio against the other initial phase is a sum of per-step log ratios with the factors α_ε and 1−α_ε canceling in each recorded or omitted label. For omitted inputs the increment is ℓ_s,ε(y)=log[p_(s,ε)(y)/p_(1−s,ε)(y)], and the conditional moment expansions (5) of the baseline hold uniformly. For recorded pairs m with both limiting state probabilities positive, the increment tends to the corresponding finite score log(q_s(m)/q_(1−s)(m)).

Partition the finite set of recorded labels for each actual state s into

  F_s={m:q_s(m)>0 and q_(1−s)(m)>0},
  K_s={m:q_s(m)>0 and q_(1−s)(m)=0},
  R_s={m:q_s(m)=0}.

On K_s the increment tends to +∞ (including the possibility it is exactly +∞ for small ε); since this set is finite the divergence is uniform over its labels when nonempty. The family R_s is negligible to the desired scaling: the probability that such a recorded label ever occurs in L steps is bounded by

  L α_ε max_s Σ_(m∈R_s) q_(s,ε)(m) → 0.               (3)

This follows by a conditional union bound even though states follow the observed outputs. If an actual observed label has zero opposite-hypothesis probability at any step then that opposite word likelihood is zero and the posterior is degenerate, with entropy zero. These cases require no artificial log convention beyond +∞ on a true positive-probability event.

For a fixed real ξ define the complex 2×2 transition matrix T_ε(ξ) with rows and columns indexed by the true hidden state, by

  T_ε(ξ)_(s,s') =
    Σ_(y:s⊕f(y)=s') (1−α_ε) p_(s,ε)(y) exp(iξ ℓ_(s,ε)(y))
    + Σ_(m=(x,y)∈F_s:s⊕f(y)=s') α_ε q_(s,ε)(m)
          exp(iξ log[q_(s,ε)(m)/q_(1−s,ε)(m)]).

This includes exactly words in which every retained label is in F_s at its actual state, omitting both K_s and R_s. Let A_ε be that event for the L-step word. For every fixed true initial state s, by path multiplication

  E_s[ exp(iξ Z_(ε,L)) 1_(A_ε)] = (T_ε(ξ)^L 1)_s,       (4)

where Z_(ε,L) is the log likelihood ratio and the right-hand side is the characteristic function of a subprobability measure on R. Every entry modulus is bounded by the corresponding true-state transition mass of the included labels. Thus the induced sup row-sum norm of T_ε(ξ) is at most one. This bound will handle the allowed periodic state dynamics as well.

The row sums admit the uniform expansion

  (T_ε(ξ)1)_s =
    1 + ε² D(ξ) + α_ε (φ_s(ξ)−1) + o(ε²+α_ε),          (5)

where

  D(ξ)=J(iξ−ξ²)/2,
  φ_s(ξ)=Σ_(m∈F_s) q_s(m) exp(iξ log[q_s(m)/q_(1−s)(m)]).

Indeed the omitted-input row characteristic is 1+ε² D(ξ)+o(ε²) by Taylor expansion of exp(iξ ℓ) and the uniform first/second moments and O(|ε|) increment bound of the baseline. Multiplying by 1−α_ε and adding the recorded finite-mark row sum proves (5): on F_s all limiting probabilities in the ratios are positive, so the finite sum converges termwise to φ_s. The product error α_ε ε² and all other remainders are o(ε²+α_ε).

## 3. Exact subprobability characteristic limit

As ε,α→0 the matrix T_ε(ξ) tends to P₀, the stochastic transition matrix of the state at cancellation,

  P₀=[[1−r,r],[r,1−r]],   r>0.

Its eigenvalue 1 is simple, with right eigenvector 1 and left stationary vector (1/2,1/2). Its other eigenvalue is 1−2r, which is distinct from 1 even when r=1. For fixed ξ, let λ_ε be the unique eigenvalue of T_ε near 1 for small ε, and let l_ε be a left eigenvector normalized by l_ε 1=1. Simplicity and finite-dimensional spectral continuity give λ_ε→1 and l_ε→(1/2,1/2). To obtain the leading expansion, multiply the row-sum expansion (5) by l_ε; the exact identity l_ε T_ε1=λ_ε and l_ε1=1 then give

  λ_ε = 1 + ε² D(ξ) + α_ε (φ̄(ξ)−1) + o(ε²+α_ε),

where φ̄=(φ_0+φ_1)/2. In particular an order-ε perturbation of the off-diagonal transition entries does not contribute an unaccounted first-order eigenvalue term: the row-sum expansion already controls the exact eigenvalue via l_ε.

Write Π_ε for the spectral projection on λ_ε. It converges to Π₀=1(1/2,1/2) since the eigenvalue is isolated. Therefore Π_ε1→1 and (I−Π_ε)1→0. For the complement contribution in T_ε^L1 we need no convergence of its other eigenvalue's Lth power: the uniform sup norm contraction implies

  ||T_ε^L(I−Π_ε)1||∞ ≤ ||(I−Π_ε)1||∞→0.

This explicitly handles deterministic alternation with limiting second eigenvalue −1. On the principal eigenspace T_ε^L Π_ε1=λ_ε^L Π_ε1, and the preceding expansion plus L(ε²+α_ε) bounded yield

  λ_ε^L → exp[u D(ξ)+v(φ̄(ξ)−1)],

because L(ε²+α_ε)²→0. Combining with (4) proves convergence of the subprobability characteristic functions, for either true initial state s, to the same expression.

This limiting function is precisely

  E[ exp(iξ Z_(u,v)) ; all its Poisson score marks are finite ].

The Gaussian factor gives exp[u D(ξ)]. The law of a single mark restricted to finite values has transform φ̄(ξ), by its explicit definition as a uniform current-phase average. Summing over the Poisson count of all marks gives exp[v(φ̄−1)], including the mass lost to +∞ marks. At ξ=0 the limit has mass exp(−vκ)>0, where κ is the probability of a +∞ mark (finite v). Thus normalizing the finite subprobability by its mass, ordinary Lévy continuity implies weak convergence of the normalized probability measures, and the masses converge as well. Equivalently, the subprobability measures themselves converge weakly against every bounded continuous test function on R. This derivation proves the Gaussian–compound-Poisson description at finite scales without assuming that the hidden states or rare marks are independently sampled along the finite process.

## 4. Perfectly revealing marks and convergence of posterior entropy

We now justify restoring all excluded words. The probability of any R_s mark tends to zero by (3), so its contribution to the bounded posterior entropy tends to zero. On the other excluded words, at least one K_s mark occurs and there are no R_s marks.

The sum of the omitted-input likelihood increments is tight, conditional on either true initial state: regard each as zero when an input was retained. Given the true past the conditional mean is (1−α_ε) times the baseline conditional mean, of order ε², and the conditional variance is O(ε²) uniformly in s (the probabilities of the flags are independent). Summing the drift is bounded because Lε² is bounded, and the martingale part has uniformly bounded second moment by the same variance bound. The total number of retained inputs is Binomial(L,α_ε), hence tight because its mean stays bounded. Increments from the finite recorded F_s marks are bounded uniformly for small ε, again because all their limiting ratios are positive. In contrast every K_s mark has an increment tending uniformly to +∞. If one is actually infinite then the entire opposite likelihood is zero and the posterior entropy is already zero. Otherwise, on words with at least one K_s and no R_s, the total likelihood ratio tends to +∞ in probability in the following precise sense: for each fixed real M, the probability of that event and total log ratio ≤M tends to zero. This follows from the minimal K_s score diverging and subtracting the tight omitted-input and finite-score contributions. If there are several K_s marks they are all positive for small ε and cannot undo the divergence.

At stationarity the log prior odds for either true initial state tend to zero. Hence on K_s-containing words outside the negligible R_s event, posterior entropy tends to zero in expectation (boundedness and the preceding divergence prove this). On the A_ε event, the finite subprobability convergence of §3 and the bounded continuous function h give convergence of expected posterior entropy to the finite-score expectation of h(Z_(u,v)). Inserting a uniformly vanishing prior log-odds term does not change the limit, since h is uniformly continuous on R (it extends continuously to the two endpoints at infinity). Combining the two types of words gives the rigorous one-window entropy limit

  H(S_0 | Z_(0:L)) → B(u,v).

Restoring the stationary prior mixture is harmless since this holds for both true initial states and the prior probabilities tend to 1/2.

## 5. Adjacent-window mutual information and interpretation

The proof of the baseline identity (3) applies without change to these marked records: conditional independence of past and future given S_0 holds with independent retention and fresh inputs, and the state update from each observed word remains an invertible permutation because its output component is always visible. Thus exactly

  E_(ε,α)(L)=H(S_0)−2H(S_0|Z_(0:L))+H(S_0|Z_(0:2L)).

Since H(S_0)→1 and doubling L doubles both limiting scales, §4 yields (1).

There is a useful direct information interpretation. Consider an auxiliary channel for a uniform hidden sign S∈{0,1}: one recorded mark consists of an independent uniform bit A∈{0,1} that is disclosed to the observer, and a label m drawn from q_(S⊕A). Conditional on the true S, its true log likelihood ratio has exactly the score law J_* defined in §1. Therefore F(u,v)=1−B(u,v) is the mutual information about S from two independent types of observations given S: a scalar Gaussian binary experiment of strength Ju, and a disclosed Poisson(v) number of independent observations of this auxiliary channel. This observation also shows the limit in (1) equals the mutual information between two independent copies of that joint experiment given the common sign. It lies in [0,1] and is nondecreasing as either information resource is increased, by Gaussian-channel degradation/independent-noise coupling and Poisson thinning, followed by data processing on the two windows. The proof of (1) did not assume this auxiliary channel model at finite ε; it emerges from the exact tilted transition analysis.

If the limiting q laws have disjoint supports, the score marks are all +∞, so the only entropy contribution comes from the event N_v=0, which has probability e^(-v). This proves (2). At u=0 the Gaussian ratio is zero and B(0,0)=1, giving the asserted squared expression.

This companion also covers no informative recorded marks (q_0=q_1), in which case the scores are zero and B(u,v)=B(u,0); and supports partly overlapping, where finite jumps coexist with perfect reveals. The theorem assumes finite scales u,v and does not claim a uniform approximation over arbitrary growing scale combinations, noninvertible updates, support-changing marginal output laws, or adaptive retention choices.

## 6. Prior scope

Lau arXiv:2612.47184v1 §VI suggests retaining only some settings; §IV–V and the appendices establish order-of-magnitude cancellation observation-time results and full-versus-no input records but do not derive this finite-scale rare-retention Gaussian–Poisson law. The baseline proves the exact no-retention limit. Classical finite-state Markov additive characteristic-matrix methods, Gaussian LAN and compound-Poisson limits are standard and credited as the mathematical tools; the specific partial-retention predictive-information profile and its support-changing recorded mark treatment are our scope. Targeted current/historical and broad WRS register searches for predictive information, cancellation, partial settings, rare information retention and Poisson likelihood limits found no matching exact theorem. Specialist priority review remains prudent.
