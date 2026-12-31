# Sharp asymptotics and unique deletion witnesses for almost-avoiding permutations

[Read the paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

How many permutations can become 321- or 231-avoiding after deleting a small number of entries? We prove that, in the stated growing-budget regimes, almost every such permutation has exactly one successful deletion set. The number is therefore asymptotic to the number of marked insertion presentations:

`binom(n,t)^2 t! C_(n-t)`, where C is the Catalan sequence.

| Avoided pattern | Deletion budget |
|---|---|
| 321 | t = o(n) |
| 231 | t = o(sqrt(n)) |

For 321, the proof uses RSK shapes and a uniform hook-length comparison. For 231, it uses exact pointed Catalan-tree block counts, a stopping rule that produces two disjoint forbidden-pattern witnesses, and a marked-leaf ball second-moment bound. These ensure that the inserted points are all required deletions with probability tending to one.

The original problem is motivated by [Brignall–Ekhad–Smith–Vatter (2009)](https://arxiv.org/abs/2007.15111). Their fixed-budget generating-function conjecture was already resolved by [Zixuan He (2026)](https://worldresearchstate.com/research/papers/WRS-P003237/v/1/). This paper establishes the growing-budget asymptotics and uniqueness, not a new generating-function solution.

[Lean 4: actual finite Ferrers hook comparison, 321 count bound and deterministic deletion uniqueness](Lean/FiniteComparison/README.md). The RSK/Greene inputs and asymptotic random-tree arguments are identified in the manuscript and formal scope.
