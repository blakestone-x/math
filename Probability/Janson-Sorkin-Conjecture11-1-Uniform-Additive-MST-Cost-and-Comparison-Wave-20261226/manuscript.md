# Janson–Sorkin Conjecture 11.1: a uniform additive bound by two-choice allocation

Candidate complete result for independent audit, 26 December 2026. Primary: Svante Janson and Gregory B. Sorkin, *Successive minimum spanning trees*, arXiv:1906.01533v1, revised journal version Random Structures & Algorithms, DOI10.1002/rsa.21047; author PDF https://www2.math.uu.se/~svantejs/papers/sj342.pdf. Exact source Conjecture11.1 p42–43 states existence of constant barδ with Γ_k≤barΓ_k≤k²+barδ for every k≥1. Section3.3 Eq(3.18) defines comparison functions g_k, and Eq(3.19) gives Γ_k≤barΓ_k; Corollary3.2 Eq(3.11) proves k²≤Γ_k≤k²+k. Our Theorem A proves the precise Conjecture11.1 for a finite universal constant using the classical two-choice balanced-allocation exponential potential (credited). We make no new claim about the actual spanning-tree giant-component functions or the precise individual costs. The stronger suggested numerical bound barδ≤1 is not established here.

## 1. Statements and source definitions

Let γ_k be the limiting cost of the kth successive minimum spanning tree in the source, and Γ_k=Σ_{i=1}^k γ_i. Its deterministic comparison ODE is g_0(t)=1, g_k(0)=0 for k≥1 and

$$
g'_k(t)=\tfrac12(g_{k-1}(t)^2-g_k(t)^2).
$$

Define

$$
\bar\Gamma_k=\tfrac12\int_0^\infty t(1-g_k(t)^2)\,dt.
$$

The source establishes Γ_k≤barΓ_k. (Its arXiv text extraction may strip the overbar; the author PDF and displayed Eq3.19, Conj11.1 explicitly distinguish them.)

Theorem A. There is a universal finite constant C such that k²≤Γ_k≤barΓ_k≤k²+C for all k≥1. Thus γ_k=2k−1+O(1) uniformly, and Conjecture11.1 is true.

## 2. Recognizing the ODE as the fluid limit of two-choice allocation

Use time τ=t/2 and define q_k(τ)=g_k(2τ). Then
q'_k=q_{k−1}²−q_k², q_0≡1, q_k(0)=0. For finite n, start n bins empty and at each integer ball step m draw two bins independently uniformly with replacement and increment the less loaded one (any fixed tie convention). Write Q_k^n(m) for fraction of bins with load at least k. Then its increment is 1/n iff the minimum sampled load is k−1, of conditional probability (Q_{k−1}^n(m))²−(Q_k^n(m))². This is an exact identity including ties and repeated sampled bins. Thus for any finite K and finite horizon T, the step-time empirical vector Q^n(floor(nτ)), k≤K, converges uniformly in probability on [0,T] to q(τ). Proof: subtract conditional drift per step and define the compensated discrete martingale; each increment bounded by 1/n in absolute value, conditional quadratic variation through floor(nT)≤T/n. Doob L² makes its sup over the horizon o_P(1), jointly for finitely many k. The step function satisfies the integral drift system up to this martingale and O(1/n) discretization error, since each drift component bounded by1. On [0,1]^K the vector field q_{k−1}²−q_k² is Lipschitz (constant at most4 in max norm), and the first K equations form a closed triangular finite system (q_0 fixed). Gronwall yields the claimed convergence. Existence and uniqueness of the ODE follow from this finite system or directly scalar induction; all q_k∈[0,1], ordered decreasing in k and increasing in τ, by passage from empirical tails. At every fixed τ, q_k(τ)≤τ/k since total ball count floor(nτ), so q_k→0 as k→∞ and defines a probability law of an integer variable X(τ) with tails P(X(τ)≥k)=q_k(τ).

## 3. Uniform exponential moment from established balanced allocation theory

Kunal Talwar and Udi Wieder, *Balanced Allocations: A Simple Proof for the Heavily Loaded Case*, arXiv:1310.5367, Theorem2.1 p2, gives constants a>0,b<∞ independent of n and time such that expected sum of exp(a |centered load|) over n bins is at most bn. This theorem is explicitly credited to Peres–Talwar–Wieder, *The (1+β)-Choice Process and Weighted Balls-into-Bins*, SODA2010, Theorems2.1–2.2; direct original https://www.microsoft.com/en-us/research/wp-content/uploads/2010/01/YPeres.pdf. The latter bounds the expected sum of exp(±a centered load) uniformly over all ball counts by O(n), from empty. Unit weights satisfy its mgf assumptions. With pure two-choice probability β=1 the rank probabilities (i/n)²−((i−1)/n)², sorting from fullest to lightest, meet the required monotonic bias conditions (or directly use Talwar–Wieder's theorem for d=2). No claim of novelty for this result. For clarity, Talwar–Wieder's notation X^t sometimes describes t complete rounds of n balls; its Appendix A proves the potential bound in individual ball-step time as in PTW Theorem2.2, so this transfer works at all real fluid times.

Choose a uniformly sampled bin after m=floor(nτ) balls. Its centered-load exponential moment is bounded by b uniformly in n,m. For each fixed real τ≥0, the empirical tails converge in probability at all fixed integer levels by §2 and are bounded in [0,1]; therefore the unconditioned chosen-bin law converges weakly to X(τ): each point probability is the difference of two tails, and q_k(τ)→0 as k→∞. The centering m/n→τ. Passing first any bounded truncation of exp(a|load−m/n|) using convergence in distribution, then increasing the truncation by monotone convergence, gives

$$
\mathbb E e^{a|X(\tau)-\tau|}\le b
\qquad(\tau\ge0).
$$

For the truncated function continuity in the centering and discrete load is immediate; one may use min(R,exp(a|x−τ|)) and its bounded Lipschitz dependence on τ on any fixed truncation. This argument is for each τ, with the SAME constants independent of τ, so the resulting deterministic inequality holds universally. No joint n,T→∞ interchange is needed. It also implies E X(τ)=τ by uniform integrability of the finite sample loads at each fixed τ; alternatively telescope the fluid ODE over all k as in §5.

## 4. Exact comparison cost equals a hitting-time second moment

For each k≥1, q_k(τ) is continuous nondecreasing from q_k(0)=0 to 1 as τ→∞, the last fact from the uniform centered-load tail. Thus it is the CDF of a finite nonnegative random variable H_k (equivalently hitting time of level k in any monotone realization). Take two independent variables H_k,H'_k and Z_k=max(H_k,H'_k). Then P(Z_k≤τ)=q_k(τ)². The ODE telescopes:
d/dτ Σ_{i=1}^k q_i(τ)=1−q_k(τ)². Integrating from 0 to infinity, using each q_i→1, yields E Z_k=∫_0∞(1−q_k²)dτ=k exactly. Source time t=2τ gives

$$
\bar\Gamma_k
=\tfrac12\int_0^\infty t(1-g_k(t)^2)dt
=2\int_0^\infty \tau(1-q_k(\tau)^2)d\tau
=\mathbb E Z_k^2.
$$

Thus in original source time the maximum hitting time has mean 2k and its variance divided by four equals barΓ_k−k²; in τ time this is simply Var(Z_k).

For x≥0, P(Z_k>k+x)=1−q_k(k+x)²≤2P(X(k+x)<k)≤2b e^(−ax). For 0≤x≤k, P(Z_k≤k−x)=q_k(k−x)²≤q_k(k−x)≤b e^(−ax); for x>k it is zero. These inequalities follow by Markov from §3 (using a weak bound at x=0 is harmless). Hence
P(|Z_k−k|>x)≤3b e^(−ax), and
Var(Z_k)=E[(Z_k−k)²]≤∫_0∞ 2x·3b e^(−ax)dx=6b/a².
This proves the conjecture with C=6b/a² using the source's established comparison Γ_k≤barΓ_k and lower k²≤Γ_k. In particular subtracting adjacent values gives 2k−1−C≤γ_k≤2k−1+C, also at k=1 with Γ_0=0. The bound does not certify C≤1.


## Scope and priority
Direct primary author PDF verifies Conj11.1 and comparison barΓ notation, Eq3.18–3.19, and Corollary3.2. Repository exact source-ID search 1906.01533 returned no existing result at task start. Conventional current exact conjecture/author searches and two-choice linkage queries surfaced original source and standard allocation results but no exact proof; indexed aiXiv/TrueTuring queries no exact hit. Specialist priority remains provisional. Explicitly credit Peres–Talwar–Wieder 2010 and Talwar–Wieder 2013 Theorem2.1 for uniform centered exponential potential. The fluid transfer and hitting-time maximum variance identity are candidate contributions, not balanced allocation theory itself. No sharp C≤1, true-tree wave ρ, true γ_k asymptotic with vanishing remainder, or true σ_k increments is claimed. No Lean or independent human review.
