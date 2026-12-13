# Unit-arm ties with the centered double-leaf tree

**[Effective bounds on quadratic relations](arithmetic/effective/README.md).** A tie on a degree-two relation of height $H$ has $K\le2^{3300}H^{356}$. This settles every relation of height at most $2^{36}$; the first covering step remains ineffective.

**[Arithmetic finiteness and sharp gap](arithmetic/README.md).** Only finitely many ties exist, and the smallest nonzero gap has sharp exponent $1/2$ in each parity. An exact sieve finds only 27 and 86 through $2^{32768}$; effectivity of the last tie remains open.

12 December 2026 · AI-assisted proof proposal for independent review

[Eight-page manuscript](proof.pdf) · [Editable source](proof.tex) · [Outside maximum](../outside/README.md) · [Tree project](../README.md)

**The only ties through $2^{4096}$ vertices are at 27 and 86.** For every $\varepsilon>0$ the number of tie orders through $N$ is $O_\varepsilon(N^\varepsilon)$. The proof also gives an effective elementary bound of $O(N^{1/4})$. Whether any further tie exists remains open.

The transmission of a vertex sums its distances to all vertices. Total transmission irregularity $\mathcal A$ sums the absolute transmission differences over unordered vertex pairs. Write $n=2m+e$ with $e=0$ or $1$. The trees compared here are

- $B_n$, a path on $n-2$ vertices with two leaves at the same central vertex, and
- $T_i=(1,m-1-i,m-1+e+i)$ for $0\le i\le m-2$, all tripods having a unit arm.

Each tuple lists arm lengths in edges.

| Order | $i$ | Tripod | $B_n$ | Common score |
|---:|---:|---|---|---:|
| 27 | 4 | $(1,8,17)$ | $(1,1,12,12)$ | 21,246 |
| 86 | 7 | $(1,35,49)$ | $(1,1,41,42)$ | 2,267,292 |

The [previous theorem](../outside/proof.pdf) makes $B_n$ the unique maximizer outside the path and unit-arm tripods for every $n\ge21$. At earlier orders the outside winner can differ from $B_n$. The only earlier tie with a winning outside tree occurs at 14, where $(2,5,6)$ and $(1,2,10)$ both score 1,448. The comparison of $B_n$ with all $T_i$ in this manuscript is independent of the previous theorem.

## One comparison for every large order

Put $k=i+e/2$ and

$$
f(k)=2k^2+\alpha k+\beta,\quad
\alpha=-5/3-4\sqrt3+16\sqrt2/3,\quad
\beta=38/3-4\sqrt2/9-4\sqrt3/3-16\sqrt6/3.
$$

For $n\ge1024$ let $I$ be the first offset with $f(I+e/2)>n$. All smaller offsets and the end fork $i=m-2$ beat $B_n$. Every larger offset before the fork loses. Only $T_I$ needs an exact comparison. Equation (2) on page 3 uses three sums of truncated squares, each evaluated by an integer square root. The function `crossing(n)` in [check.py](check.py) returns $I$, the number $J$ of strict wins before the fork, and the score difference $\mathcal A(T_I)-\mathcal A(B_n)$. The number of integer operations is bounded independently of $n$.

A tie or strict win at $I$ requires $0<f(k)-n<20/k$. This converts the problem to an inhomogeneous approximation involving a quartic irrational. Grouping solutions by a rational approximation to $\alpha$ gives the effective bound. [Roth's theorem](https://doi.org/10.1112/S0025579300000644) yields the stronger, ineffective bound for every positive exponent.

**Failed shortcut.** The approximation alone admits both signs. At 1,030 vertices the candidate loses by 192. At 1,373 it wins by 48. The rounded quadratic can undercount by one. The next question is whether the exact equation (3) ever vanishes under condition (4) past the exclusion range. The counting theorem permits a sparse infinite sequence.

## Replay

Use Python 3.10 or later, C++17 with GMP and its C++ bindings, a platform with 64-bit `long`, and Tectonic. Keep assertions enabled.

~~~sh
python3 -B check.py | diff -u check.txt -
g++ -O3 -std=c++17 -Wall -Wextra -pedantic audit.cpp -lgmpxx -lgmp -o /tmp/tree-tie-audit
/tmp/tree-tie-audit | diff -u audit.txt -
g++ -O3 -std=c++17 -Wall -Wextra -pedantic census.cpp -o /tmp/tree-tie-census
/tmp/tree-tie-census | diff -u census.txt -
tectonic proof.tex
~~~

- [Integer search](check.py) and [transcript](check.txt) cover all 260,609 comparisons below 1,024 vertices. Above this, certified continued-fraction bounds reduce each dyadic block to a short list of residue classes. The comparison at $I$ and its two neighbors is checked separately through order 100,000.
- [Independent search](audit.cpp) and [transcript](audit.txt) use a unimodular basis, a different precision and direct clipped arm sums. Direct path distances also reproduce all 260,609 small differences. The searches visit 247,931 and 175,540 points respectively. Both retain 28,575 cases with 8,819 positive differences and no equality. The counts cover the whole last block, which extends past the theorem's cutoff.
- [Centroid census](census.cpp) and [transcript](census.txt) independently check the earlier outside winners by all pair distances in 1,346,019 unlabelled trees of orders 5 through 20.

[Tamura, Palacios and Petojević](https://arxiv.org/abs/2612.03860v1) connect total transmission irregularity with hitting-time asymmetry. The tie question arose in the project's [fourth-place](../fourth/README.md) and [outside](../outside/README.md) analyses. No priority, independent human review or formal verification is claimed.
