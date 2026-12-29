# Conjugacy-class and subgroup multiple tilings of PSL₂(q)

[Six-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Bibliography](references.bib) · [Verification](VERIFICATION.md) · [Lean finite-field trace algebra](formal/README.md).

Complete classification of multiple tilings by one conjugacy class and a subgroup in PSL₂(q), every prime power q≥4, giving subgroup types, class conditions and exact multiplicities. Apart from the full-group factor: Borel with nontrivial unipotents, nonsplit torus normalizer with any nonsplit semisimple class in even characteristic, or the order-four class when odd q≡7 mod 8; explicit exceptional cases at q=5,7,9,11. The proof combines class/coset trace counts, subgroup classification, and exhaustive exact small-group checks.

Green–Liebeck’s Borel/transvection theorem and Terada's earlier even-characteristic character tables are prior (see manuscript bibliography); the individual class even criterion already follows from those tables. The potentially distinct scope is the odd-projective selectivity and complete all-prime-power/all-subgroup classification. This addresses the PSL₂ family of Fang–Yang Problem 1.2 ([source](https://arxiv.org/abs/2612.34750)), not every nonabelian simple group. Two independent internal audits; priority provisional.

Reproduce small cases with `python small_groups.py` and `python projective_checker.py` (independent projective-permutation implementation using NumPy); check additional trace/norm fibers with `python verify_trace.py`. All avoid floating-point mathematical tests.
