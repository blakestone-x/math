# AKMV Remark 1.4: full finite-variance joint envelope CLT and perimeter variance

For every iid centered vertical increment law with finite positive variance, the convex-minorant and concave-majorant lengths of the graph walk satisfy a joint bivariate Gaussian limit, with exactly the original AKMV truncated-variance centering and √log n normalization. The covariance matrix is the integral over logarithmic-time lag of the covariances of coupled drifted Brownian suprema, using the same Brownian path for both signs. The marginal coefficient 3σ⁴/4 agrees with AKMV's existing theorem; the joint covariance and nondegenerate full-perimeter CLT are the contribution. No stronger moment than the second is imposed for the distributional limit.

Under the additional finite absolute third moment, the actual covariance matrices divided by log n converge to the Gaussian limit covariance. The full perimeter variance is asymptotic to κ₁ σ⁴ log n for an explicitly defined finite positive universal Brownian integral κ₁. Thus the strengthened, finite-third-moment form of McRedmond–Wade's logarithmic variance conjecture holds; the original finite-second-moment formulation is false by the earlier [heavy-tail counterexample and equivalent](https://github.com/blakestone-x/math/tree/bf2e0c178d121b1f6b39ce4fec58376fd034c9b7/Probability/McRedmond-Wade-Conjecture1-13-Heavy-Tail-Perimeter-Variance-1001). No claim that κ₁ has been evaluated in elementary closed form, and no variance equivalent under only a second moment.

The proof covers AKMV Remark 1.4 regime A in full. The separate stable-index (1,2) companion covers regime B in full, while their regime C was already answered in their own paper. [Stable B companion](../AKMV-Remark1-4-Stable-Envelope-Joint-Energy-Limit-1008).

- [PDF paper](paper.pdf), [TeX source](paper.tex)
- [Prior art](PRIOR-ART.md), [Audit 1](AUDIT-1.md), [Audit 2](AUDIT-2.md), [Checksums](SHA256SUMS)

Two independent internal AI mathematical reviews passed; not external peer review or Lean verification. Reproduction: pdflatex twice on paper.tex; sha256sum -c SHA256SUMS.
