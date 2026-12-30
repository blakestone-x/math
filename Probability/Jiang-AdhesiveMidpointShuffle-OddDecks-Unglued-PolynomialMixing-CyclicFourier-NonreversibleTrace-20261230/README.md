# Polynomial mixing of the unglued midpoint shuffle on every odd deck

Primary source Yunjiang Jiang, arXiv:2611.02092v1 (Nov 1, 2026), explicitly leaves an odd-deck unglued interpolation upper bound untreated in §13.3.

For every odd n≥3 we prove irreducibility, aperiodicity, squared-operator gap Ω(n^(-9/2)), and total variation mixing O(n^(9/2)(log n + log(1/ε))). The proof uses near-central cut commutators to produce local three-cycles, a binomial-window cyclic Fourier estimate, comparison to classical random transpositions squared, and a nonnormal Schatten trace bound.

See manuscript.pdf and manuscript.tex. Run python3 verify_midpoints.py and python3 verify_midpoints_independent.py for independent exact Fraction midpoint arithmetic diagnostics on 200 odd deck sizes n=3..401. These are supplemental checks only; the main theorem is analytic at all sizes.

This is an upper bound for p=0, not a matching exponent or cutoff, and does not concern positive adhesion or an improvement to the even-deck bound. Two internal independent mathematical audits passed. No full Lean formalization or external expert acceptance.
