# McRedmond–Wade Remark 1.12(ii): exact diameter correction

For a finite-second-moment random walk in any finite dimension with nonzero drift μe, the diameter, after its actual longitudinal endpoint projection is subtracted, converges in law to two independent all-time descending depths of the longitudinal walk plus the transverse Gaussian squared norm divided by 2μ. The endpoint-depth variables are independent of the full Gaussian vector. McRedmond–Wade's planar chi-square formula (6) holds precisely when the longitudinal increment is nonnegative almost surely. This explains why their simulations supported it in some cases and not others.

The exact mean is E D_n = μn + 2 E A + E||Y||²/(2μ) + o(1), with A the all-time descending depth and Y the centered transverse increment. The order-one law and mean are the contribution; the leading √n CLT and bounded mean remainder were established previously. No higher-moment convergence of the correction is claimed under only a second moment. The manuscript passed two independent internal AI mathematical reviews, not external peer review or Lean certification.

- [PDF](paper.pdf) and [TeX source](paper.tex)
- [Prior art](PRIOR-ART.md), [Audit 1](AUDIT-1.md), [Audit 2](AUDIT-2.md), [Checksums](SHA256SUMS)
- Related earlier result: [Conjecture 1.13 heavy-tail perimeter counterexample and exact equivalent](https://github.com/blakestone-x/math/tree/bf2e0c178d121b1f6b39ce4fec58376fd034c9b7/Probability/McRedmond-Wade-Conjecture1-13-Heavy-Tail-Perimeter-Variance-1001).

Reproduce the PDF using pdflatex twice on paper.tex in a normal TeX installation; verify files with sha256sum -c SHA256SUMS.
