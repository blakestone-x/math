# Crossing genus: explicit polynomial upper bound via mod-two triangle homology and arc systems

**Status:** internally independently audited complete affirmative answer to Paul–Salazar–Weinberger's specific O(2^g) upper-bound question, substantially stronger polynomial O(g³). External priority provisional; no matching lower, exact f(g) or drawing algorithm.

For g≥1, a particular explicit rotation cannot have a simple drawing on closed orientable genus-g surface once n>4g(2g+1)(2g+2)+2. Thus f(g)≤4g(2g+1)(2g+2)+3. The parent mod-two homology obstruction gives pairwise distinct rooted triangle labels; paths between two fixed punctures form a system of nonhomotopic arcs intersecting at most twice. Apply Przytycki's prior arc-counting theorem. [Cubic upper theorem](Polynomial-Cubic-Upper-Bound.md) · [Audit A](Polynomial-Audit-A.md) · [Audit B](Polynomial-Audit-B.md).

Parent [single-exponential proof](Proof.md) remains valid even for semi-simple drawings with unlimited crossings of independent edges, and can give smaller explicit bounds for small genus. [Audit A](Audit-A.md) · [Audit B](Audit-B.md). [Actual finite Lean triangle-palette obstruction](Formal-TrianglePalette/), 38 replayed declarations; surface topology remains prose. [Original open question](https://arxiv.org/abs/2207.00312)
