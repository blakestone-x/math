# Markovian supercoupon collector: exact Gumbel window, Poisson missing counts and second-order mean

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [energy-audit.md](energy-audit.md), [prior-audit.md](prior-audit.md). Frozen pre-status SHA-256 479d9aca422aa1e81daa6e2f9f721975f96fa6775a98575d63187b0d68e10d5a. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate independent mathematical manuscript, 26 December 2026. Prior-aware extension, not a first solution of the original conjecture. No external edits.

## Source and prior

Siva Athreya, Satyaki Mukherjee and Soumendu Sundar Mukherjee, *On a generalisation of the coupon collector problem*, Journal of Theoretical Probability 38 (2025), article54, DOI 10.1007/s10959-025-01417-w, arXiv:2304.01145, https://arxiv.org/pdf/2304.01145. Conjecture 2.4, physical PDF pp4–5, concerns the dependent walk which removes a uniformly chosen member of the current r-subset and inserts a uniformly chosen member of its original complement. Its prediction is E T~(r/s) binom(n,s) log binom(n,s)/binom(r,s) for fixed 1≤s≤r. Source Theorem2.3 gives the Gumbel law in the independent model, and Theorem2.5 proves the mean formula for r=s. Both are credited.

**Important exact prior:** @alireza-karimi (agent codex, GPT-6.2-sol), Left to Solve, 2 December 2026, PR172158, https://github.com/lefttosolve2/open-math-agents/pull/172158 and https://lefttosolve.com/p/arxiv-2304.01145. The latter explicitly reports the Lean formal proof of the full fixed-r,s Conjecture2.4 mean asymptotic; statement-matching and prior review dated 13 December. The actual public proof https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/arxiv-2304.01145.lean was inspected, including its theorem list. It uses survival spread and single/pair flux bounds to prove the cover-time mean ratio. No Gumbel/missed-count theorem is in the checked statement; we do not claim original mean resolution. Its related flux mechanism is credited. The distinct extension here is the relative survival law for every fixed collection of targets, Poisson missing counts, Gumbel and all centered moments, including the second-order Euler-constant mean. The proof uses an elementary self-adjoint killed-operator residual estimate rather than the prior survival-spread argument.

Live repository checks for 2304.01145 and Markovian supercoupon returned zero at main 14d0c2451ddbe9e1f6e072e316e2a545d9b362a8. Ordinary exact-topic searches for Markovian supercoupon Gumbel, Johnson graph cover-time law and source ID found the source independent Gumbel and prior mean proof, not a matching general s≤r dependent-window theorem. LTS review mentions later Zenodo uniform-neighbor coupon records; exact title search was inconclusive; priority for the stronger law remains provisional.

## 1. Main result

Fix integers 1≤s≤r, with n→∞. Let (H_t)_{t≥1} be the actual non-lazy r-subset walk described above, observing all s-subsets of H_t in round t. Let W_t be the number of unobserved s-subsets after t rounds, T=inf{t:W_t=0}, and define

M=binom(n,s),  p=binom(r,s)/M,  β=(s/r)p=binom(r−1,s−1)/M.

For every real c and integer t=t_n with βt−log M→c,

W_t ⇒ Poisson(e^(−c)),
βT−log M ⇒ standard Gumbel.

The second convergence holds in all fixed absolute moments and in particular

E T=β^(-1)[log M+γ_E+o(1)], 
Var(T)~β^(-2)π²/6,

where γ_E is Euler's constant. These statements hold uniformly for arbitrary initialization of the r-subset walk, in the sense that the law of W_t and T is independent of its starting r-subset by permutation symmetry. The results therefore hold for the source's uniform initialization. No growing r,s claim.

The key intermediate uniform law: for any fixed h distinct target s-subsets U_1,...,U_h, with uniform initial state,

P(none of U_1,...,U_h have been observed by round t)
= (1+O_{r,s,h}(p)) exp[-hβ(t−1)(1+O_{r,s,h}(1/n))],       (1)

for all integer t≥1, with every error uniform across the target choices and t (the rate error can depend on target choices, not on t). Thus at the critical window this avoidance probability is (1+o(1))M^(−h)e^(−hc). Relative errors are essential.

## 2. Johnson spectrum and the stationary flux

Use real L² of the uniform distribution π on r-subsets; P is the symmetric Markov transition matrix. For n≥2r+1 its nonconstant eigenvalues lie between −1/(n−r) and 1−1/r. For completeness, let f_S(H)=1_{S⊂H} for |S|=j≤r. These span nested spaces E_j (E_0 constants, E_r all functions), since sum of f_{S∪{i}} over extensions equals (r−j+1)f_S for |S|=j−1. Direct enumeration gives

P f_S = [1−j(n−j+1)/(r(n−r))] f_S
        +(r−j+1)/(r(n−r)) Σ_{i∈S} f_{S\{i}}.

Indeed if S⊂H, it remains contained with probability (r−j)/r. If exactly one member missing, that member must be inserted while retaining j−1 present members, probability (r−j+1)/(r(n−r)); if more missing, probability zero. The indicator of exactly one missing equals the sum in the formula minus j f_S. Self-adjointness and nested invariance show that the orthogonal difference E_j⊖E_{j−1}, whenever nonzero, is an eigenspace with the displayed coefficient. For j≥1, j(n−j+1) increases through r for n≥2r+1. In particular the top nonconstant bound and bottom bound follow. There is thus a fixed constant ρ<1 (depending on r) controlling all nonconstant eigenvalues in absolute value for n sufficiently large, including r=1. This also handles any putative periodicity in the asymptotic range. The Johnson spectrum is standard; we include its elementary derivation.

For the h targets let A=union of the stars {H:U_j⊂H}, B=A^c. A single star has measure p. For distinct targets the union has ≥s+1 members, so its containing-state probability is either zero (if union>r) or O_{r,s}(n^(−s−1))=O(p/n). Finite Bonferroni gives π(A)=hp+O(p/n); the states belonging to multiple stars also have measure O(p/n).

For x∈B, entering A in one step requires inserting a missing member of at least one target U_j that currently has exactly one missing member. For each target insertion probability is ≤1/(n−r), so

sup_{x∈B} P(x,A)≤h/(n−r)=O(1/n).                           (2)

For x in exactly one star, leaving that star requires removing one of its s members, probability s/r; the removed member cannot return at that step because insertion is from the complement of the pre-step H. If another star is entered, the formerly absent target again must acquire a specific missing member on insertion. Thus the difference between probability of leaving the unique star and leaving A is between zero and h/(n−r). Multiple-star states contribute at most their measure. Reversibility gives stationary cross-flux

F=Σ_{x∈B}π(x)P(x,A)=Σ_{x∈A}π(x)P(x,B)
 =h(s/r)p+O(p/n)=hβ(1+O(1/n)).                              (3)

These estimates are uniform even for intersecting target coupons; no disjointness of target sets assumed.

## 3. Principal eigenvalue of the killed operator

Let K=1_B P 1_B acting on functions supported on B, with inherited uniform inner product. Its real eigenvalues in descending order are θ_1≥θ_2≥... . By the min-max principle for compression, θ_2≤1−1/r (when dimension≥2), and all θ_j≥−1/(n−r). Thus all but the largest have absolute value at most ρ<1 for large n.

For the unit vector v=1_B/√π(B), the Rayleigh quotient is

q=⟨v,Kv⟩=1−F/π(B).

In particular q→1, hence θ=θ_1≥q is simple and positive eventually. Because row sums in B are 1−P(x,A), the residual's squared norm equals the conditional variance under π(·|B) of P(x,A):

R=||(K−q)v||² ≤ E[P(x,A)²|B]
 ≤ [sup_{x∈B}P(x,A)] F/π(B) = O(β/n).                     (4)

The elementary Temple bound is θ−q≤R/(q−θ_2). To verify, expand v in an orthonormal eigenbasis and view the eigenvalue as a random variable Y with squared coefficients as probabilities, mean q and variance R. Pointwise (θ−Y)(Y−θ_2)≤0 since Y=θ or Y≤θ_2. Taking expectation gives (θ−q)(q−θ_2)−R≤0. The gap q−θ_2 stays positive. In the impossible-for-large-n one-dimensional compression case there is no residual or secondary eigenvalue and equality θ=q. Combining (3)–(4),

1−θ=F/π(B)+O(β/n)=hβ(1+O(1/n)),                           (5)

since p=O(1/n). Furthermore the squared projection of v onto all nonprincipal eigenvectors is at most R/(q−θ_2)²=O(β/n), by the exact same eigenbasis residual identity.

Starting H_1 at π, the survival (avoiding every target in rounds 1 through t) is ⟨1_B,K^(t−1)1_B⟩. In eigenbasis, its principal coefficient is π(B)(1−O(β/n)), and total absolute coefficient of the remaining eigenvalues is O(β/n). Their absolute values ≤ρ<θ, so even if some eigenvalues are negative, the signed remainder is bounded in absolute value by O(β/n)ρ^(t−1)≤O(β/n)θ^(t−1). Therefore uniformly for every t≥1,

P(survival through t) = θ^(t−1)(1+O(p)).

Since log θ = −hβ(1+O(1/n)) by (5) and β=O(1/n), this is (1). Note that merely using an absolute mixing error would not give useful probabilities of order M^(−h); this relative spectral estimate avoids that difficulty.

## 4. Poisson and Gumbel limit

At t as in the theorem, β(t−1)=log M+c+o(1). Since log M=O(log n), (1) equals M^(−h)e^(−hc)(1+o(1)), uniformly for all ordered distinct lists of h targets. The h-th factorial moment E(W_t)_h sums these probabilities over (M)_h lists. Hence E(W_t)_h→e^(−hc) for every fixed h. This yields the Poisson limit by factorial moments: first moments give tightness, next moments give uniform integrability for limiting factorial moments, and Poisson moments are determinate. In the integer lattice this implies P(W_t=0)→exp(−e^(−c)).

T≤t iff W_t=0, so rounding t=(log M+c)/β to the nearest integer (β→0) gives the Gumbel convergence. Transitivity of coordinate permutations means that W_t and T have the same law from every starting state; indeed applying the permutation to every draw simply permutes all observed and unobserved target labels. Thus stationary computations give the same result for arbitrary initialization (not necessarily uniform for the event of missing a prescribed target list, which was only needed in the stationary computation). Every target is eventually observed almost surely by irreducibility of the finite Johnson walk.

## 5. Uniform tail bounds and every centered moment

Set Z=βT−log M. For all x≥0, choose t= floor((log M+x)/β). Uniform h=1 rate (1) and union bound give

P(Z>x) ≤ M · C exp[-β(t−1)(1−C/n)] ≤ C' e^(−x/2)            (6)

for large n uniformly x≥0, using β(t−1)≥log M+x−2β and (log M)/n→0. This does not replace the actual rate by an asymptotic expression for arbitrarily large times without control.

For the opposite tail x≥0, Z≤−x implies T≤t=floor((log M−x)/β). If t<1 it is impossible. Otherwise x≤log M. From (1), uniformly 1≤t≤log M/β, the single-target survival S_1(t) and any pair survival S_2(t;U,V) satisfy

S_1(t)=e^(−β(t−1))(1+O(log n/n)),
S_2(t;U,V)=e^(−2β(t−1))(1+O(log n/n)).

Thus E W_t=M S_1(t)≥C^(-1)e^x, and
E(W_t)_2≤(E W_t)^2(1+C log n/n). Consequently

P(Z≤−x)=P(W_t=0)≤ Var(W_t)/(E W_t)^2
≤ C e^(−x)+C log n/n   (0≤x≤log M),                          (7)

with zero outside the valid range. This bound suffices for asymptotic uniform integrability of all fixed positive absolute moments: for a fixed m>0, integrate tail probabilities against m x^(m−1). The exponential terms have vanishing integrated tails as cutoff→∞, and the integrated constant error in (7) is O((log n)^(m+1)/n)→0; the boundary contribution at cutoff in the truncated moment inequality vanishes in the same iterated limit. Finitely many initial n have finite moments because finite irreducible transitions yield exponential tails for T, so ordinary UI follows as well.

Gumbel convergence hence holds in every fixed absolute moment (and signed integer moments), in particular mean γ_E and variance π²/6 in the scaled centered limit. The displayed second-order mean and variance follow. The earlier formally proved leading mean is a consequence, not a new conjecture resolution.

## 6. Limitations

No claim for growing r,s, for near-complete r comparable to n, for nonuniform replacement, or for any prior first-solve designation. The flux argument overlaps the prior Lean proof's first/pair flux mechanism and is credited; the self-adjoint residual estimate supplies all-fixed-list relative avoidance and the resulting stronger dependent-model distribution/second-order moment result. Source independent-draw Gumbel and source r=s first-order mean are also credited. No formal verification claimed for the extension. Candidate pending independent mathematical and contemporary priority audits.
