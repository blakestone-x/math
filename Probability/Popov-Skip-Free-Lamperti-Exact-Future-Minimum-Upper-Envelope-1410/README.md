# Sharp future-minimum upper envelopes for slightly transient skip-free Lamperti processes

Blake Stone, December 23, 2026.

[Paper (PDF)](paper.pdf) · [LaTeX source](paper.tex)

The manuscript transfers the exact diffusion upper envelopes of Popov (arXiv:2612.36770v1, listed December 23, 2026) to his discrete drift regime (D) for adapted integer-valued skip-free processes with increments -1, 0, 1.

- First logarithmic regime: exact future-minimum limsup constant sqrt(2) in the intrinsic movement clock, and sqrt(2 sigma^2) in physical time if the Cesaro average of conditional movement variances converges to sigma^2. In particular the same exact constant sqrt(2) holds throughout the source's nonholding nearest-neighbor class.
- Every higher logarithmic regime: the sharp continuous gap integral test extends to physical discrete time, even with arbitrary adapted holding and no movement-variance limit.

The proof sandwiches the movement chain between two integer skeletons of slightly perturbed source diffusions, establishes their clocks, and verifies stability under bounded spatial discrepancies and time change. Arbitrary bounded jumps are not included. The source's original continuous results and its previously handled planar conditioned walk are credited.

Two independent internal cold mathematical audits passed the exact source; not peer-reviewed or formally Lean-verified. See [prior-work assessment](PRIOR-ART.md), [audit 1](AUDIT-1.md), and [audit 2](AUDIT-2.md). Verify file integrity with sha256sum -c SHA256SUMS. The supplied PDF was compiled with pdflatex and all seven pages visually checked.