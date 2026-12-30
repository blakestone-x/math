# Shifted-prime Goldbach singular-series correlations: Q32.13–32.15

Addresses three still-open questions in Ibar Federico Anderson's **latest version 15**, posted December 11, 2026 ([primary source](https://www.preprints.org/manuscript/202604.0599/v15); earlier journal version DOI 10.83900/goajs1031). The source's all-shift joint laws, mixed-moment rates, collision formulas, and endpoint limits are prior and expressly credited.

- **Q32.13:** The correlation range is not dense in [-1,1]. The entire interval (-38/65,-1/3) is a gap. The exact closure is [0,1] together with the nondegenerate correlations of arbitrary unconstrained five-state prime configurations. This gives certified finite Hausdorff approximation, not an explicit interval decomposition of the negative part.
- **Q32.14, density clause:** Positive-correlation pairs have a natural density, described by a sum of independent random local log factors. The law is non-atomic; a finite exact rational certificate gives density between 0.3534 and 0.3635. Exact zero-correlation pairs, the threshold's irrationality, and a complete arithmetic structural description of the positive set are not claimed.
- **Q32.15:** For every r≥3 there are two tuples of distinct positive odd shifts with identical complete matrices of pairwise 2-adic difference valuations but opposite nonzero joint cumulant signs. The requested universal-factor formula is a deduction from the source's prior collision partitions, with the correction that primes dividing individual shifts must also be eligible. The result does not contradict the source's pairwise signed-power-of-two difference theorem.

- [Manuscript](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact density certificate](verify_density.py)
- [Verification output](verification.txt)

To reproduce the density enclosure: `python3 verify_density.py 61`. This uses only Python's standard library, integer probability weights and exact Fractions. The branch checker visits 891,685 nodes and returns exact positive, negative, and ambiguous weights. Its analytic tail bounds are in the manuscript. The certificate is not needed for the analytic density-existence proof.

All results passed independent internal mathematical audits; priority screening against the current primary source and recent/historical records was clear provisionally. External peer review and absolute priority are not established. Substantially AI-assisted; no Lean verification claimed. No pointwise Goldbach, all-prime Chowla resolution, or unspecified higher sign classification.
