# Beyond the bridgeless case

**27 December 2026 · Three proposed proofs for independent review**

A hinge consists of a center and two labeled arms. If we place the three vertices at different points of an arbitrary planar set, how many ordered pairs of arm lengths must occur?

Our proposed lower bound is **a constant times $n^2/\log^2 n$**. The square grid gives order $n^2/\log n$. That single missing logarithm is the first unresolved case in our program after the one-bridge reduction. We can determine the exact worst-case order of the *collision count*, the number of pairs of hinges with the same two lengths, both with and without repeated vertices. The distinction matters because some length lists occur far more frequently than others.

## Results at a glance

For a fixed connected simple graph, $v$ counts vertices and $b$ counts bridges. A record lists the lengths of its labeled edges. Counts of distinct records below allow injective drawings. Constants may depend on the graph and fixed density or exception parameters. Write $L=\log(2n)$.

| Setting | Proposed lower bound for records | Square-grid order |
|---|---|---|
| Bridgeless graph, any positive fraction of all drawings on any planar set | $\Omega(n^{v-1})$ | $\Theta(n^{v-1})$ |
| Hinge on any planar set | $\Omega(n^2/L^2)$ | $\Theta(n^2/L)$ |
| Path of $k$ edges on any planar set | $\Omega(n^k/L^k)$ | $\Theta(n^k/L^{k/2})$ |
| Bridges form a path after contracting the remaining components, any planar set | $\Omega(n^{v-1}/L^b)$ | $\Theta(n^{v-1}/L^{b/2})$ |
| Any graph, positive-density subset of a fixed progression | $\Omega(n^{v-1}/L^{b/2})$ | $\Theta(n^{v-1}/L^{b/2})$ |

The last row assumes rationally independent generators fixed as the coefficient box grows. The side lengths can vary independently. That row allows different prescribed dense vertex sets and all but an arbitrarily small fraction of pins. It does not allow arbitrary deletions of a positive fraction of whole drawings. The first four rows tolerate retaining any fixed positive fraction of the drawings. For one bridge the [previous reduction](../arbitrary-plane/paper.pdf) gives the stronger sharp order if one imports Price's ordinary distinct-distance theorem.

## Manuscripts

1. **[A sharp norm bound for the planar equal-distance matrix](operator.pdf)** · [Source](operator.tex). On ordered point pairs the matrix tests equality of the two corresponding distances. Its spectral norm is at most $CnL$, attained in order on square grids. For a $k$-edge path the largest collision count, even for injective tuples, is $\Theta_k(n^{k+2}L^k)$. Sections 1–5 use classical incidence results and are independent of recent pinned-distance work. Section 6 uses the next manuscript to include bridgeless components between bridges.
2. **[Dense families of planar distance drawings](dense.pdf)** · [Source](dense.tex). For a bridgeless graph remove a prescribed small fraction of assignments. Fixing a pin and record now leaves boundedly many retained drawings. For a 2-vertex-connected graph on sets with $o(n)$ collinear points on every line, almost all assignments can be retained so that competitors with a common pin are congruent. These assertions use the uniform ordered-pair version of the weak pinned theorem. The congruence assertion concerns retained drawings on the specified set.
3. **[Pinned distances on dense subsets of fixed planar progressions](boxes.pdf)** · [Source](boxes.tex). A sieve in the longest coordinate works even when other sides stay bounded. The selected displacements have bounded multiplicity per length and work simultaneously for every pair of dense subsets. Section 7 treats all graphs, including branching trees. Full integral-basis cubes of fixed nonreal conjugation-stable number fields give matching upper bounds. A separate corollary for arbitrary sets with few ordinary distances assumes Goel's inverse theorem. The fixed-progression proof does not require that theorem or the general result of Price.

## Where the proof stops

The ordinary one-set question, the maximum number of distances from one pin, and the number of hinge records are different quantities. A sharp lower bound for the maximum pin on every planar set would imply the full graph law by [Section 7 of the earlier paper](../arbitrary-plane/paper.pdf). This remains a sufficient route. A proof of the hinge case could require less.

Theorem 4 of the matrix paper gives a test for a putative counterexample. Choose an ordered hinge uniformly, then a uniform hinge with its record. If there were $o(n^2/L)$ records, each of the four isometries matching corresponding arms in the two orientations would, with probability tending to one, map more than any fixed number of points back into the set. A proof that a fixed positive fraction of comparisons avoid this behavior would give the sharp bound on that class of sets. The grid already saturates the full second-moment estimate, so simply lowering that estimate by one logarithm is impossible.

[Verification, references and reproduction instructions](verification.md) · [Earlier arbitrary-plane theorem](../arbitrary-plane/README.md) · [Project index](../README.md)

These are AI-assisted research drafts. The proofs are open to correction. Priority, external peer review and formal certification are not claimed.

## Subsequent independent internal audits

The original outside Astra manuscripts `operator.tex` (blob f7d19d2e2bae259689d14aafcc60d9da59fae2ac) and `dense.tex` (blob f40badf96840d466895aa0d8b449a999bf4d951a) at [immutable commit d601803](https://github.com/blakestone-x/math/tree/d601803637fdeb2c7c597fc9d05e6f41e22b8f15) received two independent internal cold mathematical/source audits. Operator sharp norm, worst-case path collision, dense bridgeless fiber, congruence within the retained family, and bridge-path transfer passed. Original authorship preserved; manuscript sources unchanged. [Operator audit A](Independent-Audit-Operator-A.md) · [Dense audit A](Independent-Audit-Dense-A.md) · [Both audit B](Independent-Audit-Operator-Dense-B.md). Boxes and separate additive-set manuscripts are not audited by these receipts. No claim of sharp arbitrary hinge support or external review/priority.
