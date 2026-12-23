# Three attacks in discrete mathematics · 23 December 2026

> **Correction, 23 December 2026.** This screen missed [Ke Xiang’s 4 December report](https://doi.org/10.5281/zenodo.24818450) of a 2,161-coset counterexample to Sun’s general-group conjecture. The list therefore included a problem with a prior reported resolution. A [follow-up](../2026-12-23-frontiers/cosets/README.md) gives a Lean-verified 73-coset example and a separate informal proof for all $k\le7$. The original single-tuple label below is unchanged.

**[Diameter-three circulants](circulants/README.md) · LEAN-VERIFIED.** Seven labels modulo 171 give a lower coefficient of $171/2744$ for $CC(d,3)/d^3$ as $d$ grows, improving the [December benchmark](https://github.com/cslib-community/cslib-frontier/pull/15698) of $255/4096$ by about 0.0995%. The [formal comparison](circulants/Comparison.lean) proves a strict inequality for **all** $d\ge4.8\cdot10^{27}$. A second construction handles odd degrees directly. Priority is provisional.

**[Erdős 36](overlap/README.md) · LEAN-VERIFIED.** With $a=\lceil0.38058n\rceil$, the minimum overlap satisfies $M(n)\in\{a,a+1\}$ at 115 specified orders, including every $1\le n\le96$. The upper witnesses are paired with a previously published lower bound. The finite table gives no determination of the limiting constant.

**[Sun's conjecture](cosets/sun.md) · PARTIAL.** A proposed proof excludes the seven indices $(6,6,6,6,6,12,18)$ in arbitrary groups. A fresh adversarial reader repeated the finite computation by a different method and found no gap. The full argument has no Lean proof.

[Replay instructions](verification.md) · [Compiler output](lean-verification.txt) · [Decision log](decisions.md)

## Why these twelve

Scores estimate the value of a checkable advance in this run. Reach is a subjective 1–5 rating based on independent research activity and the range of applications. Odds estimate the chance of a **strict partial result** under this computational budget, in percent. They are judgments, not measured frequencies. The score is reach times that estimate. Screening, pilot searches and resolution checks overlapped. The scores describe the reasons for selection, without claiming a preregistered forecast.

| Rank | Problem page | Reach | Odds % | Score | Most promising check |
| ---: | --- | ---: | ---: | ---: | --- |
| 1 | [Undirected circulants](circulants/README.md) | 4 | 45 | 180 | Signed covers and a lift at fixed diameter |
| 2 | [Minimum overlap, Erdős 36](overlap/README.md) | 5 | 34 | 170 | Explicit partitions at missing orders |
| 3 | [Disjoint cosets, Kourovka 20.99](cosets/sun.md) | 4 | 28 | 112 | Exclude a specific seven-index tuple |
| 4 | [Star edge-coloring](screening/star-edge.md) | 4 | 15 | 60 | Search small obstructions or structured cubic families |
| 5 | [Seven-cycle Shannon capacity](screening/seven-cycle.md) | 5 | 10 | 50 | A code surpassing existing recursive bounds |
| 6 | [Sparse rulers, Erdős 170](screening/erdos-170.md) | 4 | 11 | 44 | A family improving the limiting cost |
| 7 | [Property B, Erdős 901](screening/erdos-901.md) | 5 | 8 | 40 | A smaller unsatisfiable hypergraph |
| 8 | [Graceful trees](screening/graceful-trees.md) | 5 | 7 | 35 | A labeling theorem for an uncovered family |
| 9 | [Cayley Hamiltonicity](screening/cayley.md) | 5 | 6 | 30 | Explicit cycles beyond the dense case |
| 10 | [Kimmerle, Kourovka 20.6](screening/kimmerle.md) | 4 | 6 | 24 | An integral unit with forbidden order |
| 11 | [Convex position, Erdős 107](screening/erdos-107.md) | 5 | 4 | 20 | A realizable small orientation certificate |
| 12 | [Moore graph of degree 57](screening/moore-57.md) | 5 | 2 | 10 | Exclude a further automorphism type |

Each page identifies the parent question, research papers and searches for recent resolutions. The three independent citations are for the mathematical problem, including studies of its parameter cases. A new numerical bound need not have previously been posed as a separate conjecture. Open status means no full resolution located in the sources checked. The direct Erdős forum was inaccessible, so those pages identify the mirrors and other sources used.

**Labels.** LEAN-VERIFIED refers only to the stated Lean theorems. INFORMAL PROOF identifies a written argument or a deduction using external work. PARTIAL marks the restricted coset argument and computational comparisons. FAILED records a discarded attempt or a screen with no research result. No unrestricted conjecture here is reported solved.
