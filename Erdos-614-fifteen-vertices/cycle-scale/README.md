# The second-order twelve-cycle bound

**14 December 2026 · Blake Stone math project with OpenAI Codex · AI-assisted partial proof proposal**

[Ten-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Exact diagnostics](check.py) · [Transcript](verification.txt) · [Earlier nongood-arc result](../extreme-scores/README.md)

In [Erdős Problem 614](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) at $k=13$, complementation makes $g(n)=\binom n2-f(n,13)$ the maximum number of edges of a graph with no fifteen-vertex subgraph of minimum degree at least two. Call such graphs admissible.

## A bound at the next order

Take a **finite admissible $d$-regular bipartite graph of girth at least ten** with a uniform root $o$. Write $t_{12}(o)$ for the number of simple unoriented twelve-cycles through it. We prove

$$
2\mathbb E t_{12}(o)=\frac{24\,\# C_{12}}n
\le d^7-\frac92 d^6-\frac56 q d^2 P_4-\mathbb E\beta_o+O(d^{35/6}).
$$

Here $P_4=d(d-1)^3$. The fraction $q$ counts nongood ordered four-edge paths. A good path is on a ten-cycle with two heavy opposite pairs and cannot be obtained from a five-path at a heavy pair by deleting an end edge. A pair is heavy if at least three five-paths join it. For $S_x$ the set of five-path endpoints from $x$, $\beta_x$ counts ordered two-edge walks starting in $S_x$ and ending outside $S_x$.

If $2\mathbb E t_{12}(o)=d^7-(9/2)d^6+o(d^6)$, an induced subgraph has order $n_*=2d^5-11d^4+o(d^4)$ and mean degree $d-o(1)$. This would attain $(n_*/2)^{6/5}+(11/20+o(1))n_*$ edges. Conversely, a finite graph in the stated regular class with this order has the displayed cycle asymptotic. Neither direction asserts existence. [Benson's generalized hexagons](https://doi.org/10.4153/CJM-1966-109-8) have $2t_{12}(x)=d(d-1)^6$ at every vertex, so the best asymptotic deficit coefficient in this class lies in $[9/2,6]$.

## Why the infinite comparison has a strict gap

Take a **connected countably infinite** admissible $d$-regular bipartite graph of girth at least ten. Require side-preserving automorphisms to act transitively on each side. Give one root of each sign probability $1/2$ and assume the mass-transport identity in Section 01. This includes the [earlier examples with almost every arc good](../twelve-cycles/README.md). We prove

$$
2\mathbb E t_{12}(o)\le d^7-\frac{23}2d^6+O(d^{35/6}).
$$

If $\mathbb E\beta_o\ge7d^6$, the common bound suffices. Otherwise an invariant rule discards at most 1,680 edges at each vertex. Every remaining component has diameter at most eleven because its five-path supports overlap along every retained walk of length twelve. Restoring all internal edges leaves finite regular components with a common degree $d-s$, where $1\le s\le1{,}680$. A cycle leaving one component has two crossing edges. Splitting the intervening ten steps into lengths $i$ and $10-i$ gives only $O(d^{11/2})$ crossing twelve-cycles per vertex on average. Applying the finite bound inside the components accounts for the additional seven in the deficit.

This obstructs reaching the finite upper endpoint by such an infinite model. It does **not** force a fixed positive nongood fraction, improve the unrestricted linear interval $[2/5,11/20]$ or replace the previous estimate for irregular split graphs.

## Proof checks and limits

The bound uses the matrix $R$ of excess five-path counts over one per covered pair. At each root $x$ the support of its row has size at most $5d^4$. The direct degree bound on the squared Euclidean norm of that row times adjacency allows $O(d^6)$, which could change the answer. Restricting first to vertices with more than $d^{5/6}$ neighbors in the support and peeling their induced graph gives $O(d^{35/6})$. Another necessary correction is subtracting $d(d-1)^5$ equal pairs of six-paths from each squared row norm. Retaining this diagonal would give $7/2$ in place of $9/2$.

Run **python3 -B check.py** with Python 3.10 or later and assertions enabled. Compare the output with [verification.txt](verification.txt). Compile **proof.tex** twice with pdfLaTeX. No computation is needed in the analytic proof.

- The script uses a decagon, a dodecagon, Benson's graph over the two-element field, and a cubic graph of order 6,588. It checks path moments against direct cycle enumeration, the average change of five-path supports, the arc charges, the boundary estimate and two-crossing counts.
- The cubic test uses 366 blocks on 18 vertices. Two additional five-paths opposite positions zero and two of a decagon give each block its five ten-cycles. A verified difference set modulo 183 assigns the fourteen remaining sockets to neighboring blocks. Simultaneous translation of both groups of 183 blocks preserves all edges, so 36 representative roots suffice. The test recovers 1,464 type-one, 366 type-two and 183 twelve-cycles. The crossing decomposition here is prescribed for testing the path products. It does not simulate the asymptotic flag threshold.
- The arithmetic tests check the diagonal subtraction at 1,001 values and all six exponents in the two-crossing bound. The finite diagnostics do not establish the unbounded assertions.

The [UCSD archive](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) records the question and attribution. [Benson, Theorem 2](https://doi.org/10.4153/CJM-1966-109-8) supplies the benchmark. The [arc accounting](../arc-frontier/proof.tex) and [earlier twelve-cycle analysis](../twelve-cycles/proof.tex) motivate the estimate. The manuscript proves its counting bounds directly. The [linear-error manuscript](../linear-error/README.md) gives the unrestricted interval. External peer review, formal verification and priority confirmation remain outstanding.

**Next question.** Can one force $q+\mathbb E\beta_o/d^6$ to be bounded below by a fixed positive constant in the finite regular class? This would exclude the upper linear endpoint within that class. The general problem would still require handling irregular graphs and shorter cycles.
