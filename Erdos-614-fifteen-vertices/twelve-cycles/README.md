# Twelve-cycle completions and global endpoints

**13 December 2026 · Blake Stone math project with OpenAI Codex · Proof proposals for review**

[Thirteen-page manuscript](proof.pdf) · [LaTeX](proof.tex) · [Exact checks](check.py) · [Transcript](verification.txt) · [Earlier arc bound](../arc-frontier/README.md)

For [Erdős Problem 614](https://www.erdosproblems.com/614) at $k=13$, let $g(n)=\binom n2-f(n,13)$. This is the maximum number of edges in a graph with no fifteen-vertex subgraph of minimum degree at least two. The limsup linear coefficient of $g(n)-(n/2)^{6/5}$ remains in **$[2/5,11/20]$**.

## Finite theorem

Take an admissible graph of girth at least seven with mean degree $d\ge(n/2)^{1/5}$ and use its [split graph](../linear-error/proof.tex) $H$. For an ordered four-edge path $a$, let $t(a)$ count simple twelve-cycles containing it. We prove

$$
\sum_a |t(a)-d^3|=O(nd^{13/2}),\qquad
\#C_{12}(H)=nd^7/24+O(nd^{13/2}).
$$

The error applies to **every family of four-edge paths**. The proof approximates the matrix of five-edge endpoints by a complete bipartite adjacency matrix. Two orthogonal vectors then force enough six-path collisions. For the reverse estimate, summing the excess above one continuation over prescribed paths pairs the five-path excess with seven-step walks. A Frobenius norm estimate gives the required error.

A heavy pair has at least three clean five-edge paths. A type-two ten-cycle has two heavy opposite pairs. It has just two free four-edge arcs, those left after trimming the ends off its heavy halves. Say a four-edge arc is good if free on a type-two ten-cycle and on no nonclean ten-cycle.

If $C_2/(nd^4)\to1/4$, almost every twelve-cycle has **all twelve arcs good**. It then meets twelve distinct type-two ten-cycles on these arcs, and every five-edge segment is the unique five-edge path between its endpoints. If $\eta$ denotes the fraction of twelve-cycles having at least one nongood arc, then

$$
\eta\le12\left(1-4C_2/(nd^4)\right)+O(d^{-1/2}).
$$

Thus a uniform lower bound $\eta\ge\epsilon-o(1)$ with $\epsilon>0$ would give $C_2\le(1/4-\epsilon/48)nd^4+o(nd^4)$. The [arc identity and walk comparison](../arc-frontier/proof.tex) would lower the linear upper coefficient to **$11/20-\epsilon/144$**. We have no such lower bound. In fact the checks below realize the entire pattern around one twelve-cycle in a sparse finite graph.

## Separate infinite obstruction

There exist connected countably infinite $d$-regular admissible bipartite graphs of girth ten, transitive on each side, with $d\to\infty$. At every vertex $x$,

$$
\frac{\#\{\text{type-two ten-cycles through }x\}}{10d(d-1)^3}\to\frac14 .
$$

This normalization counts **all** ordered four-step paths per vertex. At each vertex the corresponding ratio of excess five-edge paths to all four-edge paths tends to $3/2$. There are global neighbor bijections for every edge label. Choosing a root with equal weight on the two sides satisfies the mass-transport identity.

The [previous construction](../arc-frontier/README.md) supplied finite templates and a local packing of words. Here we thin the packing to control overlaps in every bounded family of copies, then impose all cycle relations in a group. A minimal planar diagram and a separator bound exclude all unintended short words through length twelve. Counting longer closed walks also bounds every finite subgraph's mean degree by $d^{7/8}$.

This obstructs any uniform saving valid for the entire class of unimodular regular admissible bipartite graphs of girth ten. **It does not refute a finite saving.** Every radius-six ball here has at least $(1-o(1))d^6$ vertices, incompatible with the finite order $n\sim2d^5$. Nonamenability rules out extracting large, nearly regular subsets of these graphs. It alone does not prohibit finite quotients. No approximation by finite graphs is claimed.

## Prior work and sources

The [UCSD problem archive](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) and [Bloom listing](https://www.erdosproblems.com/614) give the problem statement. [Ma and Tang](https://github.com/QuanyuTang/erdos-614-turan-reduction/blob/0172ee80066af1a822f4f1cb59324348fce63bd3/erdos614_note.pdf) give the finite-family reformulation. The [linear-error](../linear-error/README.md), [clipped-score](../clipped-scores/README.md) and [arc-frontier](../arc-frontier/README.md) manuscripts supply the earlier bounds. Only the infinite theorem uses the earlier finite template existence result. It also uses [Pippenger's matching theorem as stated by Alon and Yuster](https://web.math.princeton.edu/~nalon/PDFS/ayhyper2.pdf) and the [Lipton–Tarjan planar separator theorem](https://doi.org/10.1137/0136016).

## Checks and next question

Run **python3 -B check.py** using Python 3.10 or later, standard library, assertions enabled. Compare with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX.

- The checks start from a central twelve-cycle. For selected four-edge arcs they add a fresh six-edge complement. Number each resulting ten-cycle starting with that arc at positions 0 through 4. At opposite positions 1 and 3 they add one or two fresh five-edge paths. An independent scan of adjacency enumerates cycles through length twelve, all five-path multiplicities, complementary paths, good arcs and six-path collisions. Bipartiteness, girth ten or greater and the complement test certify admissibility by Section 09.
- With all twelve arcs selected and one new path per heavy pair, the graph has 168 vertices, 204 edges, 48 type-one ten-cycles, twelve type-two ten-cycles and exactly one twelve-cycle. All its arcs are good. A second example has 264 vertices. Negative controls include a graph with an eight-cycle and an explicit forbidden pair of disjoint six-edge complements.
- Exact arithmetic checks cover 607 neighbor multiplicity profiles, 9,625 repeated-copy accounting profiles, the two-face overlap threshold and 101 conditional coefficient comparisons. They do not compute the infinite graph or establish the asymptotic claims. There is no formal verification or priority claim.

**Next question.** Can the twelve distinct neighboring ten-cycles recur around a $1-o(1)$ fraction of all $nd^7/24$ twelve-cycles in the finite regime? A single occurrence is consistent with admissibility. The multiplicity of simultaneous occurrences is the issue.
