# Random optimal alphabetic trees: computable uniform dyadic-phase redundancy

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `903dad591a696f70385b0570c514bb970283b87f04589ab385e7130d601e06a5`. No external peer review or settled priority.

Independently internally audited theorem, 26 December 2026. Sebastian Wild, Dagstuhl Report 6(3) 2016, Seminar 16101, §4.3 Open Problem 3, directly primary report page 21–23 extraction https://drops.dagstuhl.de/storage/04dagstuhl-reports/volume06/issue03/16101/DagRep.6.3.1/DagRep.6.3.1.pdf#page=23 asks compute or approximate expected weighted external path length of optimal alphabetic binary tree on uniform simplex weights (uniform spacings, Dirichlet(1,...,1)), particularly redundancy after subtracting entropy. A related same-era question https://cs.stackexchange.com/questions/49896/average-redundancy-in-huffman-or-hu-tucker-codes-on-random-symbol-probabilities reports Monte Carlo values, not a proof. Ordinary optimal alphabetic/Hu–Tucker tree algorithms and classical entropy bounds are prior, not claimed new. Direct source author publications/indexed searches for exact random Dirichlet alphabetic redundancy and asymptotic phase, given exact prior source report, found no identical result; actual math-repo source/title gate independently zero per director. Historical precedence remains provisional; no complete direct specialist archive scan, no peer review. No claim periodic profile is nonconstant or of efficient practical numerical evaluation.

## 1. Statement

Let W_1,...,W_n be iid mean-one exponentials, S_n=sum W_i, and let D_i=W_i/S_n, uniform Dirichlet(1,...,1). Let T range over all full ordered binary rooted trees with n leaves in the prescribed sequence. Write

    A_n(w)=min_T sum_i w_i depth_T(i);
    C_n=E A_n(W), c_n=C_n/n, C_0=C_1=0.

The normalized optimal expected cost E A_n(D) is c_n because S_n and D are independent and E S_n=n. Let L(m) be the lower convex envelope at real m≥0 of all points (s,C_s), s=0,1,...; equivalently the infimum of E C_J over finitely supported nonnegative integer random J of mean m.

There is a continuous, computable, multiplicatively 2-periodic function r:(0,∞)→R, with

    c_n = log_2 n + r(n / 2^floor(log_2 n)) + o(1).        (1)

The o(1) is uniform over all phases. Explicitly, for t∈[1,2],

    r(t)=lim_{j→∞} [L(2^j t)/(2^j t) − log_2(2^j t)].      (2)

The approximants converge uniformly with an effective bound below. Thus for any phase t and desired absolute precision one has a finite certified computation of the asymptotic expected cost. The expected redundancy in the source is

    E R_n = r(n / 2^floor(log_2 n)) + (1−γ)/ln 2 + o(1),   (3)

where γ is Euler's constant. Exact finite C_s are rational and effectively calculable by finite rational-polytope integration, and each L(m) is computable from explicitly finitely many C_s. For fixed rational t, the approximants in (2) are rational apart from the computable log. For real t a computable input, continuity and the piecewise-linear envelopes also give effective evaluation.

More explicitly, for m≥4 and integer b∈[2,m], set

    E_b = b^(−1/4) + sum_{s≥b} s (log_2 s+1)
                  [2 s^(−9) + exp(−sqrt(s)/(720000 ln(s+1)^4))],
    e(m,b)=E_b + b (log_2 b+1)/m
                  + [1+ln m+2 ln 2]/m.

Then for t dyadic rational, m=2^j t≥4,

    L(m)/m − log_2 m − e(m,b) ≤ r(t) ≤ L(m)/m − log_2 m.   (4)

By continuity this holds for all real t∈[1,2], for any fixed integer b with 2≤b≤m (at boundary m=b choose dyadic approximations from above or use the uniform global error below). The series converges effectively, since exp(−sqrt(s)/(720000 ln(s+1)^4)) decays faster than every polynomial; for any desired tail use an effective threshold beyond which sqrt(s)/(720000 ln(s+1)^4)≥10 ln s (by monotonicity of sqrt(s)/ln(s+1)^5 for sufficiently large s). In particular with fixed b_j=floor(2^(j/2)), for m∈[2^j,2^(j+1)] and j≥2, (4) gives uniform error bounded, e.g., by

    E_bj + b_j(log_2 b_j+1)/2^j
       + [1+(j+1)ln2+2ln2]/2^j → 0.                       (5)

Large constants deliberately loose; certified computability, not an efficient numerical method or a numerical value of limiting redundancy. No assertion r nonconstant.

## 2. Two elementary deterministic bounds

For positive w, W=sum w_i. Any optimal ordered full binary tree has, for each leaf of weight w,

    depth ≤ 2 log_2(W/w)+2.                              (6)

To prove this, look along the root–leaf path and take an ancestor with grandchild G on that path, provided G is internal. In a left-left configuration ((G,H),B), replacing the tree locally by (G,(H,B)) is ordered, and optimality forces w(G)≤w(B), by comparing weighted depth differences w(G)−w(B). Mirror for right-right. In left-right, current ((H,G),B), G=(D,E); replacing by ((H,D),(E,B)) gives old cost−new cost w(D)+w(E)−w(B)=w(G)−w(B), so same inequality. Right-left mirror. Thus the ancestor contains weight at least 2 w(G). Apply along even levels up to the deepest even internal ancestor on the leaf path: if depth is ℓ≥1, there are floor((ℓ−1)/2) such steps and W≥2^floor((ℓ−1)/2) w. Rearranging gives (6); root leaf ℓ=0 trivial. All rotations retain leaf order, internal subtrees unchanged.

For expectation, classical prefix-code entropy lower and a balanced tree with maximum depth ceil(log_2 s) upper give for s≥1,

    log_2 s−2 ≤ c_s ≤ log_2 s+1.                       (7)

More precisely E H(D)=(H_s−1)/ln2, with H_s harmonic number. For n≥2 the marginal D_1~Beta(1,n−1); differentiation of the Beta integral gives E[D_1 ln D_1]=(1−H_n)/n. n=1 immediate. Kraft inequality (or log-sum inequality) yields A_s(D)≥H(D); H_s≥ln s gives lower in (7). For upper, a full tree with s leaves and max depth ceil(log_2 s) exists by contracting disjoint bottom sibling pairs of a complete binary tree with next-power-of-two leaves. This also gives c_s≤ceil(log_2 s).

## 3. Uniform expected cost deviation over all possible intervals at a site

This step allows a random optimal-tree partition to choose favorable blocks; unconditional independence of those selected blocks must not be assumed.

For each independent exponential length-s block, s≥2, clamp every weight X to [s^-10,10 ln(s+1)], obtaining Xhat, and let Ahat_s=A_s(Xhat). Probability some coordinate changes is at most 2s^-9. The loss/gain in objective is bounded in absolute value by (s−1) sum_i |X_i−Xhat_i|: all full n-leaf trees have depths≤s−1. Since E(X−10 ln(s+1))_+=(s+1)^-10 and E(s^-10−X)_+≤(s^-10)^2/2, it follows that

    |E Ahat_s−C_s| ≤ 2s^-8 ≤ (1/2)s^(3/4).

On clamped vectors W/w≥1 and ≤10s^11 ln(s+1)≤10s^12. Bound (6) shows every optimizing depth≤40 log_2(s+1) for s≥2. If one coordinate changes while all vectors remain clamped, objective difference is at most that depth times coordinate change: evaluate optimal trees for each vector in the other, then bound both signs. Coordinate range length≤10 ln(s+1). Thus bounded difference for Ahat_s is at most 400 log_2(s+1) ln(s+1)≤600 ln(s+1)^2. McDiarmid one-sided inequality gives

    P(C_s−A_s(X)>s^(3/4))
     ≤ 2s^-9 + exp(−sqrt(s)/(720000 ln(s+1)^4)).        (8)

Indeed if no clamping change, failure implies E Ahat_s−Ahat_s≥s^(3/4)/2 and exponent 2*(s^(3/4)/2)^2/[s*(600 ln^2)^2]=sqrt(s)/(720000 ln^4).

For a finite iid exponential sequence length n and site i, let Y_i(b) be the largest of (C_s−A_s(W_I))_+/s over all contiguous intervals I containing i with |I|=s≥b (empty collection max0). There are at most s such intervals of each length, and each marginal has the distribution in (8). Their overlap/dependence is immaterial. If all intervals satisfy threshold, Y_i(b)≤b^-1/4; for failures, bound deficit/s≤C_s/s≤log_2 s+1 because A_s≥0. Taking expectation via a union/sum bound proves

    sup_{n,i} E Y_i(b) ≤ E_b.                            (9)

Consequently for *any adaptive partition* of the sequence into disjoint contiguous blocks, the aggregate shortfall C_s−A_s of blocks of length≥b is at most sum_i Y_i(b) pathwise: on any such block choose its common normalized shortfall, each of its sites has Y_i at least that quantity. Taking expectation bounded by n E_b. Blocks of length below b each have shortfall at most b(log_2 b+1) deterministically by (7). This does not condition on the selected blocks or incorrectly treat them as independent.

## 4. Cutting an arbitrary optimal tree, and comparison to a deterministic block law

Fix integers n≥1, k≥0, q=2^k≤n, write m=n/q. Cut an optimal random tree at level k: nodes exactly at this depth root the (nonempty) blocks beneath them; each original leaf at smaller depth becomes a singleton block. Embed into q ordered slots by padding any early leaf to depth k along a chain carrying that leaf and leaving other slots empty. Reading ordered slots from left to right gives a partition of the original sequence into q contiguous blocks, possibly empty. This is a combinatorial padding operation, not a full binary code with zero-weight real or sampled symbols; bookkeeping only. If a subtree were suboptimal on its block, replacing with an optimal block tree would improve global cost, so for some such adaptive lengths s_j with sum n,

    A_n(W) = k S_n + sum_{j=1}^q A_{s_j}(W_{I_j}) − P,

where P=sum_{leaves depth<k} (k−depth) W_leaf≥0. Empty block cost0. Bound expected P by summing at each depth level j<k the total weight of leaves of depth≤j; Kraft gives at most 2^j such leaves. For any L≤n, expected sum of L largest iid Exps is at most

    integral_0^∞ min(L,n e^-u) du = L(1+ln(n/L)),

because number above u has expected n e^-u and expectation of its truncation at L ≤ min(L, n e^-u). Thus

    E P ≤ sum_{j<k} 2^j(1+ln(n/2^j))
        ≤ q(1+ln m+2 ln2),

using sum_{l≥1}2^-l=1 and sum l2^-l=2. This estimate remains valid even for adaptive early leaves.

Use (9) for long blocks and deterministic small-block shortfall for at most q blocks, then the definition of convex envelope pathwise: sum C_{s_j}≥q L(m). Divide by n and E S_n=n. The exact finite inequality is

    c_n ≥ k+L(m)/m−e(m,b).                              (10)

Conversely take any deterministic sizes s_j≥0 integers with sum n. Complete top tree depth k, place each block's optimal ordered subtree in its slot, prune empty slots and contract unary nodes. This never increases real-leaf depths; cost≤k S_n+sum A_{s_j}. Thus

    c_n ≤ k+ [min_{sum s_j=n} sum C_{s_j}]/n.           (11)

No independence needed for the upper expectation beyond blocks deterministic; all sizes have standard exponential marginals. The min is over q nonnegative block sizes including empty.

## 5. Exact finite convex envelopes and upper rounding

Fix m≥1 real; define j=ceil(2m) and U=j(log_2 j+1)/(j−m). Choose integer R>max(j,2^(U+2)). Consider convex hull lower boundary of points (s,C_s), s=0,...,R, at m. It is finite, lies≥0, and admits a supporting affine line as m interior of [0,R]. Any supporting line a x+d there has a≤[C_j−h(m)]/(j−m)≤U, while d≤C_0=0. For any integer s>R, (7) gives C_s≥s(log_2 s−2)>U s≥a s+d. So the same line lies below every omitted point. Finite lower hull therefore equals full L(m). Explicit cutoff uniform m in any compact subinterval [1,M]: e.g. j choose instead ceil(2M), then j−m≥j−M, use U=j(log_2 j+1)/(j−M), choose corresponding R. L continuous convex on (0,∞) by finite hull locally.

At most two hull endpoint sizes u≤m≤v, u,v in [0,R], attain L(m) by linear interpolation (including equal single integer size). For q with qm=n integer, choose floors of the two multiplicities q p and q(1−p), p=(v−m)/(v−u) if u<v. Number of remaining slots is either 0 or1. In the one-slot case remaining integer size is frac(qp)u+frac(q(1−p))v∈[u,v], hence ≤R. Consequently deterministic minimum in (11)≤q L(m)+B_R, B_R=max_{0≤s≤R} C_s≤R(log_2 R+1). This bound also holds if m integer and a single size. Together for all q=2^k,

    L(m)/m−log_2 m−e(m,b)
       ≤ c_n−log_2 n
       ≤ L(m)/m−log_2 m+B_R/n.                       (12)

This finite inequality is useful even without the limit.

Exact C_s computation: enumerate all full ordered s-leaf trees; each depth vector is integer. On the normalized simplex, optimum is pointwise minimum of finitely many integer-coefficient linear forms. For each distinct depth vector, region where its form is minimum is a rational polytope obtained by intersection of finitely many rational halfspaces. Distinct forms tie on null boundaries on the simplex unless identical there, in which case merge the forms. Triangulate each full-dimensional rational polytope into rational simplices; exact volumes and integral of its linear form are rational when parameterized by first s−1 simplex coordinates and the final coordinate by normalization (uniform density (s−1)!). Sum and multiply by s. Lower-dimensional cells measure zero. Thus rational C_s exact, finitely terminating (potentially impractical). For s=0,1 zero. The finite envelope follows by rational lower-hull arithmetic. Consequently (12) gives a certified numerical finite computation given any m approximable and desired tolerance, no Monte Carlo assumption.

## 6. Existence, phase continuity, effective approximation, redundancy

For positive dyadic rational t, n=t 2^K integer for all large K. The sequence C_{2n}≤2C_n+2n by concatenating independent n-leaf blocks under a root, so c_{2n}−log_2(2n)≤c_n−log_2 n. By (7), bounded below, the limit r(t) exists along this sequence. Shifting K shows r(2t)=r(t).

Fix t∈[1,2] dyadic and j≥2, m=t 2^j, b≤m integer and take n=t 2^K, q=2^(K−j), then apply (12) and let K→∞. This proves (4) on dyadics, with uniform bound (5) on all such t. Define continuous approximants g_j(t)=L(t2^j)/(t2^j)−log_2(t2^j) on [1,2]. For two indices j,j', the difference |g_j−g_j'| on dense dyadic t is at most their error bounds (5) sum because both approximate r(t). By continuity of both, same bound on all real t∈[1,2]. Thus uniformly Cauchy, yielding continuous uniform limit r extending its existing dyadic definition; endpoint equality r(1)=r(2), extend multiplicatively periodically. This proves formulas (2),(4),(5), with (4) real by continuous extension on m≥b. The global uniform error is computable as specified after (4), so r continuous and computable, regardless of whether it is constant. This is significantly stronger than mere subsequence convergence or asymptotic root cost order.

For arbitrary growing n, let K=floor(log_2 n), t=n/2^K∈[1,2), fix j (then K≥j), q=2^(K−j), m=t2^j. Apply (12) with uniform R for this compact m range and uniform b=floor(2^(j/2)). First send n→∞ uniform in resulting t at fixed j (upper B_R/n→0), then j→∞; approximate g_j uniformly to r by (5). This proves (1) with uniform phase o(1). Finally expected entropy exact formula (H_n−1)/ln2=log_2 n+(γ−1)/ln2+o(1), yielding (3).

The source sought expected cost or approximate expected redundancy for random, not deterministic equal weights. The present theorem supplies exact finite rational calculation plus an effective full asymptotic phase law, including a uniform certified error to a finite block-envelope computation. It does not establish r is constant/nonconstant, a simple closed expression, or practical runtime; the error constants here are conservative. No claim about unweighted ordinary BST internal keys, Huffman rather than alphabetic optimum, non-iid weights, or external priority.
