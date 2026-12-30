# Shift-quotient Hamming transfer for linear insertion–deletion codes

Given any linear code of length n and dimension k over a finite field, with maximum distinct-word LCS length L≤n−2, this note constructs a linear Hamming code of dimension k, length n−k−1+ε and distance ≥n−L−1, where ε indicates membership of the all-one word.

Consequences:

- Exact ordinary and strict half-Singleton extremizers force Hamming MDS codes.
- For nonbinary extremal lengths, explicit bounds N_q(k)≤2k+q−1 and N*_q(k)≤2k+q, sharpened for k≥q. This is not an exact nonbinary classification.
- Linear field-size necessity in the nontrivial exact regime, and a quantitative lower bound q≥(n−L−1)/(e+1) for half-Singleton defect e.
- General Hamming rate bounds transfer on the shorter residual scale; an explicit binary sphere-packing consequence strictly improves the old half-Plotkin endpoint in one regime.

The source [Qiu–Zhu–Sun–Li, arXiv:2612.46678v1](https://arxiv.org/abs/2612.46678v1), §3, asks the nonbinary extremal-length problem. The [Con–Guo–Li–Zhang ICALP2025 paper](https://doi.org/10.4230/LIPIcs.ICALP.2025.60), §1.4 Question 1, asks lower field-size bounds for arbitrary linear codes achieving or approaching half-Singleton. The shifted-difference method in Qiu §2.1 (6)–(7), CGHL shifted-puncture method, prior half-Singleton/half-Plotkin and Hamming inequalities are explicitly credited. The contribution is the rank-preserving finite residual quotient and scoped consequences.

No exact N_q classification, exact matching field-size upper bound, or alphabet-growth necessity for fixed positive normalized gap is claimed. No absolute priority or external peer review claim.

Files: `manuscript.tex`, `manuscript.pdf`, `VERIFICATION.md`, and `checker.py` (supplementary exact diagnostics).

[Fixed-rank superlinear alphabet bound](Fixed-Rank-Superlinear-Alphabet-Counting/README.md): arbitrary linear generator, finite distinct-symbol packing, q grows superlinearly for fixed rank and bounded absolute defect. Earlier rank-two ordinary theorem and RS exponent credited.
