# Exact minimum derived length three for all nonsquarefree power-equation gaps

Primary: [Yankovskiy, arXiv:2612.39889v1](https://arxiv.org/abs/2612.39889v1), §12.4. The source proved no-gap existence with a derived-length upper bound depending on p and k, and explicitly left the minimum open. We determine it exactly: d_min(n)=3 for **every nonsquarefree n**.

The lower bound reproduces a special case of our separately audited uniform metabelian word-gap result. The upper bound gives a metabelian replacement for the source's basic block via a truncated polynomial semidirect product and an automorphism-invariant functional restricted to the span of pth powers. It retains the source's central-product orbit-cancellation method and lifts it to all prime powers without adding a derived layer. Exact exponent p^{k+1}, failure probability p^{-r}(1−1/p)^2, and derived length at most 3 are proved. The source's no-gap existence and central-product method are credited; this answers the exact minimum question, not the size-minimization or squarefree-gap questions.

Two independent cold mathematical audits (director and proof lane) passed the full prime-power construction and lower-bound argument, including all quotients, shift actions, orbit calculations and exact source scope. The finite checker only tests the arrow-array norm identity for selected parameters (exhaustively for the smallest case); it is not a substitute for the proof. Current source and focused recent registry/own-repository/historical checks found no matching full d_min classification. Priority remains provisional. Prose proof, not an external peer review or claimed Lean verification.


[Full nonsquarefree construction in Lean](Lean/FullUpperConstruction/README.md)


December 30, 2026: the complete positive-nonsquarefree exact minimum theorem is now formalized, including the lower metabelian gap. A fresh eight-module source build and separate import checks produced 307 declared theorem reports and 614 matching axiom reports, using only standard Lean axioms. See the [complete proof packet](Lean/FullUpperConstruction/README.md) and its recorded build output. The earlier audit paragraph records the status before the formalization.
