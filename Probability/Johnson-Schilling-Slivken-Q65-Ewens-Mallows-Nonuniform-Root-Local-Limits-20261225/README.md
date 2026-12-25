# Johnson–Schilling–Slivken Q6.5: Ewens and Mallows nonuniform-root local limits

**Prior-art correction (25 December 2026): independent rediscovery.** [Ewens and Mallows limits of the fixed-point forest](https://doi.org/10.5281/zenodo.24807428), Zixuan He, WRS-P003274-v1, 2026-12-04, was directly checked. Zixuan He's earlier paper gives the Ewens, finite-bias Mallows and fixed-q regimes, including stronger even/odd all-radius limits at fixed q>1. Our overlapping findings are independent rediscoveries, not a new resolution; no novelty asserted. We retain the internally audited proof with attribution and do not count the original question as newly resolved.

**Status:** Candidate theorem; two independent internal mathematical reviews passed. External review and research priority remain unconfirmed. Not Lean-verified.

Candidate local limit for every fixed positive Ewens parameter and diffuse near-uniform Mallows scaling, plus fixed q<1 divergence and q>1 parity obstruction to a full limit, drawing on credited HMV/MSV prior. No parity-subsequence characterization, no all scaling claim. Exact deterministic comparator interval endpoint annotated.

- [Manuscript PDF](paper.pdf)
- [Exact reviewed LaTeX](paper.tex)
- [Audit 1](AUDIT-1.md) · [Audit 2](AUDIT-2.md)
- [SHA-256 manifest](SHA256SUMS)

As noted in Audit 2, the original JSS Claim 3.7 uses the closed interval [0,r/n], not the half-open interval in the reviewed draft. The PDF corrects this typographical endpoint to match the source; the union bound still holds at order O_r(1/n), and no other mathematical change was made. The exact reviewed source is preserved.
