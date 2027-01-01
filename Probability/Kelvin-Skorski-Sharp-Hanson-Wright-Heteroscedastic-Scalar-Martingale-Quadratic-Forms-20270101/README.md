# Sharp Hanson–Wright concentration for scalar martingale differences with predictable heteroscedasticity

This paper extends Skórski's independent, strictly sub-Gaussian inequality ([arXiv:2612.51047v1](https://arxiv.org/html/2612.51047v1)) to scalar conditional laws. It allows genuinely dependent martingale differences, random predictable variances bounded by an initial envelope, and an initially measurable symmetric matrix.

- **Sharp theorem.** For D the diagonal proxy envelope, M = D^(1/2) A D^(1/2) and Q = XᵀAX − Σ A_ii E[X_i² | past], the conditional log MGF is at most t²||M||_F²/(1−2|t|||M||op) when the conditional proxy equals actual predictable variance. Both common two-sided parameters are Gaussian-optimal. A valid smaller one-sided scale is also given.
- **General proxy theorem.** Without strictness, the conditional log MGF is at most 24t²||M||_F²/(1−8|t|||M||op). This proof does not rely on the new source tilt lemma.
- **Limits.** Examples show why predictable centering matters and why isotropy plus unit vector linear sub-Gaussian domination cannot give the general vector-block analogue.

Reverse conditional Gaussian replacement preserves the filtration, rather than globally tilting dependent coordinates. The sharp scalar tilt and matrix comparison are explicitly credited to Skórski. Hollow Gaussian replacement is credited to Ziemann; Hsu–Kakade–Zhang's PSD upper-tail result and Zajkowski's dependent-vector bounds are distinct prior work.

This is a scalar contribution to the martingale quadratic concentration issue discussed by Simchowitz–Foster (2020), not a resolution of unrestricted vector-valued noise or a new LQR regret theorem. No general predictable-matrix claim. See the exact proof in paper.tex and the verification notes.

[PDF](paper.pdf) · [Editable LaTeX](paper.tex) · [Verification](VERIFICATION.md)
