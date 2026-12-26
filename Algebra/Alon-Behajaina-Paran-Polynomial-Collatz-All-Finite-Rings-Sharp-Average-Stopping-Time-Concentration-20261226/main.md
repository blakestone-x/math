# Average stopping time of the polynomial Collatz map over every finite ring

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `df4d417e19ed9ecba6a1812c69f5df4bbaf083487faf949722b2b9991055f344`. No external review or settled priority. ABP original introduction and Lemma 2.7 already use reversal and truncated powers over F₂; Behajaina–Paran arXiv:2312.00390v2 Proposition 2.9, Lemma 2.10, Proposition 2.11 and Theorem 2.12 give the precise fixed-degree period divisor and finite-field quadratic bound. The contribution is the uniform candidate-state concentration and average extension, not these prior mechanisms.

Candidate for independent review; no peer review or priority certification.

## 1. Exact source and main result

G. Alon, A. Behajaina, E. Paran, *On the stopping time of the Collatz map in F₂[x]*, Finite Fields and Their Applications 99 (2024), 102473, DOI 10.1016/j.ffa.2024.102473, arXiv:2401.03210, §4 Question 4.4 explicitly asks the asymptotic average stopping time over every prime p. The definition immediately preceding Q4.3 is the first iterate that is periodic, not the first hit of the constant 1 for p>2. Their Conjecture 4.2 is the p=2 average, proved subsequently by M. Inselmann, arXiv:2401.12781v2 (15 August 2025): accelerated average ~2n and original average ~3n. His first-n parity-word uniformity and geometric block argument are important prior. The maximal-time Question 4.1 remains separate; this paper makes no maximal-time improvement for p=2 and does not claim Q4.1 or Q4.3 resolved.

A. Behajaina and E. Paran, *The Collatz problem in Fp[x] and Fp[[x]]*, FFA91 (2023),102265, DOI10.1016/j.ffa.2023.102265, establish eventual periodicity in quadratic time. Their sequel *The Collatz map analogue in polynomial rings and in completions*, Discrete Mathematics 348 (2025),114273, arXiv:2312.00390, DOI10.1016/j.disc.2024.114273, establishes eventual periodicity in arbitrary positive characteristic and studies cycles. These are not new claims here. We give a self-contained polynomial bound sufficient for the probabilistic theorem and use a uniform block estimate over all candidate states.

**Theorem.** Let R be any fixed finite commutative unital ring with 1≠0 and cardinality q≥2. Define T on R[x] by

    T(f) = f/x                     if f(0)=0,
           (1+x)f−f(0)             otherwise.

For a nonzero f define τ_T(f)=min{j≥0: T^j(f) is periodic under T}. Choose f uniformly among degree n polynomials with any fixed nonzero leading coefficient a (not necessarily a unit). For each fixed A>0 there is C=C(R,A)<∞ such that for all sufficiently large n

    P( |τ_T(f)−(2q−1)n| > C√(n log n) ) ≤ n^{−A}.     (1)

The accelerated stopping time τ_A defined below has the same estimate about qn. For every real r>0, τ_T/n→2q−1 and τ_A/n→q in L^r, and all positive moments converge to the corresponding deterministic powers. In particular the arithmetic mean over all degree n polynomials is asymptotic to (2q−1)n. For R=Fp this answers Q4.4 for all primes; p=2 recovers and quantitatively refines the prior mean theorem. The remaining terminal periodic degree is O_{R,A}(log n) with the same polynomially small exceptional probability. There is no claim that the terminal periodic degree is tight or always zero.

## 2. Accelerated dynamics and finite candidate states

Define B(f)=f/x if f(0)=0, and B(f)=((1+x)f−f(0))/x otherwise. (The subscript A in τ_A denotes acceleration, not the confidence exponent A.) In the first branch T already equals B; otherwise B=T², since T(f) is divisible by x. For any nonzero polynomial f of degree d, B preserves degree and leading coefficient when f(0)≠0; when f(0)=0 it decreases degree exactly one and preserves leading coefficient. Thus all accelerated iterates remain nonzero. Nonzero constants are B-fixed.

Write Rev_d(f)=x^d f(x^{-1}) for actual degree d. The accelerated zero branch changes degree to d−1 and preserves the reverse polynomial (the coefficient at x^d was zero). In the other branch, reverse the defining equation at degree d+1:

    Rev_d(B(f))=(1+x)Rev_d(f)−f(0)x^{d+1}
              =[(1+x)Rev_d(f)]_{≤d}.                (2)

These exact identities require no field or unit leading coefficient. If the initial reverse polynomial is F=Rev_n(f), and a state after any number of accelerated steps has degree d and has used the nonzero-residue branch exactly k times, then

    Rev_d(current state)=[(1+x)^k F]_{≤d}.            (3)

Inductively, multiplication by 1+x affects no lower coefficient through discarded higher ones, and a degree-decreasing branch simply truncates a zero top coefficient. The constant coefficient of every reverse polynomial is a≠0.

For every deterministic pair (k,d) with k≥0 and 0≤d≤n, define the candidate polynomial

    f_{k,d}=Rev_d([(1+x)^k F]_{≤d}),

where on the right Rev_d means reversal of the d+1 slots even if the truncated polynomial has actual degree less than d. This candidate has degree exactly d with leading coefficient a, because the truncated polynomial has constant coefficient a. If F is random uniform with constant coefficient a, then its coefficients 1,…,n are independent uniform over R; multiplication modulo x^{d+1} by (1+x)^k is an invertible triangular affine map with diagonal entries 1. Accordingly f_{k,d} is uniform among all q^d degree-d polynomials with leading coefficient a, for *each fixed pair*. No conditional independence between actual dynamically selected states is asserted or needed.

## 3. Deterministic polynomial bound

Let m=char(R)>1. For every d≥1 there is integer L_d=O_R((d+1)^s), where s is the number of distinct prime divisors of m, for which (1+x)^{L_d}≡1 modulo x^{d+1} over R. Indeed, write m=∏_{p|m} p^{b_p}. For each p choose e_p=b_p+floor(log_p d). For 1≤j≤d (so j<p^{e_p}), the integer identity j binom(p^{e_p},j)=p^{e_p}binom(p^{e_p}−1,j−1) implies v_p(binomial)≥e_p−v_p(j)≥b_p. Hence (1+x)^{p^{e_p}}≡1 modulo (p^{b_p},x^{d+1}); taking L_d=∏p^{e_p} and using divisibility of exponents gives the coefficientwise congruence modulo m, hence over R. The size bound follows from p^{e_p}≤p^{b_p}d.

When a B-trajectory remains in degree d for L_d consecutive steps, all those branches are nonzero and (2) gives an exact return to its initial degree-d polynomial. Thus that state was already periodic. Otherwise degree decreases within L_d steps. Summing over decreasing degrees, up to first periodic state the total accelerated time has deterministic bound

    τ_A(f) := min{j≥0:B^j(f) periodic under B}
       ≤ ∑_{d=1}^n L_d ≤ K_R(n+1)^{s+1}=:M_n.       (4)

This covers every nonzero f and establishes eventual B-periodicity without assuming a field. A B-cycle consists exclusively of nonzero-residue states: its degree cannot decrease anywhere. Expanding its nonzero branches into two T steps makes a T-cycle. Conversely every nonzero T-cycle alternates nonzero-residue states of some smallest degree d with intermediate zero-residue states of degree d+1. To see this, each T nonzero branch is followed by a T zero branch; sample states just before each such nonzero branch. The sampled degree can only stay or decrease, and must return to itself around the cycle, so no additional zero step occurs. A T-cycle of only zero steps is impossible for nonzero f by strict degree descent. Therefore every nonzero T-periodic polynomial either is periodic under B (the nonzero-residue phase) or enters a B-cycle in one B-step (the intermediate even phase). This handles initial T-periodic even states too.

Let D be degree at first B-periodic state. The number of zero branches in the first τ_A accelerated steps is exactly n−D. Expanding into original T steps gives elapsed time 2τ_A−(n−D). A T-cycle may first have been entered at either the final B endpoint or its preceding intermediate T step; if entry had occurred at an earlier B endpoint, this endpoint would be periodic under B or enter a B-cycle in a single T=B step (even phase). If it had occurred at an earlier intermediate T state, the immediately following B endpoint would already be B-periodic. Thus, rigorously,

    0≤[2τ_A−(n−D)]−τ_T≤1.                           (5)

In particular τ_T≤2M_n. Equation (5) also holds when initial f is T-periodic.

## 4. Exact residue-word uniformity

For a fixed leading coefficient a, the map taking a degree-d polynomial g to its first d residues

    (g(0), B(g)(0), …, B^{d−1}(g)(0))

is a bijection onto R^d. Indeed two distinct such polynomials differ in a nonzero polynomial h of degree at most d−1. Let v=v_x(h)≤d−1 be its least nonzero coefficient index. Their first residues agree if v>0 and differ if v=0. While residues agree, they use the same branch and their B-image difference is h/x or (1+x)h/x (the matching constant terms cancel). Its valuation is v−1 since 1+x has constant coefficient1; zero divisors cause no difficulty. Hence they agree for the first v residues and differ at index v. Injectivity and equal finite cardinality q^d prove bijectivity. This argument is the same residue-triangular phenomenon underpinning Inselmann's p=2 parity lemma, now valid without a field and applied to deterministic candidate states (3).

For each uniform f_{k,d}, the next d residues are thus independent uniform in R, and their number Z_{k,d} of zeros is exactly Binomial(d,1/q). This is unconditional on selecting the state. Hoeffding gives, for all t≥0,

    P(|Z_{k,d}−d/q|>t) ≤2exp(−2t²/d).                (6)

The crucial distinction is not to apply this tail bound conditionally to an adaptive random state. Instead we simultaneously bound the finite set of all possible states.

## 5. Uniform blocks and concentration

Fix confidence A>0 and take n≥2. Let c_R,A>0 be large enough that

    2(n+1)(ceil M_n+1)n^{−2c²} ≤ n^{−A}

for all large n, using the polynomial bound (4). Union (6) over all deterministic 0≤k≤ceil M_n, 1≤d≤n with t=c√(d log n). The resulting event G_n has probability at least1−n^{−A}, and on it every one of those pairs satisfies

    |Z_{k,d}−d/q| ≤ c√(d log n).                     (7)

Set γ=1/q, choose h=ceil(C_0 log n) large so c√(d log n)≤γd/2 for d≥h. Since q≥2, this also implies 1−3γ/2≥1/4. On G_n, for all candidate d≥h, the next d accelerated steps contain between (γ/2)d and (3γ/2)d zero branches. Such a state cannot be B-periodic, since any B-cycle has no zero branches.

Run the actual B-trajectory by blocks: while current degree d_j≥h, execute exactly d_j accelerated steps, and update degree to d_{j+1}. At every start with d_j≥h the state has not yet entered a cycle, because B-periodicity would contradict (7). Its k≤M_n by (4), so (7) applies to the entire upcoming block regardless of adaptivity, even if its final few steps enter a low-degree periodic state. Using (3), one obtains exactly

    d_{j+1}=d_j−Z_{k_j,d_j},
    (1−3γ/2)d_j ≤ d_{j+1} ≤ (1−γ/2)d_j.             (8)

For large n≥h, after finitely many blocks, stop at first d_J<h. The previous inequalities imply d_{J−1}≤h/(1−3γ/2)=O_R(h). Let U=Σ_{j<J} d_j be elapsed accelerated time. Errors e_j=Z_{k_j,d_j}−γd_j satisfy |e_j|≤c√(d_j log n), and geometric contraction in (8) gives

    Σ_{j<J}√d_j ≤ √n/[1−√(1−γ/2)].

Telescoping degrees yields n−d_J=γU+Σe_j and therefore

    |U−qn| ≤ qh + q c√(n log n)/[1−√(1−γ/2)].     (9)

If τ_A≤U, it occurred only in the final executed block (every earlier block endpoint with degree≥h was nonperiodic), so U−τ_A≤d_{J−1}=O_R(h). If τ_A>U, deterministic bound (4) applied at degree d_J gives τ_A−U≤K_R(h+1)^{s+1}. Thus |τ_A−U|=O_R((log n)^{s+1})=o(√(n log n)). The terminal cycle degree D is at most d_{J−1}=O_R(log n), either because it was entered in last block or after stopping. Together (5),(9) prove (1), uniformly over fixed nonzero a. For a random nonzero leading coefficient, condition on it; all constants above independent of a.

For genuine p fields, s=1, but no deterministic sharp maximal result claimed. The confidence exponent A controls c and h; it can be chosen arbitrarily for a fixed target moment. From (4) the scaled times have deterministic growth O_R(n^s). On G_n convergence is uniform and on G_n^c the r-th absolute difference raised to r is O_R(n^{sr}), times probability≤n^{−A}; take A>sr. This proves L^r convergence for every r>0, hence all positive real moments (by continuity/power inequalities and suitable larger moment, if needed). Applying Borel–Cantelli with A>1, for any coupling of random uniform degree-n polynomials across n, normalized stopping times also converge almost surely; independence across n is not needed.

## 6. Prior scope and remaining questions

Direct primary sources opened: https://arxiv.org/pdf/2401.03210 §4 pp9–10 exact Q4.4; https://arxiv.org/pdf/2401.12781 Theorem1.1 and Lemma2.8/Propositions2.12–2.13 (prior p2 result and block technique); https://doi.org/10.1016/j.ffa.2023.102265 (earlier p-field eventual periodicity); https://arxiv.org/abs/2312.00390 and https://doi.org/10.1016/j.disc.2024.114273 (prior arbitrary-ring eventual periodicity). The key added ingredients in this derivation are the reversed deterministic state family (3), unconditional finite uniform union, true arbitrary finite ring theorem and sharper concentration. The residue bijection and concentration tool should not be presented as original. Targeted conventional source/title/author queries located no identical all-prime average theorem or general finite-ring concentration theorem beyond the direct p2 prior. Internal exact default-branch queries 2401.03210, 2401.12781, Behajaina Paran yielded no matching files at screening time. Coverage of specialist/nonindexed repositories incomplete; novelty and priority provisional.

No result on maximum stopping time, exact CLT, terminal cycle distribution, or integer Collatz conjecture. No publication or external contact.

