# A sparse set with no intermediate natural density of sumsets

We construct one infinite set B of nonnegative integers, containing zero, with counting function O(log²(2+x)), consecutive gaps tending to infinity, upper Banach density zero, and upper Buck density one.

For **every** set C of nonnegative integers, positive lower asymptotic density of C+B forces upper asymptotic density one. Consequently:

- The attainable natural densities of C+B are exactly 0 and 1.
- For every positive integer k the attainable natural densities of kA+B are exactly 0 and 1, for the same fixed B.
- No prescribed pair of lower and upper densities 0 < α ≤ β < 1 can be realized for this B.

This gives a negative answer to the zero-density-set existence portions of Q3 and Q6 in [Faisant–Grekos–Pandey–Somu, arXiv:1809.07584v2](https://arxiv.org/abs/1809.07584). The latest deposit [Grekos–Pandey–Somu, arXiv:2612.47045v1](https://arxiv.org/abs/2612.47045) restates Q6 and proves a finite-B result (published 2024, [DOI](https://doi.org/10.2478/UDT-2024-0007)); that theorem remains valid.

The proof uses a classical finite Fourier mixing estimate and a sequence of widely separated residue-pattern blocks chosen independently of C. The positive result of [Leonetti–Tringali (2024)](https://doi.org/10.1017/S000497272300062X) requires upper Buck density zero and is distinct: our B meets every residue class modulo every positive integer. [Chu's revised preprint](https://arxiv.org/abs/2106.07808v2) removes a flawed theorem for a stronger multiplicative gap condition that is not asserted here.

The proof is analytical, not a numerical conjecture. No claim is made to classify all other possible lower/upper density pairs or all zero-density sets B. Priority remains provisional.

Files: paper.tex, paper.pdf, VERIFICATION.md. Compile LaTeX twice with pdflatex.

**Follow-on:** [Complete lower–upper density-pair spectrum for every fixed k](Complete-All-K-Density-Pair-Spectrum/README.md) realizes both boundary edges for the constructed B with additional stage separation; no interior pair can occur.
