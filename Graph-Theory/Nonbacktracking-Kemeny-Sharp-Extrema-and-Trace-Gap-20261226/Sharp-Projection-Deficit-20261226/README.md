# The sharp projection deficit for nonbacktracking walks

**Follow-up · 26 December 2026.** [Optimal oscillations](Optimal-Oscillations-20261226/README.md) proposes the exact periodic bounded term and an eventual classification of all maximizing graphs, with 26 possible noncubic degree profiles. [Paper](Optimal-Oscillations-20261226/paper.pdf) · [Reproduction](Optimal-Oscillations-20261226/VERIFY.md). The material below records the earlier stage.

**26 December 2026 · Proposed proof with an exact finite step and partial Lean verification**

[Manuscript](paper.pdf) · [LaTeX source](paper.tex) · [Research checkpoint](CHECKPOINT.md) · [Prior work](PRIOR.md) · [Checks and reviews](VERIFY.md) · [Lean](lean/README.md)

A walker that cannot immediately retrace a step remembers the direction of arrival. On a long path that direction determines the next move completely. How large an error can one make by averaging away this information when predicting first arrivals?

Take a connected simple undirected graph with $n$ vertices, minimum degree at least two and at least one vertex of degree three or more. Choose the first step uniformly. Let $K_{\rm hit}$ be the actual first hitting mean, with independent stationary vertices as start and target, including time zero. Let $K_{\rm tr}$ be the trace of the centered arc inverse projected to vertices by averaging over outgoing arcs. The graph's projection deficit is $\mathcal D=n/2-(K_{\rm hit}-K_{\rm tr})$.

The proposed answer to the [previous manuscript's](../paper.pdf) square-root question is **yes**. The next term is logarithmic.

$$
\boxed{\displaystyle
\min_{|V|=n}\mathcal D=\sqrt{8n/3}+\log_2 n+O(1).}
$$

Equivalently the largest possible projection gap is $n/2-\sqrt{8n/3}-\log_2 n+O(1)$. The coefficient of $\sqrt n$ in the deficit is $\sqrt{8/3}\simeq1.632993$.

## Where both constants come from

![A binary branching tree with long paths ending in triangles.](binary-tree.png)

A long arm makes the arrival direction highly predictable. More arms spread the traffic, but each arm needs a way to turn around. A triangle is the cheapest end. With $L$ ends the two main costs are $n/L$ for the arms and $2L/3$ for the ends. Their sum has minimum $\sqrt{8n/3}$ at $L=\sqrt{3n/2}$. The branches that connect the arms cost about twice their depth, or $2\log_2 L=\log_2 n+O(1)$.

The hard part is ruling out graphs that avoid paying these costs. Dense regions can change the stationary probabilities. Long paths on cycles may look like extra arms without terminals. High-degree junctions can save depth. The [lower bound](scale.tex) handles the first two possibilities. A [weighted tree count](depth.tex) handles the third.

The bridge between subjects is a probability for **two random spanning trees**. Root each independently and orient it away from its root. The chance that both trees use an edge but point in opposite directions enters the projection deficit. A formula from [metric graph theory](metric.tex) bounds the total cost of such disagreements in a region without bridges. This forces the near-optimal graph to be almost a tree of paths and triangles.

In fact, if the deficit is within a bounded amount of the optimum, the number of terminal components is $\sqrt{3n/2}+O(n^{1/4})$. After deleting bridges, all but a bounded number of original vertices belong to a terminal triangle, a singleton of tree degree two or a singleton of tree degree three. This conclusion allows a bounded number of exceptional junctions.

## A better way to connect the arms

![A central vertex joins eleven groups. Ten contain three slots each and one contains two.](prefix-tree.png)

Start with 32 balanced subtrees whose terminal counts differ by at most one. Join ten triples and one pair to a common center. Put the remaining vertices on the long paths as evenly as possible. Compared at equal $n$ with the earlier binary construction, this **decreases** the deficit by

$$
\frac{20143}{8448}+o(1)\simeq 2.38435+o(1).
$$

The improvement is bounded, so both growing terms survive. The grouping is optimal for the [fixed 32-slot problem](prefix.tex). This manuscript did not determine the exact finite graph optimizer. For any fixed way of connecting equal-sized subtrees, the manuscript gives an explicit oscillating residual. The [follow-up](Optimal-Oscillations-20261226/README.md) finds that oscillation survives global optimization.

## What transfers back to trees

For a tree with a triangle at each leaf, the [exact deficit formula](prefix.tex) turns all dependence on the arrangement at fixed degrees into a weighted sum of pairwise tree distances. Give each leaf weight seven and each internal vertex weight equal to its degree. [Goubko's generalized Huffman algorithm](https://arxiv.org/abs/1502.01216v2) now constructs an exact minimizer for those degrees. The [reverse application](wiener.tex) bounds the terminal Wiener index with a degree penalty, even when the degrees are free.

## Status and replication

Four AI reviewers examined the central proof, including one fresh reader who did not help develop it. Two independent terminal enumerations agree on the minima and counts representing 3,771,684 labeled rooted configurations. Three routes recover the 32-slot optimum. Lean checks 17 component results. The full argument is a research proof with a finite calculation, pending external review. [Verification details](VERIFY.md) distinguish exact certificates, diagnostics and formal scope.

The [literature comparison](PRIOR.md) credits the earlier resistance and trace-gap work, the binary example in this repository, the metric identities and the Huffman theorem. Some recent deposits were accessible only as abstracts. Priority is provisional.
