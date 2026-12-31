# Nonvanishing local order and phase rigidity on multipartite, block, and cograph networks

This manuscript gives structural answers to [Khosravi's MathOverflow question 139906](https://mathoverflow.net/questions/139906/a-problem-on-graph-theory-and-complex-numbers). A connected graph is called rigid if every unit complex phase assignment whose closed-neighborhood sums are nonzero real multiples of its vertex phases has all phases on one antipodal line.

- **Complete multipartite graphs:** rigid exactly when complete, or when there is one nonsingleton independent part and an odd number of singleton parts.
- **Clique/cycle-block graphs:** rigid exactly when there is no cycle block of length at least four and every clique block of size at least three contains a private (non-cut) vertex. Either forbidden block gives nonrigidity even in an arbitrary connected graph with other unrelated blocks.
- **All cographs:** exact binary-cotree scalar recursion with intrinsic alignment bit, reducing recognition to finitely many rational linear feasibility systems of O(n) size. Nonrigidity lies in NP and rigidity in coNP on cographs. No hardness or polynomial-time recognition claim.

The source's complete-graph and tree cases are prior. The [Lean-checked existential result](https://github.com/lefttosolve2/open-math-agents/pull/203299) uses P3; this paper is not a first existential result. Related classical Kuramoto balanced/aligned equilibria, bipartite/complete cases and block decomposition are credited. Nonzero local closed-neighborhood coefficient is essential; the manuscript does not address stability of Kuramoto equilibria.

[Standalone manuscript](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md).

Two independent nonauthor analytic reviews passed each scope. No numerical or formal proof claimed, no unrestricted graph characterization, and external priority remains provisional.

[Manuscript PDF](manuscript.pdf) | [LaTeX source](manuscript.tex).
