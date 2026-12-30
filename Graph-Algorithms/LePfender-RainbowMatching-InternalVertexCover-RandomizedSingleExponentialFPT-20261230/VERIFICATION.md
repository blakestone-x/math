# Verification record

The exact frozen 12,204-byte proof received two independent mathematical audits covering the star-resource conversion, all center marks and internal-center edges, cardinality padding, distinct determinant monomials, subset Möbius union/exact multiplicity filtering, polynomial field size and one-sided Schwartz–Zippel bound, deterministic witness extraction with fixed sampled coefficients, and optional polynomial-weight extension.

The actual Le–Pfender 2014 source §5/6 defines the component parameter and asks the P6/P7-free case. Its prior P5-free FPT and P7-free XP results are credited. The 2017 randomized O*(2^k) result by Gupta–Roy–Saurabh–Zehavi concerns solution cardinality, not the nonstar-component parameter. Classical randomized exact matching and determinant testing are also credited. Own repository, live WRS 14,045-entry index and focused historical/current literature checks revealed no exact matching result in this structural scope.

Run `python verify.py` with Python 3. The diagnostic checks 250 exact brute-force marked-resource equivalences and 93 brute-vs-sieve comparisons, with 82 recovered admissible witnesses. The random seed is fixed; these tests do not prove the randomized failure bound, which follows from the symbolic coefficient argument.

The final paper was built in two clean TeX passes and all pages visually checked.
