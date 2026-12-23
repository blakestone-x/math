# AKMV Remark 1.4: joint stable envelope-length limit

Solves the complete stable-index (1,2) regime B of the joint convex-minorant and concave-majorant length problem stated in Alsmeyer–Kabluchko–Marynych–Vysotsky (2020), Remark 1.4. Under the original centered regularly varying tail and tail-balance hypotheses, the two jointly normalized length excesses converge to half the squared-slope integrals of the lower and upper envelopes of the *same* limiting stable Lévy path. The pair converges jointly with the underlying rescaled walk, and the sum gives the corresponding whole-perimeter limit. No independence assumption is imposed on the limiting energies.

The earlier marginal Poisson–Dirichlet laws and the stick-breaking representation of Lévy minorants are prior. The proof uses local continuity of bounded slope integrals and matches the exact marginal limiting laws to remove clipping, identifying the joint dependence. No new moment convergence, index-one result, or finite-variance regime-A claim in this packet. Two independent internal AI mathematical audits passed; not external peer review or formal verification.

- [PDF paper](paper.pdf), [LaTeX source](paper.tex)
- [Prior art](PRIOR-ART.md), [Audit 1](AUDIT-1.md), [Audit 2](AUDIT-2.md), [Checksums](SHA256SUMS)

Reproduction: use pdflatex twice on paper.tex and sha256sum -c SHA256SUMS for integrity.
