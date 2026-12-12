# A linear upper coefficient for nine-vertex windows

**12 December 2026 · Blake Stone with OpenAI Codex · Proof proposal**

[Manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Local checks](check.py) · [Reference output](verification.txt) · [Leading term and stability](../README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614), write $g(n)=\binom n2-f(n,7)$. Equivalently $g(n)$ is the largest number of edges in a graph on $n$ vertices with no nine vertices inducing minimum degree at least two. Let $\rho(n)$ be the real root of $x^3+x+2=n/2$. The proposed bound for all sufficiently large $n$ is

$$
g(n)<\frac n2(1+\rho(n)).
$$

For $D=(n/2)^{1/3}$ this gives $g(n)\le D^4+D^3-D^2/3-2D/3+O(1)$. The generalized quadrangle construction in the [earlier note](../proof.pdf) gives $D^4+n/3+O(n^{2/3})$ along an infinite sequence. Thus the unresolved coefficient lies in the interval

$$
\frac13\le\limsup_{n\to\infty}\frac{g(n)-(n/2)^{4/3}}n\le\frac12.
$$

## From six-cycles to a cubic

In the bipartite case without four-cycles, fix a path of length two. The complementary four-edge paths on its six-cycles must intersect internally, since two disjoint interiors would form a forbidden nine-vertex theta. They must all agree on a further edge at one end. This groups the cycles by pairs joined by $m\ge3$ paths of length three. Such a pair consumes $m(m+1)$ distinct paths of length two and accounts for $m^2-1$ excess paths of length three. Each ungrouped cycle consumes six and accounts for three.

Subtracting the loss leaves a reciprocal sum. Its first crude bound forces the degrees near equality to concentrate around a single integer. A vertex of that degree cannot use every incident edge in one group unless its neighborhood has a large degree deficit. Accounting for the deficit sharpens the cubic. Equality would imply a permutation matrix identity and $2q-1\mid21$ for the integer $q$ one below the degree.

The reduction from general graphs uses the [earlier manuscript](../proof.pdf), including its minimum degree theorem. After removing low degrees, a near-extremal graph is bipartite and almost every crossing pair has a path of length three. If two opposite vertices on a four-cycle each reach most of the other side, two such paths combine into a six-edge path avoiding that cycle internally. This gives a forbidden nine-vertex configuration. Every four-cycle therefore contains an edge between two vertices missing many endpoints. The cost of deleting all such edges is smaller than the saving from missing endpoints.

## Source comparison

The [original problem listing](https://www.erdosproblems.com/614) cites Faudree, Rousseau and Schelp. [Ma and Tang](https://www.erdosproblems.com/forum/thread/614) recorded the finite-family reduction. We checked Yitzchak Shmalo's [complete v1 source](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) linked from the [Zenodo record](https://zenodo.org/records/25072443). Section 3 proves the order for $k=7$ and gives the generalized quadrangle lower construction. Its sharper bipartite estimate for graphs excluding $C_6$ and $K_{2,t}$ does not directly apply because the nine-vertex condition allows six-cycles. The concluding discussion identifies an obstacle to extending the $k=5$ argument to odd $k\ge7$. This comparison does not establish priority over all other work.

## Checks and limits

Run `python3 -B check.py` with Python 3.10 or later. The script uses the standard library. The tests are independent of the asymptotic proof.

- The columns of a five-by-six bipartite incidence matrix are sorted. Requiring that no pair of rows occur in two columns enumerates all 67,941 representatives without four-cycles, up to permuting the six columns. A direct nine-vertex minimum degree test rejects 2,420. On the other 65,521 graphs, paths are enumerated by walking edges and cycles by choosing triples of rows. The checks include disjointness of the groups of wedges, the common extension, the loss identity and inequality (2). The forbidden theta fails both the direct window test and the common-extension test.
- Separate examples test $m=3,\ldots,32$ on one group of paths.
- To test equation (3), index a matching by $(i,j)\in\mathbb Z/6\times\mathbb Z/2$. Besides the matching use the two entries $(i+1,j)$ and $(i-1,1-j)$ in row $(i,j)$. This gives a degree-three illustration at $q=2$ with the exact matrix identity. Flipping the second coordinate when wrapping between $5$ and $0$ breaks 24 entries. The example is outside the large-degree theorem.

The file supports a research draft, with no formal verification or claim of resolving the exact extremal problem. The next question is whether admissible graphs with linearly many edges above $D^4$ can exceed the coefficient $1/3$. The count alone permits groups where $m$ grows with the degree. A bound saving a positive fraction of the wedges in such groups would improve $1/2$.

