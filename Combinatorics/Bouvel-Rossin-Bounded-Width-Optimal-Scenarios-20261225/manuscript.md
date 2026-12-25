# Optimal bounded-width tandem duplication–loss scenarios: uniform order and the sharp missing-regime constant

**Internally mathematically reviewed manuscript, December 25, 2026.** An exact combinatorial counting argument closes the algorithmic optimality gap explicitly left by Bouvel and Rossin, and a forward block-gather/radix construction gives the sharp leading constant in their missing regime. All statements are about permutations of abstract distinct labels. They do not concern biological sequence engineering. Two independent internal mathematical PASS reviews; no external or formal verification.

## 1. Primary source and exact question

Mathilde Bouvel and Dominique Rossin, *A variant of the tandem duplication – random loss model of genome rearrangement*, Theoretical Computer Science 410 (2009), DOI 10.1016/j.tcs.2008.11.017, arXiv:0801.2524v1, https://arxiv.org/pdf/0801.2524 . Section 3, Proposition 20 gives Algorithm 2's worst-case upper bound of order (n/K) log K+n²/K², and Proposition 21 gives the same mean order. Propositions 22–23 prove lower bounds of order log n+n²/K² for worst case and mean. Section 3.2 and the concluding paragraph (physical PDF pp.20–21) explicitly leave the algorithmic constant-factor gap for n/log n≪K≪n. The operation is one forward tandem duplication of a contiguous window of length at most K followed by choosing exactly one of the two copies of each label. Consequently it is precisely a stable binary partition of a contiguous window, keeping the selected first-copy labels in their existing relative order followed by the selected second-copy labels in their existing relative order. We never reverse such an operation. This matters because the source expressly distinguishes generation of a permutation from sorting toward the identity.

Write L_{n,K}(π) for the minimum number of these permitted forward operations required to transform the identity 1,2,...,n into π. Here n≥2 and 2≤K≤n are arbitrary integers. The cap K≥n, including K=∞, is the same as K=n. Width 1 has only identity moves, so permutations other than identity are unreachable; it is excluded. Let Π_n be uniform on the n! permutations. Write all logarithms as log_2 unless specified otherwise.

## 2. Theorem

There exist absolute constants 0<c<C<∞ such that, uniformly for every n≥2 and 2≤K≤n,

    c[(n/K) log_2 K+n²/K²] ≤ E L_{n,K}(Π_n)
       ≤ max_π L_{n,K}(π) ≤ C[(n/K) log_2 K+n²/K²].                 (1)

Moreover there is a polynomial-time constructive forward scenario of this uniformly optimal mean and worst-case order. For some universal c'>0, the minimum L_{n,K}(Π_n) itself exceeds c'[(n/K) log_2 K+n²/K²] with probability tending to one, uniformly in K as n→∞.

The source's missing regime admits the much stronger sharp asymptotic: for every sequence of integers K=K(n) satisfying

    n/log n ≪ K ≪ n,

    max_π L_{n,K}(π) ~ E L_{n,K}(Π_n) ~ (n/K) log_2 n,               (2)

and

    L_{n,K}(Π_n)/[(n/K) log_2 n] → 1 in probability and every L^r,
    for each fixed r>0.                                            (3)

The same statements (2)–(3) hold for the number of steps actually output by the constructive algorithm below (when identity moves are omitted): it is an admissible scenario of length at least L, and the matching upper bound is deterministic and uniform over targets.

No exact polynomial-time algorithm finding the *minimum* scenario for each arbitrary individual permutation is claimed. The source's separate individual-optimality question is not resolved.

## 3. Counting lower bound: the missing information constraint

A step whose window has length ≤K can be realized by duplicating a containing window of length exactly K: choose each additional label before the original window from the first copy, and each additional label after the original window from the second copy. The additional prefix then stays ahead of every changed label; the additional suffix stays behind every changed label. All original-window choices are unchanged. This works even for a window at either end; since K≤n every shorter interval is contained in an interval of length K.

Thus from any fixed current permutation there are at most

    B=(n−K+1) 2^K ≤ n 2^K

possible successors (counting all first/second-copy choices, not necessarily distinct). The identity move is available, so every target reachable in ≤s moves is reachable in exactly s moves by padding. It follows for every integer s≥0 that

    #{π : L_{n,K}(π)≤s} ≤ B^s,
    Pr(L_{n,K}(Π_n)≤s) ≤ min(1,B^s/n!).                             (4)

For big n choose s=floor[log_2(n!)/(2 log_2 B)]. Then the event in (4) has probability ≤(n!)^(−1/2). Since log_2(n!)~n log_2 n, and log_2 B≤K+log_2 n, the high-probability lower bound is of order

    n log n/(K+log n).                                               (5)

When K≥log_2 n, this is at least a universal constant times (n/K) log_2 K. When K<log_2 n and n large, K log_2 K≤n, so (n/K)log_2 K≤n²/K²; the inversion bound below supplies both terms. Uniform rounding of s is harmless: the minimum over 2≤K≤n of log_2(n!)/(2 log_2 B) tends to infinity at order at least log n.

More precisely let a_n=(n/K)log_2 n in the missing regime. Then K→∞, log n/K→0, and K/n→0. Consequently log_2 B=K+O(log n)~K and log_2(n!)~n log_2 n. For every fixed δ∈(0,1), use s=floor((1−δ)a_n) in (4) to obtain, for large n,

    Pr(L_{n,K}(Π_n)≤(1−δ)a_n) ≤ 2^{−(δ/2)n log_2 n}.               (6)

This sharp lower is valid for all target scenarios, regardless of adaptively chosen windows.

## 4. Inversion lower bound and uniformity

One stable binary partition of a window of length K changes the relative order of only pairs whose two labels were in that window. Both parts keep their internal order, so newly created inversions can only occur across the two parts. If their sizes are a,K−a, the increment is at most a(K−a)≤K²/4. Therefore, as in the source's Propositions 22–23,

    L_{n,K}(π) ≥ 4 I(π)/K²,                                         (7)

where I counts inversions of π. Uniform Π_n admits the standard insertion representation: independent U_i uniform on {0,...,i−1}, with I=Σ_i U_i. In particular E I=n(n−1)/4 and Var I=Σ_i (i²−1)/12=O(n³). Chebyshev gives Pr(I≥n(n−1)/8)≥1−O(1/n), independently of K. Hence L≥c n²/K² with probability tending to one, uniformly in K. Combining this event with the counting bound for K≥log_2 n gives the lower asserted after (1), because max(A,B)≥(A+B)/2; for K<log_2 n the elementary comparison preceding (6) applies. Expectation lower for sufficiently large n follows by positivity; finitely many smaller n are absorbed by reducing c, since E L>0 when n≥2 and K≥2. For the worst case use max≥mean. The exact expectation inversion inequality is E L≥n(n−1)/K² for all allowed n,K.

The independence assertion for U_i is simply the unique bijection from the product {0}×{0,1}×...×{0,...,n−1} to permutations, by inserting i at one of i positions in the growing word. Inversions introduced are the number of earlier labels to its right. No assumption of independence of inversion indicator pairs is made.

## 5. Forward block gathering and exact radix finishing

We prove a self-contained upper construction. It refines the source's block strategy and is not claimed as a wholly new idea; the source's Algorithm 2 already gives the order in (1). The refinement permits full-width radix finishing instead of finishing primarily half-width blocks, which fixes the leading constant in (2).

Set h=floor(K/2), l=K−h. Both are positive and h≥K/3. Given any current suffix of length m and a designated subset S of at most h labels in that suffix, produce a new arrangement in which S occupies the first |S| positions of the suffix, without touching the preceding fixed prefix, as follows.

Split the suffix into contiguous chunks of length l from right to left, except possibly the leftmost chunk of length ≤l. Scan the chunks from right to left. At the first step stable-partition the rightmost chunk with its S-labels first. Inductively, the already scanned part has the form B C, with B the consecutive S-labels from that part, |B|≤h, and C containing no member of S. The next unscanned chunk A immediately precedes B; operate on A B, of total length ≤l+h=K, partitioning S-labels to the front. The result has the same invariant with newly collected S-labels followed by all scanned nonmembers. All remaining unscanned chunks and the fixed prefix are unchanged. Empty B, empty newly collected groups, or all-marked windows can be handled by identity partitions, omitted if desired. The final invariant gives precisely the required gathered set at the front. The cost is at most ceil(m/l)≤2m/K+1. All operations are allowed in their forward direction.

Now divide the desired target π into consecutive blocks of length K, except the last which has length r≤K. Process target blocks from left to right. At a stage the already completed block memberships occupy a fixed prefix. Split the label set of the next desired block into at most three groups, each of cardinality ≤h (because ceil(K/h)≤3). Gather those groups successively to the front of the remaining suffix by the preceding procedure, freezing only the just-gathered labels before gathering the next group. The next block membership is now correct; all other target labels remain in the suffix. We need not maintain any desired internal order in a gathered block.

For b=ceil(n/K) total blocks, at most 3b gathers are performed, each of cost at most 2n/K+1. The total membership phase therefore costs at most

    3 ceil(n/K)(2n/K+1) ≤ 18 n²/K².                                 (8)

The last displayed inequality uses n/K≥1, ceil(n/K)≤2n/K, and 2n/K+1≤3n/K; in fact the last membership block could be skipped entirely. There is no need to move previously fixed labels.

Finally on a gathered block of length k≤K assign each label its desired destination rank 0,...,k−1 in that block. Binary stable radix sort on these destination ranks uses t=ceil(log_2 k) operations: for bit positions 0,1,...,t−1, stable-partition the entire block into the labels with bit zero and the labels with bit one. Inductively after pass j the order is nondecreasing by the j+1 low bits; stability preserves the lower-bit order inside each new bit class. After t passes all destination ranks are distinct and fully sorted, so the target block is precisely realized. This is a sequence of permitted forward duplication–loss operations, not a scenario inverted from sorting π toward identity. A block of length one takes zero steps. Every block is independent, untouched by operations on the others. Thus the entire deterministic scenario has length at most

    U_{n,K}=18 (n/K)^2 + ceil(n/K) ceil(log_2 K).                     (9)

It can be constructed in time polynomial in n, K: the target label membership and destination ranks are known, each gather/radix operation is specified by an interval and its binary copy-choice vector, and O(n) elementary array operations suffice per partition even with a simple implementation. The bound (9) itself is O(n²) since K≥2. This returns a finite forward witness for every input target.

Since ceil(n/K)≤2n/K and ceil(log_2 K)≤2 log_2 K for K≥2, (9) proves the upper constant in (1). It also proves that the number of steps of this explicit algorithm has correct mean/worst order thanks to the lower bound on L.

## 6. Sharp missing-regime upper and conclusion

Assume n/log n≪K≪n. Then log_2 K/log_2 n→1; indeed K≥n/log n eventually and K≤n. Also n/K→∞, so ceil(n/K)/(n/K)→1. Since n/K=o(log n), the membership cost 18(n/K)^2 is negligible compared to a_n=(n/K)log_2 n. Therefore (9) gives

    limsup U_{n,K}/a_n ≤1.

By (6), for every fixed δ>0 the probability L<(1−δ)a_n tends to zero, whereas deterministically L≤U. This proves convergence in probability to one for the normalized optimum. The normalized variables are nonnegative and bounded by U/a_n→1, hence converge in every L^r with fixed r>0 by boundedness and convergence in probability. In particular E L~a_n. Squeezing max L between the mean and U proves the diameter statement. The actual scenario length generated is squeezed between L and U, so all the stated asymptotic conclusions hold for that algorithm as well.

This closes the exact missing constant-factor regime identified in the source while determining its leading coefficient without an appeal to the source's upper bound. For K=Θ(n) the uniform order still holds; (2) makes no assertion about an exact leading coefficient at arbitrary nonvanishing width fraction. The near-transition window K~n/log n is also covered by (1), not by a sharp constant. A full exact profile there would require a more refined analysis of the inter-block phase.

## 7. Prior and scope

The upper order and coarse inversion/descents lower bounds are Bouvel–Rossin's established work (Propositions 20–23). Their source explicitly gives the unresolved asymptotic gap in the final §3 paragraph. Their block gathering and ordinary radix duplication strategies are also antecedents. In particular, source §3.1 (PDF p.15, extracted lines 568–573) explicitly contemplates full-width intermediate groups and acknowledges inability to analyze that algorithm. We therefore make no claim of first conceiving larger intermediate groups: the precise forward gathering construction, rigorous full-width finishing estimate (9), counting lower (4), and resulting gap resolution (1)–(3) are the present result. The elementary branching-count argument is a generic information-theoretic device, not a claimed new counting principle. The distinct result is its application to the exact bounded-width problem and the resulting matched leading coefficient. No claim is made regarding their permutation-class basis questions, individual optimization complexity, unrestricted models with reversals, or signed permutation variants.

Exact internal repository query arXiv:0801.2524 returned zero. Conventional indexed independent searches for Bouvel–Rossin counting/lower bound, bounded-width tandem duplication random loss optimal algorithm and n/K missing regime returned the original primary paper and adjacent unconstrained/signed/inverse-operation variants, not an exact matching result. Indexed domain-specific checks for Zenodo, Hexagon, EvidencePress and EulerSolve found no exact match, but indexed coverage is incomplete. Independent direct WRS title/summary screening (catalog approximately 12,447 works) exact arXiv:0801.2524, Bouvel Rossin tandem duplication loss, and bounded width tandem duplication loss all zero, as reported by a separate prior-search worker. These checks are provisional and do not establish universal priority. The exact underlying manuscript (15,191 UTF-8 bytes, SHA-256 e317126fbcdc70ee6aff01490ec5d6405835a746cade0059a4a9f1538ccb02c0) received two independent internal mathematical PASS reviews, supplied as director-review.md (1,751 bytes) and independent-review.md (6,089 bytes, SHA-256 005e46a5c9cfdb813ac739ef1e7740c9572b721ff5ef48a837d833517dc31c5d). This reviewed version changes only status and the additional source-idea attribution; the mathematical statements and arguments are unchanged. These are internal AI reviews, not independent expert acceptance or a formal proof certificate.

Author regression (not a proof): seeded deterministic array implementation of the forward gather and stable binary radix construction tested five random target permutations for every n=2,...,80 and K=2,...,n, 15,800 cases. Every actual window respected the cap, every gather had the required number of marked labels, each final permutation equaled its target and each output cost was within (9). Identity operations were omitted. No biological sequence or other nonmathematical data are involved.
