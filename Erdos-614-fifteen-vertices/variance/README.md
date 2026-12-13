# Prefix sizes and tournament variance

**13 December 2026 · Blake Stone math project with OpenAI Codex · AI-assisted partial proof proposals**

[Eleven-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact certificate and diagnostics](check.py) · [Recorded output](verification.txt) · [Previous occupancy result](../occupancy/README.md)

For [Erdős Problem 614](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) at $k=13$, put $g(n)=\binom n2-f(n,13)$. On fifteen vertices the degree of a vertex and its complementary degree sum to fourteen. Thus $g(n)$ maximizes the edges of an admissible graph, one having no fifteen-vertex subgraph of minimum degree at least two.

## Two quantitative improvements

We prove

$$
g(n)\le (n/2)^{6/5}+\frac{11}{20}n
-\frac{48}{25}\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
$$

The negative multiplier rises from $1.89$ in the [adjacent-mark manuscript](../adjacent/proof.tex) to **$1.92$**. The remaining error has the same order.

For an admissible graph of girth at least seven and mean degree $d\ge(n/2)^{1/5}$, use the [split graph](../linear-error/proof.tex). Write $\eta$ for the fraction of its twelve-cycles with at least one nongood four-edge arc. Then

$$
\eta\ge\frac{63}{4}d^{-1/3}-O(d^{-2/5}).
$$

This increases the leading coefficient from $14$ to **$15.75$**. The second proof is analytic and independent of the grid certificate for the first.

An arc is clean if it lies on no eight-cycle. Longer paths and cycles are clean if all their arcs are. A pair is heavy if it admits at least three clean five-edge paths, called heavy branches. A good arc lies on a clean ten-cycle with two heavy opposite pairs, is no trim of a heavy branch obtained by deleting one end edge, and lies on no nonclean ten-cycle.

## Why the bounds improve

1. For a three-edge prefix and its reverse, incoming arrows between branches give a quadrilateral-free incidence graph. If the right side has size $k$ and left degrees are $l_j$, counting common neighbors just among the rows above $\sqrt k$ gives $\sum_j(l_j-\sqrt k)_+\le k$. This controls a quadratic function of the incoming score using the size of the opposite prefix class. The outgoing bound at the reverse prefix pays for the class size.
2. Two thresholds, $17/20$ and $1$, give a symmetric score for the edge estimate. A concave minorant along each line of fixed score sum has mean at least $a-25/12$ for normalized sum $a$. The compact range uses a finite arithmetic certificate. Monotonicity on each ray transfers the result across a mesh interval.
3. For the twelve-cycle estimate we weight arrows by the occupancy of their paired heads, using the [six-label reconstruction](../occupancy/proof.tex) to control weighted transitive triples. If a chart has $l$ selected branches, total arrow weight $e$ and total transitive triple weight $z$, any completion of its orientation has squared indegree deviations summing to $V$ with

$$
e\le\frac{11}{32}l^2-\frac1{12}-\frac{V}{l}+\frac{2z}{l}.
$$

The cyclic triangle count gives the negative variance term. It cancels exactly with the variance needed for a stronger lower bound on the sum of scores. This avoids any assumption that each interior has low occupancy.

## Sources and limitations

The [UCSD archive](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) gives the problem and attribution. [Benson, Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) supplies the generalized hexagons yielding the lower coefficient $2/5$ along a subsequence. Sections 01–03 and 06–07 of the manuscript identify the earlier [walk](../linear-error/proof.tex), [arc](../arc-frontier/proof.tex), [incidence](../clipped-scores/proof.tex), [mark](../adjacent/proof.tex) and [occupancy](../occupancy/proof.tex) estimates used here.

**The limsup linear coefficient stays in $[2/5,11/20]$.** The bound on $\eta$ tends to zero. The [fully occupied example](../occupancy/proof.tex) excludes an argument imposing a fixed gap on every interior. Even a negligible adjacent correction would give only a vanishing guarantee from marks numbering $O(nd^{4-1/3})$.

**Next question.** When the number of heavy branches is $o(nd^4)$, can one force a fixed fraction of missing arrows or uncovered arcs? An alternative sufficient condition is the [dense subgraph test](../pressure/proof.tex) asking for a positive edge fraction retaining only $o(nd^4)$ ten-cycles.

## Reproduction

Run **python3 -B check.py** with Python 3.10 or later, assertions enabled and the standard library. Compare the output to [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX.

- The certificate checks $1{,}040$ intervals with $129$ samples each in integers. Its smallest margin over the right endpoint target is $4540273/12582912000>1/4000$. A second rational formula checks $5{,}200$ of the samples.
- Supplementary tests cover $74{,}954$ binary matrices of sizes one through four on both sides. All $23{,}318$ quadrilateral-free matrices pass. Among the other matrices $1{,}039$ violate the bound.
- The variance inequality is tested on $59{,}808$ partial orientations and $1{,}000$ rational weighted tournaments. The analytic variance minorant is sampled at $26{,}000$ rational points.

The diagnostics do not establish the unbounded claims. External review, formal verification and priority confirmation remain pending.
