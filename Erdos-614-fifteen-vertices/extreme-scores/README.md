# Extreme tournament scores on twelve-cycles

**14 December 2026 · Blake Stone math project with OpenAI Codex · AI-assisted partial proof proposal**

[Thirteen-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact certificates and diagnostics](check.py) · [Recorded output](verification.txt) · [Previous variance estimate](../variance/README.md)

In [Erdős Problem 614](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) at $k=13$, the complement of a feasible graph has no fifteen-vertex subgraph of minimum degree at least two. Call such graphs admissible. Write $g(n)=\binom n2-f(n,13)$ for their maximum edge count.

## New bound

Take any admissible graph of girth at least seven on $n$ vertices with mean degree $d\ge(n/2)^{1/5}$. Form the [split graph](../linear-error/proof.tex) by partitioning the incident edges at each vertex into blocks of $\lceil4d\rceil$ and at most one smaller nonempty block. Give each block its own vertex, retaining isolates. Let $\eta$ be the fraction of simple twelve-cycles in this split graph with at least one nongood four-edge arc. Uniformly as $n\to\infty$,

$$
\eta\ge16d^{-1/3}-O(d^{-2/5}).
$$

This raises the coefficient from $63/4=15.75$ to **16**, with the same order of error.

An arc is clean if it lies on no eight-cycle. Longer paths and cycles are clean if all their four-edge arcs are clean. A pair is heavy if at least three clean five-edge paths join it. Each of these paths is a heavy branch. A good arc lies on a clean ten-cycle with two heavy opposite pairs, cannot be obtained by removing an end edge from a heavy branch, and lies on no nonclean ten-cycle.

## Where the gain comes from

1. An ordered heavy pair gives a partially oriented tournament on its branches. Retain branches of sufficiently high in- and outdegree. Each arrow in the induced chart receives a weight determined by the [interior occupancy of its paired head](../occupancy/proof.tex). Write $e$ for total arrow weight, $z$ for the sum of products over transitive triples and $l$ for the selected chart size.
2. Complete the orientation before sampling. Mark any $m$ vertices, charging their smaller directed degrees in this completion. For any spanning subgraph $D$ of the tournament without transitive triples, the new inequality is

$$
|E(D)|\le \frac{l^2}3-\frac{m(l-m)}3
       +\sum_{\text{marked }i}\min(j_i,l-1-j_i)+\frac m2,
$$

where $j_i$ are the completed indegrees. Cloning nonadjacent unmarked vertices reduces the bound to at most three classes. Marked vertices pointing to the largest class form an independent set. The same applies with all arrows reversed.

3. Sample vertices independently at rate $\sigma=t^{-4/5}$ with $t=(d+d^{2/3})^{1/3}$. Independently retain each arrow with its assigned probability, using separate trials even for repeated weights. Delete one arrow per surviving transitive triple. The expected deletion count is at most $\sigma^3 z$. The preassigned charges remain valid because the marked inequality allows any completion. Deleting vertices instead and charging the sampled order per deletion would leave an error as large as the main term in the available estimates.
4. The resulting bound on $l^2/3-e$ and the [earlier variance bound](../variance/proof.tex) apply to the same tournament scores. The manuscript proves a comparison for their maximum using cumulative sums of the smaller directed degrees. At normalized chart sizes up to two the maximizing mark fraction gives a moving cutoff. Between two and $23/10$ the proof splits according to whether at most $30\%$ of the scores are extreme. The larger sizes use variance or the score bound directly.
5. The arrow weights cancel in the [adjacent-mark estimate](../adjacent/proof.tex). Since $\sum l^2=2nd^4+O(nd^4/t^{1/5})$, the resulting coefficient is $12(2-2/3)=16$.

## Exact checks

Run **python3 -B check.py** with Python 3.10 or later, standard library only and assertions enabled. Compare with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX.

The proof uses four polynomial tests with 26 positive coefficients and three integral comparisons. For the latter, exact interval bounds control every sample throughout each cell. The chords of the true concave minorants extend the sample bounds to the integrals. All three integral margins exceed $1/5000$ after accounting for interpolation. The additional non-strict endpoint checks include equality at normalized size two.

| Mesh | Intervals on $[2,23/10]$ | Intervals on $[23/10,6]$ | Panels by range | Rational samples |
|---|---:|---:|---:|---:|
| Primary | 600 | 740 | 60 and 64 | 121,300 |
| Alternate | 759 | 999 | 73 and 83 | 196,248 |

The primary mesh suffices. The alternate mesh repeats the calculation at different spacings. Separate diagnostics enumerate the 59,809 partial orientations of orders one through five. The 10,077 without transitive triples give 2,391,879 marked cases. The program also sums 18,972 joint outcomes of vertex sampling and arrow retention in 36 weighted examples. These diagnostics do not prove the general statements.

## Limits and next question

**The limsup linear coefficient stays in $[2/5,11/20]$.** [Benson's Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) supplies the lower examples as in the [linear-error proof](../linear-error/proof.tex). The previous upper estimate for $g(n)$ with negative $n^{14/15}$ multiplier $48/25$ remains unchanged. The new guarantee tends to zero.

A balanced cyclic tripartite orientation attains $l^2/3$ when $3\mid l$, has no transitive triple and admits a completion with nearly equal scores. This shows a limitation of the abstract chart argument. A realization of this configuration throughout an admissible graph of the required density is unknown here.

Can one force a fixed proportion of missing arrows or uncovered arcs when the number of ordered heavy branches is $o(nd^4)$? A fixed positive lower bound on $\eta$ would [improve the linear upper coefficient](../twelve-cycles/proof.tex). The exact coefficient and the general problem remain open. External specialist review, formal verification and priority confirmation remain pending.
