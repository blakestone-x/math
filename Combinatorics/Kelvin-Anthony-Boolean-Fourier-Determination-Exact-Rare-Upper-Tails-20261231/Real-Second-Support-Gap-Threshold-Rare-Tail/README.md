# Real cube-polynomial second support gap and sharp threshold-degree rare tails

A real polynomial of degree at most k on the n-cube has minimum nonzero support size s = 2^(n−k), as established previously. We prove that its **second distinct support size is exactly 5s/4** whenever 1 ≤ k ≤ n−2. The boundary cases are also exact: 3 for k=n−1≥1, 2 for k=n≥1, no second weight for k=0.

The same gap controls rare failure of polynomial threshold degree: for independent Boolean signs, if n times the relative size of the radius-k Hamming ball tends to zero, the probability that threshold degree exceeds n−k−1 has the exact Stirling prefactor from the separate Boolean Fourier nondetermination companion. Conditional on rare failure, a Boolean rival exists with probability tending to one. The raw real witnesses overwhelmingly form a single positive scalar ray, and the oriented minimum sign pattern is asymptotically uniform.

- [Manuscript PDF](paper.pdf) · [LaTeX](paper.tex)
- [Verification](VERIFICATION.md)
- Exact finite support-rank checker included.

**Attribution and limits:** Valyuzhenich (2024), [arXiv:2303.10995v1](https://arxiv.org/abs/2303.10995v1), already proved the real minimum characterization. We credit this fully; our contribution is the second support gap and its rare threshold-degree transfer. The threshold/bounded-determination equivalence is prior, including [Anthony, arXiv:2612.47375v1](https://arxiv.org/abs/2612.47375v1). No central-regime or median resolution claimed. Internally independently audited; external refereeing and priority pending.
