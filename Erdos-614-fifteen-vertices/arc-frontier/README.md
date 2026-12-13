# A sharp arc bound for fifteen-vertex windows

**13 December 2026 · Blake Stone math project with OpenAI Codex · Proof proposal for review**

[Ten-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact checks](check.py) · [Recorded output](verification.txt) · [Previous colored-triangle bound](../clipped-scores/README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614), $g(n)=\binom n2-f(n,13)$ is the maximum number of edges in an admissible graph, one with no fifteen-vertex subgraph of minimum degree two or more. The limsup linear coefficient of $g(n)-(n/2)^{6/5}$ remains in **$[2/5,11/20]$**. This note identifies a sharp obstruction to one route to improving that interval.

## A finite graph for every tournament

In a graph of girth at least ten a branch is a path of length five. A pair with at least three branches is heavy. Write $S$ for the number of oriented branches of heavy pairs, $C_j$ for the number of ten-cycles with $j$ heavy opposite pairs and $\mathcal L$ for the excess of unoriented branches over the endpoint pairs they cover. Let $P$ count each ordered four-edge path on at least one ten-cycle once.

For **every tournament** $T$ of order $m\ge3$ we construct a finite admissible bipartite graph of girth ten. Every ten-cycle has exactly two heavy pairs. Every heavy pair has $m$ branches with the second heavy positions giving $T$ up to reversal. Both inequalities of the [colored-triangle count](../clipped-scores/proof.tex) hold with equality. Indeed every clique of order at least three in the local directed graph comes from a unique embedded tournament. In these graphs

$$
\frac{C_2}{S}=\frac{m-1}{8},\qquad
\frac{2\mathcal L}{P}=\frac{3+4/m}{2+8/(m-1)}\ \longrightarrow\ \frac32.
$$

Thus even for actual graphs there is no universal $C_2\le K(S+C_1)$. The density-sensitive version with an additional $o(nd^4)$ term remains possible.

Two templates each have $m$ internally disjoint paths of length five between two poles. For each tournament edge the corresponding ten-cycles are identified so that the two pole pairs are two positions apart. Unfolding gives a tree of templates. Its finite subtrees preserve girth, multiplicities and the prohibition on two six-edge complements of a four-edge arc disagreeing at both ends. Truncating the tree leaves cycles with just one heavy pair.

To close all links, we use [Otto, Corollary 4.11, 2024 revision](https://arxiv.org/abs/1709.00031v3) and the [corrected groupoid construction](https://arxiv.org/abs/1806.08664v6). The resulting finite atlas is acyclic on sets of at most $4m+6$ vertices. Strong coherence carries all shared labels between two charts along a single walk. Following these walks in the unfolding along a tree decomposition lifts each connected subgraph of this size. Projection back fixes it pointwise, so the lift is injective. This protects the girth, admissibility, and the upper bound of $m$ on the number of branches. A homomorphism alone could collapse the forbidden configuration.

## Which normalization is sharp?

For admissible graphs of girth at least ten with $P>0$,

$$
\frac{2\mathcal L}{P}\le \frac23+\frac56\,\frac{4C_2}{P}.
$$

Every point on this limiting line for $0\le4C_2/P\le1$ is attained in the limit by mixing the finite graphs with single templates. Here $P$ counts only **covered** paths. Adding a sufficiently large disjoint Benson graph brings the mean degree to $(n/2)^{1/5}+4/5+o(1)$ with the same numerator and covered denominator, but $P/(nd^4)$ then tends to zero.

There is also a separate local model. Label the edges of each finite graph injectively from $[d]$ and retain its ten-cycles as words. Pool three-letter prefixes, forbidding any covered four-letter word in two copies up to reversal. [Pippenger's matching theorem as stated by Alon and Yuster](https://web.math.princeton.edu/~nalon/PDFS/ayhyper2.pdf) packs copies covering a $1-o(1)$ fraction of all $d(d-1)^3$ ordered words without immediate reversals. The same limiting line now holds with this **all-word** denominator. Both readings of the actual middle letter, the prefix degree bounds, quadrilateral exclusion and the colored-triangle inequality persist. The model has no global neighbor maps. It supplies no graph lower bound at this normalization.

## A test that would improve the linear coefficient

The exact accounting in Section 01 includes the split setting of the [linear-error proof](../linear-error/proof.tex). With $P_4$ all ordered four-edge paths, $U$ the uncovered unoriented ones, $h$ the number of unordered heavy pairs, and $J$ the number of dirty ten-cycles, it gives

$$
3\mathcal L=P_4+5C_2-2U-5C_0-S/2-3h+\varepsilon,\qquad 0\le\varepsilon\le35J.
$$

**Next question.** Can global consistency of path endpoints at $n\sim2d^5$ force $C_2\le(1/4-\delta)nd^4+o(nd^4)$ for some fixed $\delta>0$ in the split graphs with original mean degree $d\ge(n/2)^{1/5}$? The identity and the earlier walk bounds would give a linear coefficient at most $11/20-\delta/3$. No such $\delta$ is proved here.

## Reproduction

Run **python3 -B check.py** with Python 3.10 or later, the standard library and assertions enabled. Compare the output with [verification.txt](verification.txt). Compile **proof.tex** twice using pdfLaTeX.

- The checks build 456 finite trees of templates from both root types, including all tournaments on three and four labeled vertices and four selected orientations on five. A separate scan of the graph edges enumerates the length-five paths and their repeated endpoints, finding 31,008 one-heavy and 6,704 two-heavy ten-cycles. It checks girth, the prescribed links, complementary paths, multiplicities and the arc identity.
- In each test, two labeled copies share a three-letter prefix up to reversal and otherwise use distinct edge labels. The checks cover 514,336 four-letter words up to reversal, 53,632 pooled tournament arrows, and the prefix and color constraints.
- Rational checks cover 998 multiplicities, 3,992 mixtures and 101 values in the conditional coefficient calculation.

These tests concern finite subtrees, word overlaps and arithmetic. The existence of the closed finite graphs and the asymptotic matching use the cited theorems. No formal verification or priority claim is made.
