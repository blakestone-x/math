# Exact discounted branching-random-walk boundedness for all finite-mean offspring, via ancestral chains

Two independent internal mathematical/source audits passed, with mandatory major prior correction. This is a deterministic-by-generation discount theorem, not the unrestricted random-edge-discount RDE problem.

## 1. Source, prior and theorem

Zhenyuan Zhang, *Boundedness of discounted branching random walks via generic chaining*, arXiv:2602.18919v1 (21 February 2026), https://arxiv.org/pdf/2602.18919. Theorem1(i) proves a.s. boundedness for IID increments with E|Y|^{1/H}<∞, offspring Z with mean m>1 and E Z^q<∞ for some q>max{1/H,1}; Thm1(ii) unboundedness assumes no leaves, E Z log Z<∞, and E|Y|^{1/H}=∞. Proposition2 gives finite expected supremum for H<1 under the higher offspring moment. They explicitly credit Athreya 1985 and Aïdékon–Hu–Shi. We retain the exact source model and give an exact Seneta–Heyde weighted criterion, with direct conditional ancestral-chain proof and signed countable-ray necessity. The later Skiredj–Berrada result, credited below, already removes higher offspring moments for ordinary critical-moment sufficiency and gives the positive LlogL case and a sparse counterexample.

Mandatory direct earlier source: Abderrahman Skiredj and Ismail Berrada, *Persistent occupation and critical marked sums on branching random walks*, arXiv:2610.33897v1 (24 Oct 2026), https://arxiv.org/html/2610.33897v1 Theorems 2.7, 2.10 and 2.11, §§9, 15, already prove nonnegative finite-critical-moment sufficiency without higher offspring moments, positive LlogL necessity on survival, and a sparse bounded law with infinite nominal critical moment when LlogL fails (even vanishing critical power tail). Applying their nonnegative result to |Y| gives signed absolute ordinary sufficiency. These are exact prior results in the corresponding regime, not new claims. The exact Seneta–Heyde weighted iff for all mark laws in the failed-LlogL case and signed countable-ray necessity at that weighted criterion are the distinct contribution, subject to external priority review. Earlier source: K.B. Athreya, *Discounted branching random walks*, Adv. Appl. Probab.17 (1985), direct https://www.cambridge.org/core/journals/advances-in-applied-probability/article/abs/discounted-branching-random-walks/84D10C618549CBFA8D38E6DF79553047 gives tail exponent strictly above critical for nonnegative no-leaf fixed discount. Aïdékon–Hu–Shi arXiv:2409.01048v2 https://arxiv.org/pdf/2409.01048, journal DOI10.1007/s10114-026-4459-4 online15Jun2026, Thm1.3 strict-exponent result for random BRW discounts under their hypotheses, not this full critical deterministic-discount all-offspring law. Aldous–Bandyopadhyay *A survey of max-type recursive distributional equations*, Ann. Appl. Probab.15 (2005), 1047–1110, Open Problem31 https://projecteuclid.org/journals/annals-of-applied-probability/volume-15/issue-2/A-survey-of-max-type-recursive-distributional-equations/10.1214/105051605000000142.pdf#page=28 asks a general random-discount condition, so our theorem is a full classification only of the deterministic geometric discount specialization; no full Open Problem31 claim. Current exact title/ID, WRS/LTS indexed queries and live math repo exact2602.18919 yielded no matching chain/SH criterion. Priority provisional, classical Seneta–Heyde and Kesten–Stigum credited.

Let T be an ordinary GW tree with IID nonnegative integer offspring Z, 1<m=EZ<∞. On each vertex v at depth k≥1 place independent IID real marks Y_v, independent of the tree. Fix H>0, set a_v=m^{-Hk}|Y_v|. Assume E log(1+|Y|)<∞ (weaker than source positive moment, ensuring each fixed ray's series converges a.s.). For a ray t from root to infinity define X_t=Σ_{k≥1} m^{-Hk}Y_{t_k}. Extinction convention: empty boundary bounded with sup=0.

Let c_k>0 be a classical Seneta–Heyde norming, with

    c_{k+1}/c_k→m,    Z_k/c_k→W a.s.,
    0<W<∞ on survival; W=0 on extinction.

Such norming exists for every finite supercritical mean, uniquely up to asymptotic constant. Direct standard reference Lyons–Peres, *Probability on Trees and Networks*, https://rdlyons.pages.iu.edu/prbtree/book_pb.pdf p593, also Rousselin thesis https://scbd-sto.univ-paris13.fr/internet/ederasme_th_2018_rousselin.pdf#page=68. Classical Kesten–Stigum allows c_k=m^k if E Z log^+Z<∞; if this fails, c_k/m^k→0 by martingale degeneration and positive Seneta–Heyde limit. These are prior dependencies.

Then exact criterion is

    P0 := Σ_{k≥1} c_k P(|Y|>m^{Hk}) <∞.                      (1)

If (1) holds, almost surely the series of absolute values converges uniformly over all rays, and even over all finite root-to-vertex paths in the uniform-tail sense; in particular sup_t|X_t|≤sup_t Σ a_{t_k}<∞, and the boundary path-value function is continuous in usual ray ultrametric. If (1) fails, almost surely on survival the supremum of |X_t| over a COUNTABLE tree-determined family of canonical rays is infinite, all those individual series converging. Thus no ambiguity about versions on exceptional random rays. The theorem includes arbitrary extinction probability and heavy offspring subject to finite mean, arbitrary signs of Y, and no regular variation. When E Z logZ finite, (1) iff E|Y|^{1/H}<∞, completing the critical classification with weak offspring assumptions. When E Z logZ infinite, (1) can hold even with infinite stated mark moment; an explicit construction given below.

## 2. Conditional chain-count upper bound

We first work on a fixed tree with |T_k|≤C_T c_k for all k, as holds a.s. by the norming limit and finite initial generations. Let p_k(u)=P(|Y|>u m^{Hk}), and

    A(u)=Σ_k c_k p_k(u),    B(u)=Σ_k p_k(u).

Suppose A(1)=P0<∞. Since c_{k+1}/c_k→m>1, c_k eventually grows geometrically and is bounded below away from zero, so B(1)<∞. Choose any constant M>m. Then there exists C with c_{k+r}≤C M^r c_k for all k≥1,r≥0: ratio ≤M eventually, and finitely many early factors give a common multiplicative constant. Also Σ_{k≤r} c_k≤C' M^r. For 0<u≤1 choose r=ceil(log(1/u)/(H log m)). For k>r, u m^{Hk}≥m^{H(k−r)}, hence p_k(u)≤p_{k−r}(1). Therefore

    B(u)≤r+B(1),    A(u)≤C M^r(1+A(1)).                   (2)

Thus at u_j=2^{-j}, j≥0, B(u_j)=O(j+1), A(u_j)≤C exp(C' j). All constants deterministic except C_T in tree-size bound.

For any integer h≥1, count strictly increasing ancestral chains of h marked vertices on a common root-to-vertex path, each having a_v>u. Condition on the tree. For every sequence of depths 1≤k_1<...<k_h, each vertex at k_h determines exactly one chain (its ancestors at earlier chosen depths), and all distinct marks are independent. Expected chain count is

    Σ_{k_h≥h} |T_{k_h}| p_{k_h}(u)
        Σ_{1≤k_1<...<k_{h−1}<k_h} ∏_{i=1}^{h−1} p_{k_i}(u)
     ≤ C_T A(u) B(u)^{h−1}/(h−1)!.                         (3)

This is just expansion of the elementary symmetric sum in independent probabilities; no assumption about sibling dependence in subtree sizes or growth along an individual ray. Countable sums nonnegative, justified by Tonelli. If any finite or infinite path has ≥h marks above u, one such finite chain exists, so Markov bounds that event by (3). Choose h_j=ceil(K(j+1)) with K sufficiently large independent of tree. Using (2) and (h−1)!≥((h−1)/e)^{h−1}, right-hand side at u_j ≤C_T C e^{-2j} for all large j, since h_j proportional j and choosing K≫B coefficient offsets the exponent of A(u_j). Hence Borel–Cantelli, conditionally on every such tree, yields

    sup_paths #{v on path : a_v>2^{-j}} ≤ K(j+1)+1

for all sufficiently large j, a.s. in marks. For each fixed j, expected total count of marks above 2^-j in entire tree ≤C_T A(2^-j)<∞, so these marks are globally finite a.s. Extend the path-count bound to all j with a finite random multiplicative constant C_ω by increasing it over finitely many exceptional j.

Now split weights ≤1 into bins (2^{−j−1},2^{−j}], j≥0. For every path, the total weight in such bin is at most 2^{-j} times the count above 2^{-j−1}, uniformly bounded by C_ω 2^{-j}(j+2). Sum finite. Weights >1 are globally finitely many and each finite. Thus every path's absolute sum uniformly bounded. Moreover for any J, the total contribution of weights ≤2^-J on any path is bounded by C_ω Σ_{j≥J} 2^-j(j+2)→0. Since all globally larger weights occur at finitely many depths, beyond a random finite depth they disappear. This proves uniform absolute tail convergence on all paths. Finite partial sums are continuous in the boundary ultrametric and the uniform limit is continuous. No symmetrization or generic chaining needed.

Integrating conditional probabilities over tree proves the claimed a.s. sufficiency. In particular when the standard critical mark moment is finite one may take c_k=m^k as an upper size bound even without E ZlogZ: Z_k/m^k is a nonnegative martingale with a.s. finite supremum, and the same argument. The complete SH criterion is sharper.

## 3. Necessity on survival, with signs and countable rays

Suppose P0=∞. Divergence is unchanged by replacing threshold multiplier 1 by any fixed u>0: for u≤1 trivial monotonicity, for u>1 choose integer r with m^{Hr}≥u, so p_k(u)≥p_{k+r}(1). For fixed r, ratios c_{k+r}/c_k bounded above and below by positive constants by norming. Thus Σ c_k p_k(u)=∞.

Let I_k be number of generation-k vertices having infinite descendant trees. Given the tree through generation k (before its descendant offspring), I_k conditional Bin(Z_k, s), where s=P(survival)>0, by independent subtrees. Standard binomial Chernoff yields, for any fixed ε>0, P(|I_k/Z_k−s|>ε,Z_k≥b^k)≤2exp(−c_ε b^k), where 1<b<m. Since c grows at ratio m and W>0, Z_k≥b^k eventually on survival. Borel–Cantelli over k and a countable ε sequence yields I_k/Z_k→s a.s. on survival. Therefore I_k/c_k→sW>0 a.s. on survival.

Condition on a surviving tree satisfying these bounds. For each positive integer u, the sum over immortal vertices of probabilities a_v>u equals Σ I_k p_k(u)=∞. Marks are independent, so by Borel–Cantelli infinitely many such marks occur, simultaneously each integer u. Thus sup a_v over immortal vertices infinite a.s.

The last fact immediately gives unbounded positive sums for nonnegative Y. For arbitrary signs, we prove a stronger, version-safe statement. For each immortal vertex v choose a single infinite canonical ray t(v) through v depending only on tree, e.g. lexicographically first immortal descendant at each successive level using offspring ordering. These countably many rays exist for locally finite tree. For each ray fixed given tree, its sum is absolutely convergent a.s. in marks: E log(1+|Y|)<∞ implies Σ_k P(|Y|>m^{Hk/2})<∞ by integral comparison, so almost surely eventually a_{t_k}≤m^{-Hk/2}. Intersect countably many to get simultaneous convergence. Let M_T=sup_v |X_{t(v)}|, a measurable countable supremum. This is a legitimate lower bound for the source process even if exceptional other random rays have no convergent series.

First assume Y symmetric. Condition on tree and all magnitudes |Y_v|. In the product representation independent Rademacher sign ε_v for every vertex (zero magnitude unaffected), almost every such magnitude configuration has (a) sup immortal a_v=∞, and (b) absolute convergence on every canonical ray by the preceding argument. For any threshold R, select an immortal vertex v of magnitude a_v>R using a deterministic order (measurable in tree/magnitudes). Its canonical ray t(v) depends only on tree and selection of v, not signs. Condition on all signs except ε_v; the path value equals S±a_v with S finite and fixed. At least one of its two possible values has absolute value ≥a_v>R. Hence P_sign(M_T>R)≥1/2 for every R given these magnitudes. Sending R→∞ gives P_sign(M_T=∞)≥1/2. The event M_T=∞ is a tail event for independent vertex signs, since changing finitely many signs changes EVERY path value by at most 2 times the finite sum of their a_v. Conditional Kolmogorov 0–1 upgrades to 1. This avoids choosing a random problematic infinite ray whose series might diverge.

For nonsymmetric Y, use two IID mark configurations Y,Y' on the same tree. The difference D=Y−Y' is symmetric, with E log(1+|D|)<∞. Its tail obeys, for x large,

    P(|D|>x) ≥ P(|Y|>2x)P(|Y'|≤x) ≥ (1/2)P(|Y|>2x).

Since divergence invariant under fixed threshold multipliers, criterion fails for D. Symmetric result gives M_T(D)=∞ a.s. Difference on every canonical ray equals difference of the two convergent series. If both original maxima were finite, the difference maximum would be finite, contradiction. More formally, conditional on tree the event M_T(Y)=∞ is a tail event in IID marks (finite changes uniformly bounded), with probability zero or1. If zero, both independent copies would be bounded a.s. contradicting D. Hence probability1 on every surviving tree with the stated norming/immortal bounds. Necessity proven for actual countably many convergent path sums, not just magnitude divergence.

## 4. Standard moment threshold versus genuinely weaker SH tail criterion

When c_k=m^k, elementary geometric interval comparison gives Σ m^k P(|Y|>m^{Hk})<∞ iff E|Y|^{1/H}<∞, exactly Zhang Lemma6. Thus a complete critical moment iff under E ZlogZ finite (on survival), already established for nonnegative marks by the above prior; the signed argument and direct weighted criterion are given here. The proof actually establishes absolute uniform convergence in the bounded branch.

If E ZlogZ=∞, choose a strictly increasing integer sequence k_j→∞ with c_{k_j}/m^{k_j}≤2^{-j}; possible since ratio→0. Define nonnegative mark Y with mass A m^{-k_j} at m^{H k_j}, where fixed A>0 sufficiently small so total masses≤1; remaining mass at zero. Then

    E Y^{1/H}=A Σ_j m^{-k_j} m^{k_j}=∞,

yet E Y^β<∞ for any 0<β<1/H by geometric summability over strictly increasing k_j. Also

    Σ_k c_k P(Y>m^{Hk})
      =A Σ_j m^{-k_j} Σ_{k<k_j} c_k
      ≤C A Σ_j m^{-k_j} c_{k_j}
      ≤C A Σ_j 2^{-j}<∞.

The penultimate inequality follows because c_{k+1}/c_k→m>1, so preceding geometric sum bounded by fixed multiple of terminal. This gives an independent reconstruction of the sparse obstruction already proved by Skiredj–Berrada; not an original example claim. No assumption about rate of Seneta–Heyde correction needed.

## 5. Expected absolute supremum extension with standard-moment inputs

For completeness a useful expectation strengthening of Zhang Proposition2: assume only finite offspring mean. If H<1 and E|Y|^{1/H}<∞, then E sup_ray Σ a_v<∞. Indeed unconditional chain count (3) with c_k=m^k,C_T=1 holds directly because E Z_{k_h}=m^{k_h} and marks independent. Geometric discretization gives A(u)=Σ m^k P(|Y|>u m^{Hk}) ≤ C u^{-1/H} E|Y|^{1/H} for all u>0: for each fixed y, sum m^k over u m^{Hk}<|y| is bounded by C(|y|/u)^{1/H}, integrate. And B(u)≤Σ min(1,E|Y|^{1/H} u^{-1/H}m^{-k})=O(1+log_+(1/u)) for u≤1. Hence (3), summing tail in h above a sufficiently large K(1+log(1/u)), gives E maximal path count at threshold u≤1 bounded by C(1+log(1/u)). Precisely use factorial bound and h≥ceil(K(1+log(1/u))) to get probability ≤e^{-h} by increasing K with fixed parameters; summation finite. For u>1 maximal path count ≤total vertex count, expected ≤A(u)≤Cu^{-1/H}. Layer cake or dyadic summation then gives finite expected maximum absolute path sum (individual path weight equals integral of its level counts, supremum ≤integral supremum; use measurable finite-path sup), since 1/H>1. This removes higher offspring moment and symmetry even from Proposition2, proving stronger absolute bound.

At H=1, small-weight argument holds with E|Y|<∞; large-weight excess above one has expected total Σ m^k E[(m^{-k}|Y|−1)_+]=Σ E[(|Y|−m^k)_+], finite under E[|Y| log(1+|Y|)]<∞; the additional unit per large weight has finite expected total A(1). At H>1, simply E total vertex weight= E|Y| Σ m^{(1−H)k}<∞ if E|Y|<∞. These are additional sufficient conditions; no expectation-necessity claim here when E ZlogZ infinite.

## 6. Scope

This theorem characterizes deterministic geometric discount exactly for arbitrary finite mean GW offspring, including the case not covered by Zhang's necessity due to leaves or log-moment failure. It does NOT claim to solve arbitrary random multiplicative discounts in Aldous–Bandyopadhyay Open Problem31 or Aïdékon–Hu–Shi's random-BRW local-time open questions. Earlier strict exponents, norming theorems, and the exact Skiredj–Berrada ordinary threshold and sparse example are credited. Two independent internal mathematical/source audits passed; no external acceptance or novelty guarantee.
