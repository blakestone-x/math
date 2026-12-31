# Technical verification

31 December 2026.

The complete frozen 13,351-byte proof received two independent mathematical reconstructions. Both directly checked Gilman's fixed-width block determinant reduction, including actual Section 2 Eq. (5) and the final projection-removing Schur correction. They independently reconstructed the strict trace convexity argument, zero-forest characterization of circulation vertices, bounded prescribed-score correction along short directed paths, trace expansion with Schatten bounds, and construction realizing every interval value at every permissible sufficiently large order. The optional even-width equality-design criterion was also checked.

## Reproduce

Run `python check.py` (Python 3 standard library). It exhaustively enumerates balanced ternary vertices for widths 1 through 6 and evaluates the determinants using fractions. Output is in [check.log](check.log). These finite tests illustrate exact small-width constants; they are not needed for the general interval theorem.

The five-page PDF was compiled twice using pdfLaTeX without final warnings and visually inspected.

## Source scope and novelty

Direct source: [Pico Gilman, arXiv:2612.00800v1](https://arxiv.org/html/2612.00800v1), Question 1.1, Theorem 1.4, Section 2 Lemmas 2.2–2.4 and Remark 2.5. Bandekar et al. (EJC 2025) is credited for the Pfaffian lower bound. The established skew-Hadamard equality relationship is credited. Recent and historical searches included Liu–Xu arXiv:2610.25886; no matching full fixed-width limit interval was found. Direct WRS (14,045 entries) and AIRR (5,021 entries) source/title searches returned no matching new result. The own-repository prior on growing widths and separate regular-product-only study are cited explicitly by immutable links.
