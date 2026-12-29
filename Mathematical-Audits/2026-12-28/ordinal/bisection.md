# A 90% target with zero coverage under exchangeability

**28 December 2026 · Counterexample and source-code replay.** The phenomenon persists when the calibration rank and search direction are correct. It comes from the way the algorithm chooses among equally short intervals. An interval can drop the true label as its required probability mass increases. A search over these intervals can select exactly the group missing from the calibration data.

**What fails.** For the min-CPS sliding-window and bisection rules specified below, five ordered classes suffice. At level $1-\alpha=0.9$ we obtain

* **zero** marginal coverage on exchangeable samples of every total size $N=10h$, $h\ge1$, even with the corrected rank and a feasible returned threshold,
* **$26{,}135{,}935/30{,}233{,}088\approx86.45\%$** coverage for ten i.i.d. observations, and
* a simple replacement that retains pointwise minimum width under radial monotonicity and recovers the exchangeable coverage guarantee.

These are synthetic laws. They give no estimate of error on the paper's datasets. The zero-coverage law has dependence. We keep the independent example separate.

## What we checked

Zhang et al., [AAAI 2026, pp. 28665–28666](https://ojs.aaai.org/index.php/AAAI/article/download/40098/44059), Definition 1, Lemma 1, Eq. (5), Theorem 2, and [arXiv:2511.16845, pp. 4–5](https://arxiv.org/pdf/2511.16845#page=4). The [companion note](README.md) distinguishes printed pseudocode from first-feasible search. Here we check a third, particularly important version.

In [the linked implementation at revision 676fbca](https://github.com/xrty/OCP/blob/676fbca8aeb7a2ede586d821eaddc687a4fa78fc/IMDB/ocp.py), lines 14–28 use a feasible midpoint to lower the upper endpoint, set the target count to $\lceil (n+1)(1-\alpha)\rceil$ for $n$ calibration examples and remember the best feasible midpoint. This differs from the printed Algorithm 2. Lines 68–99 retain the first interval among shortest feasible intervals, as in Algorithm 1. All four inspected dataset directories have the same ocp.py Git blob. See below for the replay details.

Fix bracket $[.001,.999]$ and tolerance $10^{-6}$. At each midpoint, if the coverage count is at least the target, store the midpoint and continue on the left half. Otherwise continue on the right half. Stop when the bracket has width at most the tolerance. This runs 20 iterations. The initial upper endpoint covers all examples below. We always obtain a feasible midpoint in the exchangeable construction.

## An interval that loses label 1

All observations have true label 1 in one-based notation. For input type $j$ the fixed predictor returns $(a,b,c,b,a)$ with $0<a<b<c$ and $2a+2b+c=1$. This satisfies the stated radial monotonicity exactly. No assumption of a perfectly calibrated predictor appears in the distribution-free claim.

For a required probability mass $t$, label 1 is included precisely when

$$
c+b<t\le c+b+a \quad\text{or}\quad t>c+2b .
$$

Indeed, for $t\le c+b$ the mode alone or an anchored pair suffices. The first anchored triple is $[1,3]$, which wins ties up to its mass $c+b+a$. Then only $[2,4]$ works among triples through $c+2b$. For larger targets the first feasible interval of width three is $[1,4]$, or the full interval is required. Thus the miss set is $[0,c+b]\cup(c+b+a,c+2b]$ for the positive thresholds considered.

In the following table use each integer divided by $2^{19}$, and reflect the first two entries to get the final two. These probabilities and all their prefix sums are exactly representable in binary64.

| Type | $2^{19}a$ | $2^{19}b$ | $2^{19}c$ |
|---:|---:|---:|---:|
| 1 | 94282 | 110518 | 114688 |
| 2 | 79975 | 108589 | 147160 |
| 3 | 72821 | 87129 | 204388 |
| 4 | 69244 | 76398 | 233004 |
| 5 | 67456 | 71032 | 247312 |
| 6 | 66562 | 68350 | 254464 |
| 7 | 66115 | 67009 | 258040 |
| 8 | 65891 | 66339 | 259828 |
| 9 | 65779 | 66003 | 260724 |
| 10 | 65723 | 65835 | 261172 |

## Why every test position fails

Let $p_j=.7495-.2495/2^j$ for $j\ge1$. Set $z_0=39/64$ and $z_j$ equal to $(3p_j+p_{j+1})/4$ rounded down to a multiple of $2^{-18}$. Construct the table by taking

$$
a_j=(1-z_j)/2,\qquad b_j=(1+z_j)/2-z_{j-1},\qquad c_j=2z_{j-1}-1.
$$

The second miss intervals are exactly $(z_{j-1},z_j]$. They tile $(z_0,z_{10}]$. Each $p_j$ for $1\le j\le10$ belongs to its own interval. The largest $c_j+b_j$ is $327007/524288<p_1$ and types 6 through 10 all have $c_j+b_j>z_0$. These finite inequalities follow by substitution. Consequently at $p_j$ only type $j$ misses, at $.7495$ every type hits, and at every threshold at or below $z_{10}$ **at least one** type misses.

Uniformly permute $h$ copies of each of the ten types. Hold out the last as the test point, of type $j$. The required calibration count is $9h$ out of $10h-1$. The first probe $.5$ fails and the second $.7495$ succeeds. Subsequent probes are $p_1,p_2,\ldots,p_j$ since each earlier type has all $h$ copies in calibration. At $p_j$ the missing group has only $h-1$ calibration points, so the count is exactly $9h$. This happens by iteration 12. All later stored feasible midpoints are at or below $p_j$. Every such threshold misses some type, and a miss of any type other than $j$ would be infeasible. Hence the returned interval **always excludes the test label**. This proof is in exact arithmetic and also works with more iterations. It does not use the final rounding of a search bracket.

## Independent draws also violate the bound

Draw ten observations independently and uniformly from rows 1 through 6. The required calibration count is nine of nine. If some type is absent, bisection succeeds at a threshold at most $p_6$. Indeed it either already succeeded at $.5$ or visits the successive probes until the first absent type. Every threshold up to $p_6$ misses at least one of the six types. All six occur in calibration with probability $245/1296$ by inclusion-exclusion. Hence coverage is at most $1-(1-245/1296)/6=6725/7776<0.9$.

For the exact value the search depends only on the support $S$ of the first nine draws. If $d=|S|$, the number of calibration sequences on this exact support is

$$
w(S)=\sum_{i=0}^d(-1)^{d-i}\binom di i^9 .
$$

For each support run the specified 20 exact bisection steps, and let $c(S)$ count the six possible test types covered. [check_bisection.py](check_bisection.py) evaluates all 63 supports and gives

$$
\Pr(\text{hit})=\frac{\sum_S w(S)c(S)}{6^{10}}
=\frac{52\,271\,870}{60\,466\,176}<\frac9{10}.
$$

There are also strict i.i.d. violations for every $N=10h$ if draws are uniform over all ten types. At least one calibration count is below $h$. As before some probe at or below $p_{10}$ succeeds, so conditional test coverage given calibration is at most 90%. On the positive-probability event that all calibration draws are type 1, the first probe $.5$ succeeds and the returned threshold misses at least types 3 through 10. This establishes strictness, without a uniform gap claim.

**Extension.** [Sharp worst-case order for independent observations](rate.md) gives matching inverse-square-root rates as sample size grows, with an explicit lower bound for every positive multiple of ten.

## Reproduction and scope

Run **python3 check_bisection.py** for the standalone calculation. To compare against the upstream implementation, pass the path of an independently obtained copy of the linked IMDB/ocp.py as its only argument. The optional replay requires NumPy and checks Git blob 63bf4fc9d9979a678b9397f139d08df7641d56ac before loading only the three reviewed functions for threshold selection, interval construction and evaluation. Upstream data and training code are unnecessary. The Python array index for label 1 is zero.

We replayed the functions with NumPy 2.3.5 for all ten holdout types at $N=10,100,1000$ and all 63 i.i.d. support cases. They agreed with the rational implementation on the prediction masks and to absolute tolerance $10^{-12}$ on thresholds. The rational proof covers the general exchangeable family. The code comparison covers the tested sizes. We did not rerun any published benchmark, and we make no assertion about other code revisions. Targeted title and correction searches did not resolve priority.

An independent [C++20 certificate](certificate.cpp) uses exhaustive interval minimization, integer midpoint comparisons and a recurrence counting sequences by their last observation. Compile with `c++ -std=c++20 -fsyntax-only certificate.cpp`. The static assertions check all ten exclusions and the full i.i.d. count. This is a finite machine check, without proof-assistant certification.

See [the criterion and repair](repair.md) for a general test of first-feasible calibration and a construction preserving minimum width in the radial case.
