# Random principal-hook characters: stretched-exponential upper bound for actual nonvanishing by reversing many necessary rim-hook removals

Candidate companion to the PPV Conjecture 8.7 theorem, requiring independent verification. This bounds the actual nonzero event much more strongly than the exact first-hook noncore probability; it is not a new named conjecture count and does not provide a matching lower bound.

## 1. Source, prior, theorem

The source is Pak–Panova–Vallejo, *Kronecker products, characters, partitions, and the tensor square conjectures*, Adv. Math. 288 (2016), 702–731, DOI https://doi.org/10.1016/j.aim.2015.11.002 , §8.4 Conjecture 8.7, actual full text https://www.sciencedirect.com/science/article/pii/S0001870815004508 ; arXiv1304.0738v2. The conjecture asks whether χ^λ[μ̂]=0 with high probability, for independent uniform ordinary λ⊢n and uniform self-conjugate μ⊢n, μ̂ the diagonal principal-hook partition. The parent manuscript
Pak-Panova-Vallejo-Conjecture8-7-RandomSelfConjugate-PrincipalHookCharacters-Full-Vanishing-Sharp-TypeI-ExceptionalFraction-Han-HookMoments-Odd-Fermi-LLT-Review-20261228.md
(18049 bytes SHA256 e12eca169900ed9009a4cfe382977461fa37128bf98a28c79a75583c4713c60f)
proves this with exact first-hook exceptional probability ~(2π/√6)log n/√n. Here we prove a stronger bound on actual character nonvanishing by requiring many removals rather than one:

**Theorem.** There exists c>0 such that for all sufficiently large n,
P(χ^λ[μ̂]≠0) ≤ exp[−c n^(1/4)/√(log n)].

This strengthens the exact source conjecture. It does not settle the source's separate Open Problem 8.10 about unit character values for two ordinary partitions, nor yield an exact asymptotic for the actual nonzero probability or imply anything decisive about Kronecker positivity. The 2026 Peluse–Soundararajan source arXiv2603.28510v1 treats one-step core and related obstructions for two *ordinary* uniform partitions; classical Murnaghan–Nakayama, t-core/quotient and hook correspondences are credited. We use the source's own suggested continuation of successive rim-hook removals, but count their aggregate feasibility by a uniform reverse bound rather than analyzing their conditional distributions individually. Direct prior searches recorded in parent apply; a negative search is not definitive.

## 2. Uniform path enumeration by reversing addable rim hooks

For any ordinary partition ν and integer t≥1, let R_t^−(ν) count removable rim hooks of length t and R_t^+(ν) count valid addable rim hooks of length t (border strips whose addition yields another partition). They are respectively the bead-hole moves down or up by t on the usual t-runner abacus. Under the classical t-core/quotient bijection, each such move fixes the core and changes exactly one quotient partition by removing or adding one corner cell. An ordinary quotient diagram has one more addable outer corner than removable corner, including the empty diagram. Summing over the t runners proves the exact identity
R_t^+(ν)=t+R_t^−(ν)=t+H_t(ν),
where H_t counts hook cells of length exactly t. Further, the quotient sizes sum to (|ν|−|core_t(ν)|)/t, and the number of corners removable from each quotient is at most its size. Consequently for |ν|≤n
R_t^+(ν)≤t+n/t.                                     (1)
This bound holds for all integer t, including very large t and arbitrary core; it is not a probabilistic or a fixed-t approximation. It is the key mechanism.

For any prescribed ordered list t_1,...,t_r of positive integer cycle lengths totaling u≤n, let E(t_1,...,t_r) denote the event that a uniform ordinary λ⊢n admits a valid removal path in that order, with no restriction on the residual partition shape. Count all such λ by counting all paths backwards. There are p(n−u) possible endpoints (ordinary partitions of size n−u). From each, successively add t_r,...,t_1 in reverse order. Every intermediate size is at most n, so (1) bounds the number of choices at each stage. We get the deterministic counting inequality
P_λ(E(t_1,...,t_r))≤ [p(n−u)/p(n)]∏_{i=1}^r (t_i+n/t_i).     (2)
Different reverse paths reaching the same λ can only overcount. The use of noninteger n/t is a real-valued numerical upper bound for an integer count, which is sufficient. The empty residual case n−u=0 is included.

The classical Hardy–Ramanujan partition asymptotic yields a global uniform estimate with α=π/√(6n),
p(n−u)/p(n)≤C n exp(−α u)    (0≤u≤n).               (3)
Indeed p(j)≤C exp(π√(2j/3)) for all j≥0, p(n)≥c n^(−1) exp(π√(2n/3)), and √n−√(n−u)≥u/(2√n). In particular (2) is bounded by
C n ∏_{i=1}^r [(t_i+n/t_i)e^(−α t_i)].              (4)
No independence of intermediate partitions and no approximation for a large cumulative removed mass u is used.

Set
T_n=ceil[α^(−1){log(1/α)+log log(1/α)+K}],
with K a fixed sufficiently large numerical constant and n large. The function f(t)=(t+n/t)e^(−αt) is decreasing for t≥1/α: indeed (log(t+n/t))'=(1−n/t²)/(t+n/t)≤1/t≤α there. Since n=π²/(6α²), direct substitution gives
(T_n+n/T_n)e^(−α T_n)→e^(−K).
(The expression at the unrounded threshold has first term ratio [log(1/α)+log log(1/α)+K]/log(1/α), tending to one, and n/T_n contribution of order 1/log²(1/α); ceiling changes the scale by o(1).) Choose K, for example K=3, to make f(t)≤e^(−1) for all integer t≥T_n for all large n. It follows that for every deterministic ordered list of r cycle lengths ≥T_n with total ≤n,
P_λ(E(t_1,...,t_r))≤C n e^(−r).                     (5)

## 3. Random distinct-odd partition contains many such long cycles

The diagonal-hook bijection makes μ̂ a uniform distinct-odd partition of n. Use exactly the odd Bernoulli ensemble of the parent: independent X_j for positive odd j with P(X_j=1)=1/(1+e^(β j)), β=α/2, and total N=Σ j X_j. Conditional on N=n the selected odd parts are uniform μ̂. Parent §3 proves by a complete lattice Fourier local limit argument that
P(N=n)∼c_0 β^(3/2)
with positive c_0; only the polynomial lower bound is needed here. Let
M_n= Σ_{odd j≥T_n} X_j.
Its independent Bernoulli mean under the unconditioned ensemble is
a_n=Σ_{odd j≥T_n} (1+e^(βj))^(−1)
∼ e^(−β T_n)/(2β)
∼e^(−K/2) α^(−1/2)/√log(1/α).
This uses the geometric sum over odd indices and e^(−β T_n)→0, so the Bernoulli probabilities there are uniformly asymptotic to e^(−β j). Rounding to the next odd j changes a factor by e^(O(β)). In particular a_n is comparable to n^(1/4)/√log n and tends to infinity faster than log n.

Put r_n=floor(a_n/2). The Chernoff estimate for a sum of independent Bernoulli variables gives P(M_n<r_n)≤ exp(−a_n/8). It applies to the countably many variables by truncation or their finite total mean and the product exponential generating function. Conditioning on N=n gives
P_μ(number of μ̂ parts ≥T_n <r_n)
≤ P(M_n<r_n)/P(N=n)
≤ C β^(−3/2) e^(−a_n/8)
≤ e^(−c_1 a_n)                                     (6)
for some fixed c_1>0 and all sufficiently large n, because a_n≫log n. This step retains the actual random partition conditioning; it does not assert independent selected parts in the uniform fixed-size partition.

## 4. Apply Murnaghan–Nakayama in that order

Fix μ with at least r_n principal-hook parts ≥T_n, and choose the r_n largest parts in decreasing order, a deterministic ordered list once μ is fixed. Their sum u≤n. Murnaghan–Nakayama permits removing the cycles in this order: expanding χ^λ[μ̂] over signed rim-hook removals, a nonzero value necessarily has at least one feasible path of length r_n in these first cycles (indeed at least one complete path). Cancellation may create further zero values, but cannot yield a nonzero value when there is no feasible path. Thus by (5) and independence of λ, μ,
P_λ(χ^λ[μ̂]≠0 | μ)≤ C n e^(−r_n)
for every μ with the specified high-part count. The exceptional μ have probability bounded by (6). Hence
P(χ^λ[μ̂]≠0)
≤ e^(−c_1 a_n)+ C n e^(−floor(a_n/2))
≤ exp(−c_2 n^(1/4)/√log n)
for some c_2>0 and all sufficiently large n, as asserted.

## 5. Interpretation

The mechanism is different from just observing that one required rim hook is absent. A uniformly random partition of size n with specified long rim-hook lengths can be counted from the much smaller residual size, multiplying a deterministic addable-corner upper bound at each step. The Hardy–Ramanujan entropy loss from removing a length t is e^(−α t), which defeats its at-most t+n/t reverse branching once t exceeds the threshold log(1/α)+log log(1/α) in α units. A random distinct-odd column contains a stretched-polynomial number of such cycles with overwhelming probability. This yields the stretched-exponential bound for actual nonvanishing even though the first core test alone has polynomial exceptional probability. Exact type-I constant remains the parent theorem, which is not contradicted by this stronger actual-character upper bound.

Only the upper bound is claimed. No lower bound of the same stretched-exponential rate is shown, and no conclusion is drawn about ordinary-column vanishing or about the source's unrelated Saxl/Kronecker positivity problems.