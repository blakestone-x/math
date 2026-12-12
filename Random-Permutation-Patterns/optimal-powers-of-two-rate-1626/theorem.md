# A third realization: why a powers-of-two approximation cannot beat order 1/n

## Statement

Let the host be a uniform random permutation on $n$ positions. Choose independently a uniform $k$-subset with $k/n\to p\in(0,1)$, or sample a mask by independent Bernoulli-$p$ inclusion. Let $M$ count the subsets that induce the same classical permutation pattern as this mask, **including the sampled subset**. An empty mask has multiplicity one. Then
$$
 \liminf_{n\to\infty} n\Pr(M=3)
 \ \ge\ 18p(1-p)^2\exp\{-4(1-p)/p-2\}>0 .                \tag{1}
$$
Consequently in either model, every approximation supported on powers of two incurs at least a constant times $1/n$ error in total variation, hence also in each polynomially weighted total variation norm with nonnegative weight exponent. This gives a matching obstruction for the order in *How often does a random permutation pattern recur?*, Theorem A. We do not assert an exact asymptotic constant for $\Pr(M=3)$.

## 1. A unique occurrence without bonds

A **bond** in a pattern means two consecutive entries whose values differ by one in absolute value. In the host a pair of points has offsets $h,v\ge1$ in positions and absolute values, and its support consists of both endpoints and all points strictly between them in either coordinate. It induces a bond of the sampled pattern exactly when both endpoints and no other support points are selected. It permits a single replacement exactly when one endpoint and nothing else in the support is selected.

Write $U_{n,k}$ for the probability in the fixed-size model that the sampled pattern both has no bond and has multiplicity one. We claim
$$
 U_{n,k}\ \longrightarrow\ \exp\{-4(1-p)/p-2\}.             \tag{2}
$$
We use the two-order lemma and short-pair process in §§2, 4–5 of the companion *Distinct classical patterns in a uniform random permutation* (theorem SHA-256 2046d5ed0adde77beaa5331febaef2c14b0ef00eb2fcce70faf55bdc4bf00bbf). By that lemma, for a proportional-size mask absence of single replacements is equivalent to uniqueness outside an event of probability $O_p(1/n)$, with the subscript denoting parameter dependence.

For a fixed cutoff $R$, the counts of host pairs of each type $(h,v)$ with $1\le h,v\le R$ converge jointly to independent Poisson counts of mean 2. With probability tending to one all these pairs have disjoint supports of size exactly $d=h+v$. Conditional on such bounded support data, the sampled mask tends to independent bits there: for $u$ bounded sites and $j$ prescribed ones, the exact probability of a specified word is $(k)_{\underline j}(n-k)_{\underline{u-j}}/(n)_{\underline u}$, and the total number of inspected sites is tight for fixed $R$. The two exclusive marks on each pair thus have probabilities
$$
 a_d=2p(1-p)^{d-1}\quad\text{(single replacement)},\qquad
 b_d=p^2(1-p)^{d-2}\quad\text{(bond)}.
$$
After thinning, the two counts for each offset are independent Poisson of respective means $2a_d,2b_d$: the generating function at $s,t$ is $\exp(2a_d(s-1)+2b_d(t-1))$. This independence is after averaging over the host counts, not conditional on them.

The discarded offsets are harmless for both marks. For support size $u\ge1+\max(h,v)$ and $j=\max(h,v)$, the probability of either specified single orientation is at most $((n-k)/(n-1))^{u-1}$; the bond probability is at most $((n-k)/(n-2))^{u-2}$ by conditioning on the two selected endpoints and requiring all other support points omitted. Impossible choices cost zero. For sufficiently large $n$ the total mark probability is thus at most $3(1-p/2)^{j-1}$. Each offset has expected count $2(n-h)(n-v)/(n(n-1))\le2$ and there are $2j-1$ offsets with maximum $j$. The discarded expectation therefore tends uniformly to zero as $R$ grows. Grouping by $d$, the total intensities are
$$
 \sum_{d\ge2}2(d-1)a_d=4(1-p)/p,\qquad
 \sum_{d\ge2}2(d-1)b_d=2.
$$
The probability of no mark of either kind tends to (2).

## 2. Expansion of a block

Use independent uniform orders of $n$ labels and a fixed selected set $X$ of $k$ labels. Reading the relative permutation gives the original law with uniform positions of $X$ independent of that permutation. Choose $x\in X$ and an unordered pair $\{y,z\}$ outside $X$. Require $T=\{x,y,z\}$ to occupy three consecutive slots in **each** order; the internal orderings need not agree. Contract the block to $x$ in both orders, deleting $y,z$. In one order there are $3!(n-2)!$ admissible arrangements among $n!$, and every contracted order has the same number $3!$ of lifts. Conditional on the block requirement in both orders, the two contracted orders are thus independent uniform orders of $n-2$ labels. The sampled set remains $X$; its pattern is unchanged. Require additionally that this contracted sample have a unique realization and no bond. For each prescribed $T$ the probability of these combined requirements is
$$
 \frac{36}{n^2(n-1)^2}\,U_{n-2,k}.                         \tag{3}
$$

We check that expansion gives **exactly three** occurrences.

* Any realization using at least two vertices of $T$ contains a bond. Indeed its selected block vertices are consecutive in the position order and have a consecutive set of ranks in the value order. For two vertices these form a bond; for three, every ordering of three consecutive ranks has an adjacent pair of consecutive ranks (the middle rank has a neighbor). No outside vertex can intervene in either order. This contradicts the no-bond condition on the pattern.
* Any realization avoiding $T$ is unchanged on contraction and would give a realization different from $X$ in the contracted host, since $x\in X$. This contradicts uniqueness.
* Any realization using exactly one vertex of $T$ contracts, with that vertex sent to $x$, to a realization of the same pattern: every outside vertex compares the same way with all of $T$ in each order. It must therefore contract to $X$. Conversely each set $(X\setminus\{x\})\cup\{u\}$ with $u\in T$ realizes the pattern.

These three realizations recover the **entire witness triple**, even in the presence of other consecutive blocks in the host. Their union minus their intersection is exactly $T$. Thus two different successful choices of $T$ cannot coexist, even if they overlap in one or two labels. Also $x$ is the unique element of $T$ in $X$ and the outside pair is unordered. We may therefore sum (3) over all choices without a multiplicity loss:
$$
 \Pr(M=3)\ \ge\ k\binom{n-k}{2}
               \frac{36}{n^2(n-1)^2}\,U_{n-2,k}.
$$
For $k/n\to p\in(0,1)$, eventually $k\le n-2$ and $k/(n-2)\to p$. This proves (1) by (2). For Bernoulli masks condition on the size $K$. With probability tending to one $|K/n-p|\le n^{-1/4}$. The displayed lower bound multiplied by $n$ converges to the same positive constant uniformly in that window: otherwise a subsequence of violating deterministic sizes would contradict the fixed-size limit of the lower bound. Averaging completes the proof.

## Scope and reproducibility

The obstruction uses host blocks of size three only. A block of size four need not contribute a bond if all four points are taken: for instance the relative word 2413 has none. Consequently the argument is not a general arbitrary-block multiplicity theorem. Its purpose is a sharp rate, not a full classification of all sources of multiplicity three.

See [Fokuoh's 2018 thesis](https://dc.etsu.edu/etd/3461/) on repeated patterns, [Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931) on deletion patterns, and [Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557) on short pairs. Searches on 2026-12-12 for random permutation repeated patterns, multiplicities and distinct subpermutations did not establish priority for this estimate. No prior result about greedy or extremal hosts is inferred. For finite cross-checks run python3 -I -B verify.py and compare replay.txt.
