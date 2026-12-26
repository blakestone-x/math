# Research checkpoint · 26 December 2026

**Question.** Is the coefficient $\sqrt{8/3}$ in the [balanced binary upper construction](../gap.tex) the true leading coefficient of $n/2-\max(K_{\rm hit}-K_{\rm tr})$?

**Proposed answer.** Yes. On connected simple undirected graphs with minimum degree at least two excluding cycles, with a uniform first step and stationary vertices as independent start and target, the minimum deficit equals

$$
\sqrt{8n/3}+\log_2 n+O(1).
$$

The [paper](paper.pdf) proves matching bounds with a finite exact component calculation. Its conclusions are research claims pending external review. [Sources and comparison](PRIOR.md) and [checks](VERIFY.md) specify scope.

## How the proof fits together

1. **Arc equations.** The change from projection to first arrival is a target-star variance in a flow minimization. With $\pi_i=d_i/N$, conductance-weighted trees include positive edges with probabilities $p_e$ and force zero-resistance edges. Set $V=\sum p_e(1-p_e)$. Let $X$ count in expectation edges that occur in opposite orientations in two independent trees rooted according to $\pi$. The deficit is bounded below by $V+X-\sum(1/2-1/d_i)$ up to a nonnegative term.
2. **Local separation.** Suppress degree-two paths. Distribute $V$ and half the tree-inclusion sum among endpoint incidences in proportion to an affine function of their conductance shares. The margins pay for parallelism and reduce the remaining one-bridge cases to 2–7 core vertices. The exact minimum there is $28/25$ in the normalization of (9). Only a triangle can attain terminal cost $2/3$ after the bounded mass correction.
3. **Metric-graph control.** Variance alone can leave a long cycle of three-valent vertices with one bridge apiece essentially uncharged. On each bridgeless component polarize the resistance formula for the tau constant. Opposite orientations then supply the missing linear control. An excess $J_*$ pays for the exceptional core vertices and excess branching. A separate $Z$ pays for unreserved internal zero-resistance edges.
4. **Leading scale.** A high-degree set with small relative boundary gives $J_*\ge\sqrt{N-2n}/2-o(\sqrt n)$. Mark core links with omission probability below $K_0/\sqrt n$. A short-cycle exclusion bounds the cycle rank after contracting unmarked components. In a sampled tree the marked shorts thus have at most $L+O_{K_0}(1)$ ends, where $L$ counts true terminal components. Convexity along leaf paths supplies $2n^2/(NL)$ in the limit. Send $n$ to infinity before $K_0$. Minimizing forces $N\sim 2n$, $J_*=o(\sqrt n)$ and $L\sim\sqrt{3n/2}$.
5. **Second scale.** Reapply the path estimate only on bridge edges entering ordinary path vertices. All edges entering junctions remain available. A bound on omitted path lengths lets half of $J_*+Z$ absorb the error in replacing the path cost by $n/L$. On the rooted tree the distance through a junction of descendant mass $\mu$ is charged at length $1-\mu$. Upstream labels and a weighted count force cost $\log_2 n-O(1)$ after absorbing excess degree. The resulting lower bound contains the explicit additional terms
   $$\frac{2}{3L}(L-\sqrt{3n/2})^2+\frac14(J_*+Z).$$
   Consequently a bounded additive error permits $O(n^{1/4})$ deviation in the number of ends, and only $O(1)$ vertices in exceptional components.
6. **Construction and reverse transfer.** Equal-length arms up to rounding on a balanced binary tree attain the growing terms. The exact formula for triangle-ended trees transfers Goubko's generalized Huffman optimization to projection error at prescribed degrees. Regrouping 32 balanced subtrees into ten triples and one pair improves the original deficit by $20143/8448+o(1)$. At fixed prefix, the residual contains $4(1-1/x)-2\log_2 x$ for dyadic phase $1\le x<2$.

## Traps and alternative arguments

* Jensen's inequality on the bridge edges alone leaves out long nonbridge subdivisions. First use the almost-forced paths in a random spanning tree. The [switching argument](reviews/bridges.md) is a second route for controlling their length. The paper uses the leaf count instead.
* Counting every degree-two vertex and then every branching cut can charge the same edge twice. The second application uses disjoint sets of parent edges. Put the weight of a suppressed path at its upper endpoint so a branch never claims mass above it.
* A crude lower bound $1-\mu\ge1/2$ loses a factor of two in the logarithm. Keep the descendant mass in the counting potential. The [alternate convexity derivation](reviews/branch-kraft.md) gives the same estimate.
* At a triangle vertex away from the bridge, using only the original current overestimates the gap contribution fourfold. Reoptimizing gives $1/(2N^2)$. A reversed direction in an early program comment was corrected. Its implemented expression and the results were unchanged.
* Contracting three binary levels saves $113/48+o(1)$, but a different grouping saves another $85/2816+o(1)$. The fixed 32-slot optimum does not settle the full graph problem.

## Review and next question

Four internal AI reviewers examined the main argument. The independent enumerations, polynomial tests, direct rational solves, distance minima, partial Lean results and current limitations are documented in [VERIFY.md](VERIFY.md). No full formal proof or external review is claimed. The [parent checkpoint](../CHECKPOINT.md) describes the earlier stage.

**Does the globally optimal bounded residual converge?** First isolate the contribution of every exceptional component admitted by Theorem 2. A useful intermediate problem is whether each such component can be replaced at nonincreasing cost to $o(1)$ by a junction or terminal triangle, retaining the incident stationary masses. Within triangle-ended trees one can then optimize integer partitions of the branching excess and apply the exact Huffman reduction. The oscillation for each fixed prefix does not decide what the lower envelope does.
