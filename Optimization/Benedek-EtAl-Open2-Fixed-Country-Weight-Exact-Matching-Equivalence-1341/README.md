# Fixed-country fair matching and Exact Perfect Matching
A candidate answer to Open Problem 2 in Benedek, Biró, Kern, Pálvölgyi and Paulusma, Mathematical Programming 214 (2025), 723–758, [DOI](https://doi.org/10.1007/s10107-025-02200-9).

* Deterministic polynomial-time Turing reduction to Exact Perfect Matching for every fixed number of countries and fixed number of distinct directed arc weights.
* Reverse deterministic many-one reduction already with two countries and two prescribed positive distinct rational weights, equal reciprocal arcs, positive efficient allocation, zero tolerance.
* Consequently randomized polynomial-time decision for all fixed bounds; high-probability polynomial optimization. An NP-hardness proof under deterministic polynomial many-one reductions would imply NP=RP.
* This does not claim unconditional deterministic polynomial time for Exact Perfect Matching, or a result for a bounded number of edge sums with arbitrary asymmetric arc values.

Theorem 9 of the source already gives a two-country, three-directed-weight exact matching equivalence; this manuscript credits it explicitly and extends the classification to all fixed bounds and the symmetric two-by-two reverse case. The exact source received two independent internal mathematical audits, not external peer review. Priority is provisional.

[Paper](paper.pdf) | [TeX](paper.tex) | [Prior art](PRIOR-ART.md) | [Audit 1](AUDIT-PERES.md) | [Audit 2](AUDIT-MATROID.md).
