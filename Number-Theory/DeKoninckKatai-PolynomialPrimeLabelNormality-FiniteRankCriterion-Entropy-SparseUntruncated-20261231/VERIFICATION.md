# Verification

Independently reconstructed proofs cover:
- arbitrary prime-power label encoding, translation orbit channels, simple-root Hensel tail;
- compound-Poisson Fourier transform and duplicate-conjugate necessity;
- order-p reduction and exact finite Laurent row criterion;
- Chebotarev reciprocal-root visibility and examples;
- limiting subgroup blocks and rational-kernel entropy;
- p-primary annihilator filtration with degree-window upper and lower bounds;
- no-lower-cutoff base/correction decomposition, summable Haar correction, AP-conditioned sieve, exact independent block convolution, and zero entropy of correction;
- explicit sparse prime subset, universal thinning of every divergent prime set (including simultaneous finite label types), and genuine split-polynomial untruncated transfer.

Reproduce exact finite diagnostics using python3 verify.py: binary Laurent row rank vs finite-block group size (24,576 checks), mixed Z/4 x Z/2 annihilator filtration (180 checks), quadratic prime visibility (23 checks). These verify structural finite identities; the asymptotic assertions are proved analytically.

## Dependencies and prior

- [De Koninck–Kátai 2015](https://doi.org/10.5802/pmb.10), final remarks on moving-window normality.
- Our earlier audited polynomial moving-window theorem, commit [81e6e4afeecefa46901c098b7008cd5809d8f595](https://github.com/blakestone-x/math/tree/81e6e4afeecefa46901c098b7008cd5809d8f595/Number-Theory/DeKoninckKatai-MovingPrimeWindows-AllPolynomialCounts-ExactShiftNormality-MultiplicityGCD-20261231), including precise classical sieve antecedents.
- Mangerel [arXiv:1612.09544](https://arxiv.org/pdf/1612.09544) Section 2, Lemmas 2.6 and 2.8, fixed-pair labelled Kubilius and Poisson model; Ford [Sieve Methods Lecture Notes](https://ford126.web.illinois.edu/sieve2023.pdf) Theorem 3.6; Gorodetsky [doi:10.1007/s10476-026-00178-w](https://doi.org/10.1007/s10476-026-00178-w) general sieve sequences.
- Arango-Pineros–Keliher–Keyes [arXiv:2103.14747](https://arxiv.org/pdf/2103.14747) actual Theorem A yields reciprocal prime sums by taking logarithms and removing higher reciprocal powers.
- Ford, Joint Poisson distribution of prime factors in sets, Math. Proc. Cambridge Philos. Soc. 173 (2022), and Pouly [Hexagon2610.00336v1](https://hexagonmath.org/pdf/2610.00336v1), prime surgery on an existing normal multiplicative sequence. The latter is a different mechanism from the sparse-support example here.

Krishnamoorthy [arXiv:2501.10962v2](https://arxiv.org/pdf/2501.10962v2), large-set correlation question; our theorem is existential in a subset and not a universal claim for the original set. Donoso–Le–Moreira–Sun [arXiv:2309.07249v2](https://arxiv.org/pdf/2309.07249v2), Corollary 3.12 concerns distinct geometric thinning of Gaussian primes.

Exact own repository, targeted primary/historical/current searches, and direct live WRS 14,045-entry registry reported no matching finite rank criterion or exact entropy correction law. Classical sieve, Poisson, module rank, and Chebotarev inputs are explicitly credited.
