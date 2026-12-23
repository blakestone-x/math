# Hamiltonian cycles in undirected Cayley graphs

**FAILED** · Screened on 2026-12-23. No mathematical result claimed. No Lean file.

**Question.** “Every connected Cayley graph on a finite group with at least 3 elements is Hamiltonian.” [Bedert, Draganić, Müyesser and Pavez-Signé, Conjecture 1.1](https://arxiv.org/pdf/2603.08675#page=1) use symmetric generating sets. For such a set $S$, the edges are the unordered pairs $\{g,gs\}$ with $s\in S$. The requested cycle visits each vertex once and closes back at the start. [Kourovka 20.32](https://arxiv.org/pdf/1401.0300v52#page=165) asks for a related list of partial products. A path alone does not settle this cycle problem.

**Why it matters.** This is a basic question about how group symmetry constrains a generally difficult graph problem. Bedert et al. treat sufficiently large graphs of degree at least $n^{1-c}$ for some $c>0$. A sparse family outside known results can be checked by explicit cycles for each minimal symmetric generating set. One finite counterexample with a checkable exhaustive search certificate would settle the conjecture.

**Independent papers.**

- [Glover and Marušič](https://arxiv.org/abs/math/0508647), *Hamiltonicity of Cubic Cayley Graphs*, opening discussion.
- [Li and Methuku](https://arxiv.org/abs/2609.38135), *A nearly linear bound for the Lovász conjecture*, p. 1, explicitly state the cycle conjecture for Cayley graphs.
- [Xiao and Zhong](https://arxiv.org/abs/2612.19857), *Two Hamiltonian Lifting Theories for Non-Solvable Cayley Graphs*, abstract and special cases.

**Status check.** Searched arXiv for “Cayley graph” + “Lovasz” and 2026 DataCite and GitHub records for “Hamiltonian” + “Cayley graphs” + “conjecture”, “Rapaport-Strasser” + “Cayley” and “Lovasz” + “Cayley graphs” + “proof”. Looked for AI and formal claims as well. The December 2026 Xiao–Zhong preprint describes conditional constructions and formal checks, and explicitly reports the nonsolvable case open. No full resolution surfaced.

**Expert check first.** Confirm symmetry, connectedness and the closing edge, then check whether a known lifting theorem covers the proposed family.
