# Energy-autarkic scheduling with two possible starts

This candidate manuscript answers the weak/strong complexity boundary and combined parameter question raised by Bredereck, Fluschnik and Heeger (ESA 2026).

- Arbitrary processing lengths: strongly NP-complete without battery, with exactly two consecutive starts and demand values only 1 and 2.
- Unit processing length, at most two starts: pseudopolynomial; the unary restricted ReductionResearch Q070 instance is polynomial-time solvable. This is not a claim that P differs from NP.
- Fixed job horizon: pseudopolynomial frontier algorithm with source battery equations and rational efficiencies; polynomial for fixed horizon and fixed number of distinct rational demand values, XP not FPT in those parameters.

The proof credits the classical Graph Balancing hardness construction and introduces an exact endpoint correspondence to the energy problem. The source has passed two independent internal mathematical cold reviews. This is neither Lean formalization nor independently human-peer-reviewed. Priority is provisional; see PRIOR-ART.md.

Files: paper.pdf, exact reviewed paper.tex, AUDIT-1.md, AUDIT-2.md, PRIOR-ART.md, check.py, REPLAY.txt and SHA256SUMS.

Reproduce author small-instance sanity tests with Python 3 standard library: `python check.py`. This is not a substitute for the analytical proof.
