# Disjoint shortest paths on chordal graphs of diameter three

We prove NP-completeness on connected simple chordal graphs of diameter exactly three, answering the second open question in Section 6 of Menashe–Zehavi (2026), [Min-Sum disjoint paths on subclasses of chordal graphs](https://doi.org/10.1016/j.tcs.2025.115723). Every terminal is distinct and simplicial; every demanded distance is two or three. The nonterminal graph consists of two cliques with nested cross neighborhoods.

The proof encodes each Boolean variable by the two perfect-choice patterns of a cyclic matching. Ranks on the second clique make a literal vertex compulsory precisely when its truth choice is false, leaving exactly the resources needed for the satisfied clauses. No routing can exploit a longer path. The same construction gives minimum-sum decision hardness with target equal to the sum of individual distances.

- [Paper (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact diagnostic](verify.py) and [recorded output](checker.log)
- [Verification and priority notes](VERIFICATION.md)

The source's separate FPT-by-number-of-pairs question and the interval-graph restriction are not addressed.

