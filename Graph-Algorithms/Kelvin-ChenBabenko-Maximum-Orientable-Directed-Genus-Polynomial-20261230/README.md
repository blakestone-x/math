# Maximum orientable directed genus is computable in polynomial time

This gives a deterministic polynomial-time algorithm for an arbitrary connected Eulerian **directed multigraph**, allowing loops and parallel arcs. It answers the complexity question posed by [Ellingham–Ellis-Monaghan, §8](https://arxiv.org/abs/2404.00325).

A fixed joint permutation-routing gadget replaces each vertex of indegree/outdegree d by O(d²) vertices of indegree/outdegree two. For every pair of input–output permutations the minimum number of switch agreements is exactly its binary parity defect. Thus the expanded graph G′ preserves δ(G′)=ξ_D, linking [Chen's general directed-genus formula](https://arxiv.org/abs/2612.27829) with [Babenko's degree-two polynomial combinatorial optimizer](https://arxiv.org/abs/2612.46880).

The algorithm computes the exact maximum orientable directed genus, produces an optimal alternating rotation system, and decides upper embeddability and orientable bi-Eulerian directed embeddability in polynomial time. The original directed input's edge orientations remain fixed. It does not claim a direct original-graph cut formula, an algorithm for choosing an orientation of an undirected graph, or a minimum-genus result.

## Reproducibility
- `manuscript.tex`: complete analytic proof; compile twice with pdflatex.
- `verify.py`: author exact routing diagnostic (Python 3, standard library only).
- `verify-independent.js`: independent exact diagnostic (Node.js).

The two diagnostics check the routing algebra separately from the proof; they are not an implementation of Babenko's graph optimization routine. The proof explicitly credits Chen, Babenko, Anari's earlier single-tour switching network, and Chen–Gross–Hu's earlier splitting theorem. External priority and peer review remain provisional.

[Proof PDF](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md). Two independent analytic reviews passed.

**Size-optimal routing refinement:** the independently audited [compact joint routing companion](Order-Optimal-Compact-Joint-Routing/README.md) replaces the quadratic switch gadget with Θ(d log d) switches at each degree d, preserving the exact 0/1 local optimum and reducing the expanded graph size to O(m log m). The matching lower bound is only for the universal binary-switch model, not all genus algorithms. No new end-to-end runtime claim.

**Direct degree-two partition formula:** a separate independently audited [quotient-cycle companion](Degree-Two-Direct-Partition-Cycle-Quotient/README.md) gives the static original-graph cut/partition expression asked for by Chen in the indegree/outdegree-two case, using an exact head-separation cost valid for arbitrary balanced digraphs. It does not assert the formula for arbitrary degrees.
