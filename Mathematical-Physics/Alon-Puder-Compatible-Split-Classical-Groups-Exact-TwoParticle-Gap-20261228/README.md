# Exact two-particle spectral gaps for all classical compact groups on compatible splits

**Theorem.** For arbitrary weighted Haar coordinate block updates in O(n), U(n), and compact Sp(n), assume the two-sided partitions defined by their blocks are pairwise compatible (at least one of the four pairwise intersections is empty). The infinite-dimensional group spectral gap equals that of an explicit two-particle Dirichlet–multinomial Markov chain, with parameter θ=1/2,1,2 respectively. Full refresh may be included. The class includes **every tree edge-split system, either side of every split, with arbitrary weights**, strictly extending laminar and disjoint holes. Reducible cases retain zero gap.

[Unified proof and finite Markov matrix](proof.md) · [Supporting O/U/Sp disjoint-hole proof](classical-disjoint.md) · [Laminar moment domination](laminar-unitary.md) · [Compatible split proof](compatible-unitary.md) · [Independent laminar trace proof](laminar-trace.md) · [Cold audits and prior comparison](audit.md)

This establishes Alon–Puder [Conj. 1.7/1.14](https://arxiv.org/html/2603.00353v1) in the compatible-coordinate-split class and extends the method to the other classical groups. Not a solution for arbitrary crossing splits, noncoordinate updates or local SO-only updates. Classical Radon eigenvalues are prior (Sahi–Zhang; Grinberg), as is unrestricted discrete exchange gap equality (Caputo–Quattropani–Sau); He’s disjoint-hole KMP example is credited. No separate KMP-only novelty claim. Proof internally audited independently, not external peer review; priority provisional.


**Special-orthogonal companion:** [SO(n)-only dynamics on compatible splits](../Alon-Puder-Compatible-Splits-Special-Orthogonal-Gap-20261228/README.md), separately resolves oriented sectors rather than assuming O=SO.


**Special-unitary companion:** [SU(n)-only dynamics on compatible splits](../Alon-Puder-Compatible-Splits-Special-Unitary-Gap-20261228/README.md), separately resolves nonzero determinant-charge sectors.


## Standalone manuscript and exact example

[Seven-page PDF](paper.pdf) · [TeX](paper.tex) · [BibTeX](references.bib) · [Exact SymPy replay](replay.py) · [Output](replay-output.txt). The explicit 10-state nonlaminar example has strictly smaller quadratic than linear gap for O(4) and U(4); Sp(4) ties at 8/3. Independently rerun with byte-identical output. The crossing example obstructs this proof mechanism, not the unrestricted conjecture. SHA-256 PDF `9865195aba2aefe79dd07fc45954d922118f08663f1572f96ad3855b1f782e3f`; TeX `f68ce665586ddc3142cd04955d3a2b086625ee3572f9faf66dac76544f3773d1`; replay `6a883584fc9151982800a0e959f0a25b6a2f19af5630d52038b2d0794aedd113`.


[Actual finite two-particle sector in Lean](Lean-Exact-Two-Particle-Sector/README.md): formal matrix, balance and projection properties. Full group spectral equality remains prose.
