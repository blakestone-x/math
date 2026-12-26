# Optimal alphabetic trees under general iid finite-entropy weights: uniform phase and strong law

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `eac1914b4ccaa356c71a05ad3c9317511e04896ebe10de26891714f52fcb578c`. No external peer review or settled priority.

Independently internally audited companion, 26 December 2026. Main exact Dirichlet source SHA903dad591a696f70385b0570c514bb970283b87f04589ab385e7130d601e06a5 (15530B), answers Wild Dagstuhl 2016 §4.3 Open Problem 3 for exponential normalized weights. This companion broadens the stochastic geometry to all iid nonnegative weights with natural finite entropy moment, including every finite (1+δ) moment, no lower-tail condition or strict positivity. Prior conventional source gate as main; no first-priority claim, and not claiming a separate named problem. Standard prefix entropy inequalities and bounded differences prior. No numerical universality of phase across distributions or nonconstancy.

## 1. Full theorem

Let X_i≥0 be iid, E X=1, E[X ln_+ X]<∞. For a fixed sequence length n let

    A_n(X)=min over full ordered binary trees T of sum_i X_i depth_T(i),
    S_n=sum X_i, C_n=E A_n(X), c_n=C_n/n,
    L(m)=lower convex envelope at m of (s,C_s), s=0,1,...,

with empty and single-leaf optimum C_0=C_1=0. Let P_i=X_i/S_n when S_n>0; on all-zero sample set normalized cost and entropy zero by convention (probability p_0^n→0). Then there is a continuous function r_X on (0,∞), r_X(2t)=r_X(t), with

    c_n = log_2 n + r_X(n/2^floor(log_2 n))+o(1),
    E A_n(P) = log_2 n + r_X(n/2^floor(log_2 n))+o(1),
    E [A_n(P)−H(P)] = r_X(n/2^floor(log_2 n))+E[X log_2 X]+o(1),

all error terms uniform over dyadic phases. For the natural nested infinite iid sequence X_i, almost surely,

    A_n(P)−log_2 n−r_X(n/2^floor(log_2 n)) →0,
    A_n(P)−H(P)−r_X(n/2^floor(log_2 n))−E[X log_2 X] →0.

Here 0 log0=0. For independently sampled triangular rows, expectation and convergence in probability still hold, not claiming the almost-sure version under only this moment unless array coupling nested.

The phase formula is r_X(t)=lim_{j→∞}[L(2^j t)/(2^j t)−log_2(2^j t)] uniformly t∈[1,2]. This is a law-dependent phase function, not asserted constant or nonconstant. General finite C_s need not be rational or computable. Given computable finite C_s (e.g. effective Wasserstein-1 discrete approximations of law) and an effective tail-entropy modulus, the same explicit envelope/error proof below makes the phase computable. No algorithm claim for arbitrary abstract law.

## 2. Entropy bounds and concentration on all intervals at a site

Let K=E[X log_2 X] finite and ≥0 by Jensen. Deterministically, unnormalized cost ≥S log_2 S−sum X_i log_2 X_i by normalized prefix-code entropy lower (zero leaves allowed, Kraft still valid; define 0 ln0=0). Convexity, E S_n=n and finite E S_n ln_+ S_n by Jensen for S_n/n yield

    log_2 n−K ≤ c_n ≤ ceil(log_2 n)≤log_2 n+1.

The upper uses balanced tree with max depth ceil(log_2 n), and holds also pathwise for A_n/S_n. This replaces (7) of exponential parent. The parent deterministic rotation depth bound (6), reproduced for clarity: along each path two-level segment with internal grandchild G, permissible single rotation if outer grandchild, double rotation if inner grandchild G=(D,E) (e.g. ((H,(D,E)),B)→((H,D),(E,B))), shows weight G≤outer sibling B. Thus ancestor weight≥2 weight G; every two levels until last internal ancestor gives depth≤2log_2(S/w)+2 for positive leaf weight in every optimum. This is used only for clamped positive inputs.

For each length s≥2, clamp every coordinate to [s^-4,s^{1/8}], denote vector Xhat. Bounds for original versus clamped optimal costs:

    A_s(X) ≥ A_s(Xhat)−s^-2,                              (13)
    A_s(X) ≤ A_s(Xhat)+20 log_2(s+1) sum_i (X_i−s^{1/8})_+ . (14)

For (13), first upper-clamp, decreasing all weights, then lower-clamp, increasing each by at most s^-4. Max depth ≤s−1 in any tree, so objective increase ≤s² s^-4. For (14), evaluate a clamped optimal tree at original weights, ignore negative differences. Its total clamped weight ≤s^(9/8), min weight≥s^-4, so rotation bound gives every optimal depth≤2 log_2(s^(41/8))+2≤20 log_2(s+1). Same reasoning gives bounded difference per clamped coordinate replacement by at most 20 s^{1/8} log_2(s+1)≤30 s^{1/8} ln(s+1). Let

    d_s=20 log_2(s+1) E(X−s^{1/8})_+.

By (14), C_s−E A_s(Xhat)≤s d_s; also E A_s(Xhat)−C_s≤s^-2 from (13). For s≥2,

    d_s ≤ 400 E[X ln_+X; X>s^{1/8}],

since on tail ln X≥(ln s)/8 and 160 ln(s+1)/(ln2 ln s)≤400. Thus d_s→0, irrespective how slowly tail decays.

McDiarmid one-sided on independent clamped coordinates yields directly

    P((C_s−A_s(X))/s > d_s+s^-3+s^-1/8)
       ≤ exp(−sqrt(s)/(450 ln(s+1)^2)).               (15)

Indeed from (13) the deviation implies E Ahat_s−Ahat_s >s^(7/8). Bounded difference sum squares ≤900 s^(5/4) ln(s+1)^2, yielding exponent 2s^(7/4)/(900 s^(5/4)ln²). Two-sided same with factor2 for clamped variable. No probability that all original weights lie in clamp needed; this is crucial for heavy tails or atom zero.

For b≥2 define

    E_X(b)=400 E[X ln_+X; X>b^(1/8)] + b^-3+b^-1/8
             + sum_{s≥b} s(log_2 s+1)
                       exp(−sqrt(s)/(450 ln(s+1)^2)) →0.

For any finite iid sequence, any site i and intervals I containing i with |I|=s≥b, let Y_i=max_I (C_s−A_s(X_I))_+/s, empty max0. At most s intervals of size s; use (15) and deterministic bound C_s/s≤log_2s+1 on failure. Thus E Y_i≤E_X(b) uniformly in n and i. Every adaptive contiguous partition of the sequence into q blocks has aggregate expected downward objective discrepancy at most

    n E_X(b) + q b(log_2 b+1).

Indeed every block size≥b charges its shortfall uniformly among its sites, each bounded by Y_i, and small blocks have deterministic shortfall ≤b(log_2 b+1) each. No independence after adaptive selection is used.

## 3. Adaptive top-tree padding under finite entropy moment

Cut an optimal ordered tree at depth k, q=2^k≤n, m=n/q. Pad earlier leaves to depth k with empty slots, yielding q contiguous blocks, possibly empty. As in the main proof (local optimality of each subtree), cost

    A_n(X)=k S_n + sum block A_{s_j}(X_Ij) − P,

where P=sum_{leaves depth<k}(k−depth)X_leaf. This identity holds even with zero weights, since replacement by minimum subtree cannot lower total optimal cost. At each level j<k, at most 2^j leaves of depth≤j by Kraft. Thus P≤sum_{j<k}(sum largest 2^j of original n weights). For arbitrary L≤n and u>0, expected sum of top L ≤n E[X;X>u]+L u, simply by splitting large/small coordinates. At j=k−l, l≥1, choose u=√(m 2^l). Then E P/n ≤sum_{l≥1} [E(X;X>√(m2^l))+(m2^l)^-1/2]. By Tonelli the first term sums ≤(2/ln2)E[X ln_+(X/√m)] (number of positive integers l strictly below 2 ln(X/√m)/ln2) and second sum = m^-1/2/(√2−1). Therefore

    E P/n ≤ p_X(m):=(2/ln2)E[X ln_+(X/√m)]
                            +m^-1/2/(√2−1) →0.

Dominated convergence uses finite entropy moment; no higher moment required. This is the correct padding control even if many early leaves have unusual selected high weights.

## 4. Convex-envelope squeeze and uniform phase

For every q=2^k and n=mq integer, m≥2, b∈[2,m] integer, expectation of adaptive block discrepancy above gives finite lower

    c_n−log_2 n ≥ L(m)/m−log_2 m
       − e_X(m,b),

where e_X(m,b)=E_X(b)+ b(log_2 b+1)/m +p_X(m). Upper by assigning deterministic contiguous blocks to complete top tree and pruning empty/unary slots gives c_n≤k + min_{sum s_j=n}sum C_sj / n. To compare with L(m), fix a compact m interval [a,M] with a>0; choose integer j> M and U=j(log_2 j+1)/(j−M). For R>max(j,M,2^(U+K)), finite lower hull of (s,C_s) for s≤R at any m∈[a,M] has supporting affine line ax+d with slope a≤U, intercept d≤0 because (0,0) included. For s>R, entropy lower gives C_s≥s(log_2s−K)>Us≥as+d. So finite hull equals full L(m). Mixture of at most two integer sizes ≤R realizes each L(m); round their q multiplicities down and fill remaining slot (at most one) with remaining integer size ≤R. Thus upper at most L(m)/m−log_2 m+B_R/n for B_R=max_{s≤R} C_s. Hence exact two-sided squeeze

    L(m)/m−log_2 m−e_X(m,b)
       ≤ c_n−log_2 n ≤ L(m)/m−log_2 m+B_R/n.         (16)

The envelope L continuous convex on positive m, finite reduction locally. For computability if K not known exactly, any computable upper bound on it suffices to choose R; given effective tail entropy and law data, can compute K by truncations. C_s computable from effective W1 approximation because A_s globally Lipschitz in weights with coordinate depth bound s−1, hence coupling error E≤s(s−1) W1 distance. Finite lower-hull numerical error at m bounded by max input cost error, so no exact rationality required for computable general law.

For dyadic rational t>0, concatenation C_{2n}≤2C_n+2n implies bounded decreasing c_{t2^j}−log_2(t2^j) along large j; hence r_X(t) exists, r_X(2t)=r_X(t). Set m=t2^j, t∈[1,2] dyadic, n=t2^K, q=2^(K−j). Send K→∞ in (16). This bounds r_X(t) between L(m)/m−log_2 m−e_X and same without error. Choose b_j=floor(2^(j/2)), j≥2; error goes uniformly to0 since m≥2^j, p_X nonincreasing and E_X(b_j)→0. Approximants continuous on [1,2], uniform Cauchy by density of dyadics and common uniform error. They converge to continuous r_X, matching dyadic limits and closing endpoints. Extend periodically. For arbitrary n, t=n/2^floor(log_2 n), fix j and use (16) with m=t2^j and uniform finite cutoff R for [2^j,2^(j+1)], then n→∞, then j→∞. This proves uniform phase approximation for c_n. Effective if tail modulus, finite C_s and K computable; otherwise existence theorem only.

## 5. Normalized cost expectations and strong almost-sure version

Need normalization carefully since total S_n and normalized weights are not generally independent. For any n, pathwise A_n(P)≤ceil(log_2 n), A_n(X)=S_n A_n(P) including all-zero convention. Thus

    |E A_n(P)−c_n| ≤ ceil(log_2 n) E|S_n/n−1|.

Truncate X at √n. The variance of X∧√n is ≤E[(X∧√n)^2]≤√n E X=√n. Consequently E|S_n/n−1|≤n^-1/4+2 E[X;X>√n]. Multiplying by ln n gives o(1) because ln n E[X;X>√n]≤2 E[X ln_+X;X>√n]→0. This establishes the expected normalized cost asymptotic.

For actual nested iid sequence, two-sided clamped McDiarmid gives sum_n P(|Ahat_n−E Ahat_n|>n^(7/8))<∞, from explicit bound after (15) (no assumption cross-n independence). By Borel–Cantelli and |E Ahat_n−C_n|/n≤max(n^-3,d_n)→0, (13) plus (14) yield |A_n(X)−C_n|/n→0 almost surely: the upper extra is at most

    20 log_2(n+1)/n sum_i X_i 1_{X_i>n^(1/8)}
      ≤400/n sum_i X_i ln_+X_i 1_{X_i>n^(1/8)} →0 a.s.

Last step: for each fixed T and sufficiently large n, empirical average dominated by average of iid integrable X ln_+X 1_{X>T}, whose limsup equals its expectation by SLLN. Send T→∞ on simultaneous full event over integer T. Lower extra n^-2 negligible. This does not use a nonexistent higher moment.

To transfer to normalized random cost, prove ln n |S_n/n−1|→0 a.s. with a smaller truncation height n^(1/8). Hoeffding for independent X∧n^(1/8) yields

    P(|n^-1 sum_i (X_i∧n^(1/8))−E(X∧n^(1/8))|>n^-1/8)
      ≤2 exp(−2 n^(1/2)),

since exponent 2 n² n^-1/4/(n n^1/4)=2 n^1/2. Summable. Tail correction multiplied ln n tends0 almost surely by same empirical tail-entropy argument; expectation correction bounded by 8 E[X ln_+X;X>n^(1/8)]. Hence log n times normalized difference vanishes. As A_n(P)≤ceil log2 n,

    |A_n(P)−A_n(X)/n|≤ceil(log_2 n)|1−S_n/n|→0 a.s.

Combining with A_n(X)/n−c_n→0 proves actual normalized cost phase law. Convergence in probability for row-wise iid triangular sequences follows from the same one-row probability estimates and Markov upper tail correction (no nested SLLN required).

## 6. Expected and actual entropy

For S_n>0,

    H(P)=log_2 S_n− [sum_i X_i log_2 X_i]/S_n.

SLLN of X and X ln X (negative part bounded by 1/e) gives H(P)−log2 n→−K almost surely on nested sequence; S_n>0 eventually almost surely. To get mean convergence without relying on uniform integrability of H(P)−log n, use unnormalized entropy E[S_n H(P)]/n. Its difference from E H(P) is bounded by log_2 n E|S_n/n−1|→0 already shown, since 0≤H(P)≤log_2 n. Set Y_n=S_n/n. Exact identity including all-zero convention:

    E[S_n H(P)]/n = log_2 n + E[Y_n log_2 Y_n] − K.

Y_n→1 almost surely, and E[Y_n ln Y_n]→0. Indeed g(y)=y ln y+1/e≥0 convex on y≥0, g(Y_n)≤n^-1 sum_i g(X_i), whose averages uniformly integrable because g(X) integrable (truncate at fixed large threshold, bounded part + tails uniformly small in L1). Thus g(Y_n) uniformly integrable and expectation tends g(1). This yields E H(P)=log_2 n−K+o(1). Subtract expected and actual cost phases to obtain claimed redundancy. For normalized exponential law K=(1−γ)/ln2, consistent with exact Dirichlet theorem. No claim normalized law Dirichlet for nonexponential X.

This general phase/certification argument depends essentially on ordering through deterministic alphabetic rotations and contiguous partitions. It resolves general iid finite-entropy-moment random weight asymptotic at uniform additive scale, no comparison to arbitrary Huffman permutations or non-iid sequences. Historical priority provisional; main source only uniform simplex.
