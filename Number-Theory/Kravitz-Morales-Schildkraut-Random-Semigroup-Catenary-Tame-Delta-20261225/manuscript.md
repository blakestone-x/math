# Catenary and tame degrees of Erdős–Rényi random numerical semigroups: sharp typical, expectation and tail orders

**Mathematically passed two independent internal reviews: answer to two of the three invariants in Kravitz–Morales–Schildkraut §4 question (3), plus the maximum Delta value.** Original exact mathematical proof was frozen at SHA256 2ebf901bbce5eeedae5ee3c17242ba60b47e09d620da323df2e36eba0a324ef0 (19,890 UTF-8 bytes); the mathematics is unchanged. Not externally refereed or machine-formal. We do not claim to determine the cardinality of the Delta set, the exact limiting distributions, or to reprove the source's Frobenius/genus/embedding-dimension theorem.

## 1. Setup and result

Let p∈(0,1) and let A⊆positive integers be the random set obtained by independent density-p Bernoulli selection. The additive monoid S=⟨A⟩ includes 0 and is almost surely a numerical semigroup (some pair of consecutive positive integers is selected almost surely, giving cofiniteness). Let
```
m=min(A)              (multiplicity of S),
L=log(1/p).
```
Write c(S) and t(S) for the ordinary catenary and tame degrees with respect to the unique minimal generating set (atoms) of S, as defined in §2. Let D(S)=max Δ(S), taking D(S)=0 if its Delta set is empty. Let F(S) be the Frobenius number, with F(N_0)=−1.

**Theorem.** There are absolute positive constants a,b such that as p↓0,
```
P( a p^(-1)L² ≤ m c(S) ≤ m t(S) ≤ b p^(-1)L² ) →1.
```
Both c(S) and t(S), and also D(S), have sharp typical order L² in the following precise sense: the normalized variables X/L² for X∈{c,t,D} are tight, and bounded away from zero in probability. That is, for each η>0 there are positive a_η,b_η such that for all sufficiently small p,
```
P(a_η L² ≤ X ≤ b_η L²) ≥1−η.
```
Moreover there are absolute constants a',b',d>0 such that uniformly for real x with
```
1 ≤ x ≤ d p^(-1/4),
```
each of the three variables satisfies
```
a'/x ≤ P(X > x L²) ≤ b'/x.
```
Finally their expected sizes have a different, sharp order:
```
E c(S) ≍ E t(S) ≍ E D(S) ≍ L³.
```
All these assertions concern the exact Bernoulli-generator model in the source, not the distinct uniform fixed-genus model. The polynomial tail window above is sufficient for the sharp expectation result; no assertion is made that its upper endpoint is optimal or that the tail is of order 1/x at all scales.

These results answer the qualitative typical-behavior question for catenary and tame degrees with matching orders and a broad quantitative tail window. The additional maximum Delta result is not the cardinality |Δ(S)| asked alongside them in the source; that part remains unaddressed. In particular the result establishes nonconcentration on any fixed finite constant multiple of L²: for every fixed sufficiently large x the normalized tail is uniformly bounded below by a positive constant (of order 1/x).

## 2. Deterministic factorization bounds

For a numerical semigroup S with minimal generators n_1=m<n_2<...<n_e=M (when S=N_0, just m=M=1), a factorization z∈N_0^e has value v(z)=Σ_i z_i n_i and length |z|=Σ_i z_i. For two factorizations of the same element, z∧w is their coordinatewise minimum and their usual distance is
```
d(z,w)=max(|z−z∧w|,|w−z∧w|).
```
The catenary degree c(S) is the least bound k such that all pairs of factorizations of every element can be joined by a finite chain of factorizations of that element with consecutive distances at most k. For the tame degree t(S), whenever s−n_i∈S and z factors s, require a factorization w of s with w_i>0 and distance at most t; take the least bound valid for all s,i,z. These are the usual nonmonotone, ordinary invariants. If the semigroup is free with one atom (S=N_0), both are zero.

We prove the upper bounds directly. Let F_+=max(F(S),0). Every atom is at most F_++m: for any s>F_++m, s−m>F_+ is in S and strictly positive, so s decomposes as m+(s−m). In particular M≤F_++m also for S=N_0.

For t(S), given i and z with v(z)−n_i∈S, choose a coordinatewise minimal subfactorization w≤z such that v(w)−n_i∈S. This exists by the finite set of subfactorizations of z. It is nonzero since n_i>0. For every j with w_j>0, minimality forces v(w)−n_i−n_j∉S. Every integer larger than F(S) is in S (including the case F=−1); thus v(w)≤F(S)+n_i+n_j≤F_++n_i+M. Choose any factorization w' of v(w) containing atom n_i, possible by its ideal membership. Replace w inside z by w', obtaining z'=(z−w)+w'. Its distance from z is at most max(|w|,|w'|) because their common subfactorization contains z−w. Both lengths are at most v(w)/m. We conclude
```
t(S) ≤ (F_++2M)/m ≤ 3F_+/m+2.
```
Also c(S)≤t(S). To prove this standard inequality directly, start with any factorization z and target z*. If z* nonempty, use its first atom n_i and the tame property to move within distance t(S) to a factorization containing n_i; then remove that atom from both current and target factorizations and apply the same argument by induction on target length. Lifting every step by restoring the common atom preserves its distance. The terminal target length zero has value 0 and only the empty factorization, giving the base case. Hence a chain of the required bound always exists.

The Delta set is the union over s∈S of the positive differences of consecutive distinct lengths in the set of factorization lengths of s. Its maximum is at most c(S): between a factorization of any lower endpoint a and one of the next length b, a c-chain must somewhere cross from a length≤a to a length≥b. The absolute difference in lengths is at most the factorization distance, so b−a≤c(S). This proves D≤c≤t and in particular finiteness.

Now suppose m≥2 and no nonempty sum of members of A\{m} equals a positive multiple of m of size at most N. Since S is a numerical semigroup with m≥2, it has an atom other than m (otherwise not cofinite), and such an atom belongs to A\{m} (if generated by A as a sum of two or more positive terms it would not be an atom). There is therefore a first k≥1 for which k m has a factorization different from the pure m^k, since m times any other atom is a multiple of m with an alternative factorization. By minimality, every alternative factorization of this first k m uses no m: if it used m, delete one common m and obtain a smaller positive multiple having an alternative factorization. All these other atoms belong to A\{m}, so k m>N. The pure factorization has distance at least k to every different factorization (no common m), hence c(S)≥k>N/m.

For the Delta maximum, let m_2 be the second smallest member of A, existing almost surely. Every alternative factorization at this first k m uses atoms ≥m_2, hence its length is at most k m/m_2<k. The pure factorization has length k and is the unique length-k factorization. As there is at least one alternative, the gap between k and the largest alternative length belongs to Δ(S) and is at least k(1−m/m_2). Therefore under the no-relation event,
```
D(S) ≥ k(1−m/m_2) > (N/m)(1−m/m_2),
c(S) > N/m.
```
This argument does not require the second selected generator itself to be an atom. It yields a large Delta value, not a count of distinct Delta values.

## 3. Uniform absence of small multiples of the multiplicity

Our main new probability estimate is the following. Fix a small absolute a_0>0, e.g. a_0=1/1024, and set N=a_0 p^(-1)L². Uniformly over integers m in
```
m ≥ ceil(p^(-3/4)),
```
conditional on min A=m, the probability of a nonempty sum of A\{m} equal to a positive multiple of m at most N tends to zero as p↓0. The assertion is trivial for m≥N, since each available other generator is >m; we may restrict to m<N.

Under this conditioning, all membership variables above m remain independent Bernoulli(p). Divide them into full consecutive blocks
```
I_i={i m+1, …, (i+1)m}, i=1,2,…,
C_i=|A∩I_i|.
```
Use only i≤floor(N/m)=J; this may include extra integers above N but misses none at most N. Given all these counts, independently randomly order each block's chosen elements. Each ordered list is a uniform ordered injection from the m possible elements. Through reduction modulo m it becomes a uniform ordered injection from Z/mZ. Labels for candidate coefficient vectors can now be treated as the block and list indices, not their unknown values.

Any sum of other generators at most N corresponds to a nonzero integer coefficient vector z=(z_{i,j}) with z_{i,j}≥0 for 1≤j≤C_i, satisfying the deterministic lower-weight condition
```
Σ_{i≤J} i m Σ_{j≤C_i} z_{i,j} ≤ N,
```
since the actual selected entries in block i are >i m. Thus each nonzero coefficient is at most N/m. For any fixed such vector, choose one positive coefficient a=z_{i,j}. Conditional on every other ordered residue in every block, the one remaining residue is uniform among at least m−C_i+1 possibilities. The congruence of the weighted sum to zero is a single congruence a r≡b mod m, with at most gcd(a,m)≤a≤N/m solutions. Therefore if C_i≤m/2 in every block, the conditional probability of this congruence (given counts, averaging further over the other residues) is at most 2N/m². This bound does not require m prime and allows arbitrary repeated summands. The chosen vector need not be a factorization in minimal generators; bounding all sums of selected elements is stronger.

It remains to control how many lower-weight coefficient vectors can occur. For s>0, the number V of such vectors, including zero, is bounded by the positive product series:
```
V ≤ exp(sN) Π_{i≤J} (1−exp(−s i m))^(−C_i).
```
Indeed multiply the generating product of geometric series for each coefficient by e^(sN); each vector of weight≤N contributes at least one. This step depends on counts only.

Take s=p/(sqrt(a_0)L), so sN=sqrt(a_0)L. Let f(x)=−log(1−e^(−x)), positive and decreasing for x>0. We have ∫_0^∞ f(x)dx=π²/6 and I_2=∫_0^∞ f(x)^2 dx<∞ (near zero f(x)=O(1+|log x|) and near infinity it decays exponentially). Since C_i are independent Bin(m,p), monotonicity and integral comparison give
```
E[Σ C_i f(s i m) | m] ≤ p m Σ_{i≥1} f(s i m)
 ≤ (p/s) ∫ f = (π²/6) sqrt(a_0)L,
Var[Σ C_i f(s i m) | m] ≤ p m Σ_{i≥1} f(s i m)^2
 ≤ I_2 (p/s) = I_2 sqrt(a_0)L.
```
Both bounds are uniform over all allowed m. The first integral identity follows by expanding −log(1−e^−x)=Σ_{k≥1} e^−kx/k and monotone integration. Chebyshev with tolerance sqrt(a_0)L shows that with conditional probability 1−O(1/L) (constant depending only on a_0),
```
log V ≤ (2+π²/6) sqrt(a_0)L < L/4
```
for the indicated sufficiently small a_0. Also Markov gives P(C_i>m/2 | m)≤2p; union bound over J≤N/m≤a_0 p^-1/4 L² gives failure probability O(p^3/4 L²). Therefore except on an event of conditional probability o(1), uniformly in m, all block counts are at most m/2 and there are at most p^-1/4 possible lower-weight vectors.

Now condition on these good counts. Union bound over the vectors and the congruence probabilities gives
```
P(exists nonzero lower-weight vector yielding sum≡0 mod m | counts,m)
 ≤ p^-1/4 · 2N/m²
 ≤ 2a_0 p^1/4 L² = o(1).
```
Any actual sum at most N divisible by m is one such vector. This proves the uniform no-relation estimate. The auxiliary random orders of selected elements do not affect the event; they only parameterize uniform residues and a collection containing all actual sums.

In particular, without conditioning, P(m<ceil(p^-3/4))≤p ceil(p^-3/4)=O(p^1/4) by the Bernoulli union bound. Thus with probability 1−o(1) the no-relation event holds, and m≥2, so the lower bounds of §2 apply simultaneously.

## 4. Upper probability/expectation input from prior Frobenius theorem

The original KMS result establishes, for every fixed K≥1, a constant C=C(K)>0 such that with probability 1−O(p^K), the initial generators A∩[0,M_0] already generate all integers ≥M_0, for some integer M_0≍_K p^-1 L². More precisely their Proposition 3.3 gives all integers≥C p^-1 L² and generation by the initial set A∩[C p^-1 L²], so there is an event depending only on that finite initial set with the asserted probability: take the event that the finite initial set generates all integers past that threshold. Round the cutoff up, and if needed up once more to make M_0+1 even, preserving it. Denote this initial-set event by G; on it F_+≤M_0.

For later estimates on G^c, the independent tail generators A∩[M_0+1,∞) generate a smaller semigroup, with F(S)≤F(tail semigroup). Their Proposition 3.3 and Lemma 3.4 use the following basic tail estimate, which we also recall. Among disjoint consecutive pairs (2v,2v+1) entirely in the tail, the first pair of selected integers occurs after a geometric(p²) number of trials; the index v has second moment O(p^-4+M_0²). Such a pair alone generates a numerical semigroup with Frobenius ≤(2v)(2v+1)=O(v²), e.g. by the usual coprime two-generator formula or residues. Hence E F(tail)_+=O(p^-4+M_0²)=O(p^-4) for p small. This tail variable is independent of G. No tail estimate conditioned on the observed multiplicity is assumed.

Using t≤3F_+/m+2 and m≤F_++1 (the positive integers below m are absent, unless m=1 where it is also true), we have
```
m t ≤ 3F_++2m ≤ 5F_++2.
```
On G this is O(p^-1 L²). Combining with the unconditioned no-relation result gives the first high-probability statement: m c > a_0 p^-1 L² and m t≤b p^-1 L² with fixed b, and c≤t always. This product normalization is sharp with fixed constants and high probability; the random multiplicity is essential.

## 5. Typical orders and uniform reciprocal tail window

The multiplicity distribution is exactly
```
P(m=r)=p(1−p)^(r−1), r=1,2,…,
```
and the gap m_2−m is independent of m with the same geometric(p) distribution. Thus p m and p(m_2−m) converge jointly to independent rate-one exponentials. This follows immediately from their tails (1−p)^floor(x/p)→e^−x.

The upper bound on G gives
```
t/L² ≤ C/(p m)+2/L²,
```
for a constant C fixed by K. All three normalized variables are tight by the limit for p m and P(G^c)→0. For c,t the lower bound on the no-relation event gives c/L²>a_0/(p m), whose limiting law is positive. For D the lower bound is
```
D/L² > [a_0/(p m)] (1−m/m_2)
     = a_0 [p(m_2−m)] / [(p m)(p m+p(m_2−m))].
```
The limiting expression is almost surely strictly positive and finite; by convergence in law and the event of probability 1−o(1) this bounds D/L² away from zero in probability as well. More explicitly, choose compact [r,R]⊆(0,∞) capturing both scaled geometrics with probability ≥1−η/2 for small p, then the expression has an absolute positive minimum on that box; combine with the good event. Thus the stated typical order holds without the incorrect assertion of fixed deterministic constants and probability tending to one for c/L² or D/L² themselves.

For the uniform tail window choose K=6 in G, say. For x≥1, when p is sufficiently small L²>4, the inequality on G shows
```
{t > x L²} ∩ G ⊆ {m < C_1/(p x)}
```
for a constant C_1. Since P(m≤r)≤pr, this gives P(t>xL²)≤C_1/x+O(p^6), and applies to c,D as well. For 1≤x≤d p^-1/4, the O(p^6) term is ≤constant/x, so this is the required upper bound.

For the lower estimate it suffices to treat D. Set
```
r_0=ceil(p^-3/4),
r_1=floor(a_0/(4p x)).
```
If d>0 is a sufficiently small absolute constant, for 1≤x≤d p^-1/4 and all sufficiently small p we have r_1≥2r_0 and r_1≤1/p; also the interval length r_1−r_0+1 is at least a fixed positive multiple of 1/(p x). For example take d=a_0/32, ensuring the unrounded upper bound is at least 8 p^-3/4 throughout the range, so rounding is harmless. Conditional on any m in this interval, the event m_2≥2m has probability (1−p)^(m−1)≥(1−p)^(1/p) bounded below by an absolute positive constant. The uniform no-relation estimate of §3 says its failure has conditional probability o(1), irrespective of possible dependence on this gap event. By union/subtraction, both events therefore hold jointly with conditional probability bounded below uniformly for all such m. On their intersection,
```
D > (N/m)(1−m/m_2) ≥ N/(2m) ≥ 2x L².
```
Finally the geometric law gives the multiplicity interval probability at least
```
p (1−p)^(1/p) (r_1−r_0+1) ≥ constant/x.
```
Multiplying by the conditional lower bound proves P(D>x L²)≥a'/x. Since c,t≥D the same lower bound holds for all three. Constants and the sufficiently-small p threshold are uniform for the whole specified x window.

## 6. Sharp expected orders

The uniform tail lower bound immediately gives
```
E D ≥ L² ∫_1^{d p^-1/4} P(D/L²>x) dx
    ≥ a' L² [log d + L/4] ≍ L³,
```
for sufficiently small p so the integration interval is nonempty. The identity E Y=∫_0∞ P(Y>x)dx for nonnegative Y is elementary by Tonelli. Thus c,t have at least that expected order as well.

For the matching upper bounds, use the deterministic inequality and the source's G event at K=6:
```
E[t 1_G] ≤3 M_0 E(1/m)+2.
```
The exact geometric reciprocal expectation is
```
E(1/m)=p Σ_{r≥1} (1−p)^(r−1)/r
       =p log(1/p)/(1−p).
```
As M_0=O(p^-1 L²), the bound on G is O(L³). On G^c use m≥1 and the independent tail Frobenius comparison:
```
E[t 1_G^c] ≤ E[(3F(tail)_+ +2)1_G^c]
           = P(G^c) E[3F(tail)_+ +2] = O(p^6 p^-4)=O(p²).
```
This is legitimate because G is determined only by the finite initial generators, whereas the tail variable uses only later independent generators. Hence E t=O(L³), and c,D≤t gives both other uppers. This completes all sharp orders.

The discrepancy between typical L² and expected L³ is therefore rigorous: a broad reciprocal tail from random low multiplicity gives an additional logarithm. This also implies that these normalized quantities do not converge in probability to any finite deterministic constant, because the fixed-x lower tail remains bounded away from zero for every large fixed x.

## 7. Primary source, prior, and exact scope

Noah Kravitz, Santiago Morales, Carl Schildkraut, *Statistics of Erdős–Rényi random numerical semigroups*, arXiv:2509.12862v2 (5 August 2026), https://arxiv.org/html/2509.12862v2, §4 question (3), explicitly suggests studying the catenary degree, tame degree, and cardinality of the Delta set. Theorem 1.1 and Proposition 3.3 establish sharp Frobenius/genus/embedding-dimension orders and strong high-probability initial generation bounds, with Lemma 3.4 providing the independent-tail Frobenius expectation. These are prior results used here, not re-claimed. Published European Journal of Combinatorics version, article S0195669826001022. The earlier Bogart–Morales arXiv:2411.13767 group-coverage and invariant bounds, and the De Loera–O'Neill–Wilburne 2018 random generator model, are likewise prior.

The ordinary numerical-semigroup definitions, atom bound, tame-vs-catenary and Delta maximum-vs-catenary relationships are classical; we included their elementary proofs for transparency. The new claimed content is the uniform conditional no-relation bound on low multiples of the multiplicity, its sharp product-normalized catenary/tame scale, the exact typical-vs-expected orders and reciprocal tail window, and the corresponding maximum Delta value order. The method does not determine |Δ(S)|, which is explicitly a separate invariant in the source.

Internal repository exact source-ID search returned no existing packet. Conventional indexed exact author/source and catenary/tame random-semigroup searches returned the source, adjacent generalized semigroups and standard deterministic factorization literature, no exact order theorem for this model. Direct WRS catalog queries for exact source 2509.12862 and `random numerical semigroup catenary tame expected degree` both returned zero. These are specific provisional negative searches, not confirmation of priority. An exact finite deterministic regression checker (included separately as `checker.js`) passed 232 semigroups generated from subsets of [2,9] with gcd one, 3,284 finite factorization enumerations and Delta-chain comparisons, and 232 first pure-multiple relation checks. These checks are not the probabilistic proof. Novelty remains provisional, and the result concerns the exact Bernoulli numerical semigroup model, not a fixed-genus uniform model.
