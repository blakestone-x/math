# Heavy-branch occupancy and transitive triangles

**13 December 2026 · Blake Stone math project with OpenAI Codex · Proof proposals for review**

[Thirteen-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Certificate and finite tests](check.py) · [Transcript](verification.txt) · [Previous bound](../adjacent/README.md)

At $k=13$ in [Erdős Problem 614](https://www.erdosproblems.com/614), $g(n)=\binom n2-f(n,13)$ is the largest number of edges of a graph with no fifteen-vertex subgraph of minimum degree at least two. Call these graphs admissible. Take an admissible graph of girth at least seven and mean degree $d\ge(n/2)^{1/5}$. Use its [split graph](../linear-error/proof.tex) throughout.

## A stronger lower fraction of failures

A clean four-edge path, or arc, is on no eight-cycle. Longer paths and cycles are clean if every arc is clean. A heavy pair has at least three clean five-edge paths between its ends, called heavy branches. Trimming one end edge of such a branch marks an arc. A good arc is unmarked on a clean ten-cycle with two heavy opposite pairs and lies on no nonclean ten-cycle.

Let $\eta$ be the fraction of twelve-cycles with a nongood arc. We prove

$$
\eta\ge14d^{-1/3}-O(d^{-2/5}).
$$

The leading coefficient increases from $567/50=11.34$ in the [adjacent-mark theorem](../adjacent/proof.tex). The error here decays more slowly. This is an asymptotic improvement. The lower fraction still vanishes and the limsup linear coefficient of $g(n)-(n/2)^{6/5}$ stays in $[2/5,11/20]$.

## An average occupancy gap and a local counterexample

Write $B=nd^4$. For a family of $h$ ordered heavy branches let $k(I)$ count the members $(x,a,b,c,p,y)$ with interior $I=(a,b,c,p)$. Put $\theta=\sum_I k(I)^2/(dh)$. The previous construction achieved $\theta\to1$ using arbitrary marks in generalized hexagons.

For **genuine heavy branches**, if $\eta=O(d^{-1/3})$ we prove

$$
\left(\frac{h d^{1/3}}{B}\right)^3(1-\theta)\ge\frac{128}{6075}-o(1).
$$

This holds for the previous selection in [Section 07](../adjacent/proof.tex), all heavy branches and every family between them. The factor $h d^{1/3}/B$ is bounded, so this answers the previous question about a fixed average gap in the regime of rare failures.

A pointwise gap fails even with the required order and degree. Theorem 3 glues copies of a regular tournament of primary branches with secondary heavy pairs along a common double star. At one interior every available first neighbor is matched to a different last neighbor, and each of the resulting branches has both scores asymptotic to $d^{1/3}$. A disjoint generalized hexagon supplies most of the vertices. These examples have $\eta\to1$.

## Proof mechanism

- In a chart, the branches at an ordered heavy pair form a partial tournament. Each arrow has a paired head in the chart at the other heavy pair on its ten-cycle. A transitive triple is recovered from six vertex labels. Two trim extensions determine two paired heads at one prefix, and their common neighbor is unique by quadrilateral exclusion.
- For the selection with both scores at least $t^{4/5}$, where $t=(d+d^{2/3})^{1/3}$, weight each arrow by the capped occupancy of its paired head. The weighted transitive triples are sparse by the reconstruction. A triangle count then limits total arrow weight to $(2/3+o(1))B$. Balanced cyclic tripartite orientations attain the graph-theoretic threshold.
- A concave score minorant with three thresholds and two target lines converts the weighted arrow bound into the coefficient 14. A separate unclipped moment and a truncation argument prove the average occupancy gap independently of the numerical certificate.

## Sources and reproduction

The [UCSD archive](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) gives the question and attribution. [Benson, Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) supplies the generalized hexagons. The manuscript identifies the exact inputs from [linear-error](../linear-error/proof.tex), [prefix-pairs](../prefix-pairs/proof.tex), [clipped-scores](../clipped-scores/proof.tex), [arc-frontier](../arc-frontier/proof.tex) and [adjacent](../adjacent/proof.tex).

Run **python3 -B check.py** with Python 3.10 or newer, standard library only and assertions enabled. Compare with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX.

- The exact certificate checks 202,002 samples with integer square roots rounded down. Both line margins exceed $1/1000$ before an interpolation allowance of $1/10000$. This step is part of Theorem 1.
- Separate diagnostics exhaust 59,808 partial orientations of orders two to five and check 1,000 rational weight assignments and twenty equality examples.
- Four small glued graphs are scanned from adjacency. The checks recover the prescribed heavy pairs, test the complement property and the six-label injection, and see occupancies 2, 6, 7 and 10. These examples illustrate the construction. The unbounded argument is in Sections 09–11.

**Next question.** When the number of arrows is $(1-o(1))B$, can low occupancy itself force a positive fraction of missing arrows? The present argument only controls excessive concentration. A separate [dense subgraph test](../pressure/README.md) would also yield a linear saving if its extraction condition holds.

External specialist review, formal verification and priority confirmation remain pending.
