# Optimal square-root exponent for Minimum Sum Vertex Cover on minor-free graphs

**Theorem.** For every fixed H, exact Minimum Sum Vertex Cover and an optimal vertex ordering on all n-vertex H-minor-free graphs can be found in deterministic time and space 2^{O_H(√n)}, without degree restrictions. In particular the planar exponent matches the ETH lower bound of Biniaz et al., ISAAC 2026 Thm18 and removes the logarithmic gap in their earlier upper bound. The general tree P versus NP-hard question remains open.

[Full histogram algorithm and independent weighted planar separator approach](planar-proof.md) · [All fixed-minor-free extension](minor-free-proof.md) · [Independent mathematical audits](audit.md)

The key compression is the global histogram of orientation loads, counted by integer partitions, with degree-weighted bag states. The source orientation formulation and Cardinal–Fiorini–Joret, classical cost-weighted separators of Aleksandrov et al., and the new Marx–Pilipczuk–Węgrzycki weighted-treewidth result (including its degree-log CDS application) are all mandatory prior and credited. No new weighted-treewidth result, no P-vs-NP resolution for trees, no uniform ETH lower for every minor-free class. Priority provisional; internal cold audits not external peer review.


## Standalone manuscript and exact replay

[Five-page PDF](paper.pdf) · [TeX](paper.tex) · [BibTeX](references.bib) · [Exact replay](replay.py) · [Output](replay-output.txt). Root reproduced byte-identical output for exhaustive histogram tests on 120 trees and permutation optima on 84 small instances. These are finite implementation checks, not the source of the asymptotic proof. PDF SHA-256 `d6f53d648b0819aec848e7672f0ccbc587b1d62ffe861788a361d7192d913252`; TeX `cb115a7f194e9a54a1cd5c5f411d8ee8cd3419e2ec8a7d4518ec60369827a02f`; replay `fe18a9613d839e6cf606ca2c4a79460644cb84f827d6a274508fd8add38f5c23`.


[Actual finite histogram algorithm and root optimum in Lean](Lean-Actual-Finite-Histogram-Algorithm/README.md). Exact certified-trace states, orientation and graph cost; weighted width/runtime remain prose.
