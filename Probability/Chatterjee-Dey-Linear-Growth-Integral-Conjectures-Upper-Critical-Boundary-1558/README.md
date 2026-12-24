# Chatterjee–Dey linear growth integral criteria and critical upper bound

**Status:** Proposed proofs, independently cold-audited internally; not a human peer-review acceptance or Lean verification. Novelty remains provisional.

The original Chatterjee–Dey paper, [arXiv:1309.5757](https://arxiv.org/abs/1309.5757), Section 1.6 after Theorem 1.7, states separate conjectural sufficient and necessary integrals for positive linear growth in the radial exponential-edge model.

The manuscript establishes both implications for all dimensions, and extends them to iid finite-mean edge multipliers with comparable lower-tail power exponent θ:

- A finite sufficient integral guarantees an almost-sure uniform positive linear lower bound and a nondegenerate directional norm.
- Divergence of the proposed necessary integral forces every directional time constant to vanish, quantitatively in expectation.
- At the pure power critical boundary α=1+2d/θ, mean passage time is O(n/(log n)^(1/θ)). This gives the upper half of the original exponential critical logarithmic question in dimensions d≥2.
- In dimension one the two integrals are equivalent for all radial kernels considered. The pure-power one-dimensional criterion and critical order previously established by Zixuan He are explicitly credited.
- Under an exponential moment for the multiplier, the directional limit is uniform. The two integral conditions need not coincide in higher dimensions; no converse beyond the stated implications or matching critical lower bound in d≥2 is claimed.

[Paper (PDF)](paper.pdf) | [LaTeX source](paper.tex) | [Prior-art scope](PRIOR-ART.md) | [Audit 1](AUDIT-1.md) | [Audit 2](AUDIT-2.md) | [Checksums](SHA256SUMS)
