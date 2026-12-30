# Verification

Two independent proof reviews checked the actual Iwata–Kobayashi auxiliary matrix source (arXiv:1905.13371, Section 6 Claims 6.2 and 6.3 and equation (3)), constant congruence preserving the full independent-line-variable Pfaffian polynomial, support maximum matching optimum, exact decoded bucket sums preserving all cancellations, randomized coefficient/witness recovery, rational matrix prime reduction, rounding of original rather than auxiliary weights, simultaneous gap decoding by residues, and approximate Pareto coverage with exact zeros. The coordinate-pair extension of independent parity sets to parity bases was also checked.

Run with Python 3 standard library:

    python verify.py

The exact output is in [verification.log](verification.log). The rank-two cancellation example is directly enumerated using signed Pfaffian expansion and rational dual floors; two nonzero raw coefficients cancel exactly in the decoded bucket. Additional small support families test every Pfaffian term retrieved for each window. The general lifting tests use finite abstract subset families, arbitrary signed binary costs, and exhaustive exact mock gap oracles, testing the original-weight FPTAS, joint gap/residue reduction and Pareto witness guarantee. They are finite diagnostics, not an implementation of the full Iwata–Kobayashi algorithm or substitutes for the proofs.

Prior checks include actual Iwata–Kobayashi, Camerini–Galbiati–Maffioli (1992), Galbiati–Maffioli–Viola (1999), Cheung–Lau–Leung (ACM TALG 2014), and ordinary multicriteria methodology. Exact repository/current registry and targeted historical searches found no matching above-optimum normalization. The earlier matching and common-base companion papers are credited. The final seven-page PDF was rendered and visually inspected.
