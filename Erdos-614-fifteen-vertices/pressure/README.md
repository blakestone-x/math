# Twelve-cycle failures and ten-cycles in dense subgraphs

**13 December 2026 · Blake Stone math project with OpenAI Codex · Proof proposals for review**

[Eight-page manuscript](proof.pdf) · [LaTeX](proof.tex) · [Finite checks](check.py) · [Transcript](verification.txt) · [Twelve-cycle test](../twelve-cycles/README.md)

At $k=13$ in [Erdős Problem 614](https://www.erdosproblems.com/forum/thread/614), the complement of a feasible graph cannot have a fifteen-vertex subgraph of minimum degree at least two. Call graphs with this exclusion admissible. The maximum number of edges of an admissible graph on $n$ vertices is $g(n)=\binom n2-f(n,13)$.

**The upper linear coefficient is still $11/20$.** We prove a lower fraction of failures in the twelve-cycle test that tends to zero, and give a new sufficient condition for a fixed saving. We also construct finite examples showing what the twelve-cycle geometry alone can accommodate.

## The finite regime

Take an admissible graph of girth at least seven with mean degree $d\ge(n/2)^{1/5}$. In its [split graph](../linear-error/proof.tex) $H$ let $P_4$ count ordered four-edge paths. An arc is such a path, considered in either direction. A clean arc is on no eight-cycle. For longer paths and cycles require every arc to be clean. An opposite pair is heavy if joined by at least three clean five-edge paths. Let $C_2$ count clean ten-cycles with two heavy opposite pairs and write $q=1-4C_2/P_4$.

On a type-two cycle, trimming an end edge from a half at a heavy pair marks eight of the ten arcs in total. The other two are free. An arc is good if it is free on a type-two cycle and on no nonclean ten-cycle.

### A lower fraction of failures

Let $\eta$ be the fraction of twelve-cycles with at least one nongood arc. We prove

$$
\eta\ \ge\ \frac{141}{25}d^{-1/3}-O(d^{-4/9}).
$$

The [earlier test](../twelve-cycles/proof.tex) showed that a twelve-cycle with all arcs good has twelve distinct neighboring type-two ten-cycles and unique five-edge segments. Our failure witness is a nongood arc. It need not be a coincidence between two neighboring cycles.

The proof keeps heavy branches with many outgoing arrows in the [paired tournaments](../clipped-scores/proof.tex). The cost of missing tournament edges needs a sharper summation before discarding short lists. The resulting directed trims have a spacing constraint on almost every twelve-cycle. Except on an event of probability $O(d^{-4/9})$, two trims within three forward steps must point toward each other. There can be at most four such marked positions. The uniform completion estimate then gives the lower fraction.

### A condition on every dense subgraph

Suppose $q=o(1)$. Every subgraph $L$ retaining an edge fraction $s$ contains at least

$$
\left((1-\sqrt{1-s^3})^4-o(1)\right)\frac{nd^4}{4}
$$

type-two cycles of $H$. This is uniform over all $L$, including choices made after seeing every cycle. The type refers to the full graph $H$. The key is an involution switching the two heavy pairs. Two surviving three-edge prefixes in one ordered pair force a surviving five-edge branch at the other.

For arbitrary $q$, let $Z$ be the number of all ten-cycles in $L$. We obtain

$$
s^3\le q+\sqrt{2q+4\sqrt{10Z/P_4}}+O(d^{-1/2}).
$$

Consequently, if every split graph in the stated regime admits a subgraph with a fixed edge fraction at least $s_0>0$ and only $o(nd^4)$ ten-cycles, then

$$
\limsup_{n\to\infty}\frac{g(n)-(n/2)^{6/5}}{n}
\ \le\ \frac{11}{20}-\frac{1+s_0^3-\sqrt{1+2s_0^3}}{12}.
$$

We have no proof of that extraction. The known project interval stays at $[2/5,11/20]$.

## Why the twelve-cycle incidences alone are insufficient

Every finite bipartite core of girth at least twelve embeds as an induced subgraph of a finite admissible bipartite graph of girth at least ten with **exactly the original twelve-cycles**. All core arcs are good, with distinct designated neighbors on distinct unoriented arcs. All ten-cycles have type two and all heavy multiplicities may be prescribed to equal any one integer $m\ge3$.

The proof first excludes twelve-cycles in the finite templates of the [arc bound](../arc-frontier/proof.tex) by using their injective lift into a tree of charts. It then glues a separate template along each core arc. In particular one may preserve every twelve-cycle and all its overlaps in a generalized hexagon incidence graph. The size cost is substantial. With the template fixed, the resulting mean degree stays bounded as the core degree grows. The construction cannot supply a counterexample in the split regime. Unlike the earlier infinite construction, this one is finite throughout.

## Inputs, verification and next question

The [UCSD problem archive](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) and [Problem 614 discussion](https://www.erdosproblems.com/forum/thread/614) give the original question. The manuscript identifies the precise inputs from [linear-error](../linear-error/proof.tex), [clipped-scores](../clipped-scores/proof.tex), [arc-frontier](../arc-frontier/proof.tex) and [twelve-cycles](../twelve-cycles/proof.tex). The template existence theorem in arc-frontier uses [Otto's Corollary 4.11](https://arxiv.org/abs/1709.00031v3). For generalized hexagons see [Benson's Theorem 2](https://doi.org/10.4153/CJM-1966-109-8).

Run **python3 -B check.py** with Python 3.10 or later, standard library and assertions enabled. Compare with [verification.txt](verification.txt). Compile **proof.tex** twice using pdfLaTeX.

- Exhaustion of all 531,441 cyclic words with two signs and a blank finds 60 valid words with four marks and none with more.
- The script checks all five heavy-position choices, twenty arrows and 20,480 arrow and edge-subset combinations. It verifies the involution, reversal and the forced full branch.
- Three constructions start with three, four or five internally disjoint six-paths between common poles. Attaching finite open trees of charts at every core arc preserves the three, six and ten original twelve-cycles, respectively. A fresh scan of adjacency checks girth, bipartiteness, complementary paths, ten-cycle positions and all good core arcs. The open trees have type-one boundary cycles. These tests do not construct the closed templates used for the theorem.
- On 404 deterministic edge subsets the program checks the chart inequalities, including 215 ten-cycle-free subgraphs. Negative controls show why adjacent heavy positions and a second six-edge detour on the same arc are excluded.

These finite tests do not establish the asymptotic statements. No formal verification, external peer review or priority claim is implied.

**Next question.** Does order $n\sim2d^5$ force a subgraph retaining a fixed positive fraction of the edges with only $o(nd^4)$ ten-cycles?
