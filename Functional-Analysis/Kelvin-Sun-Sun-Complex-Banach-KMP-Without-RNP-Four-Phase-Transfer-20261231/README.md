# A complex extension of the Sun–Sun KMP/RNP construction

**Source-relative research, not externally accepted.** The underlying real construction is proposed in Longfa Sun and Yinghua Sun, [*Banach space with KMP but without RNP*, arXiv:2612.46936v1](https://arxiv.org/abs/2612.46936v1), posted December 29, 2026 and explicitly marked **Work in progress**. The extension here uses that source's ordered-forest machinery. Its underlying real theorem and the complex extension have not been externally refereed. No priority claim is made.

## Precise result

With the modifications proved in the manuscript, the source construction produces a separable complex Banach space with separable complex dual whose underlying real Banach space has the Krein–Milman property but not the Radon–Nikodým property.

The Krein–Milman property here means that every nonempty, norm-closed, bounded **real convex** subset equals the norm-closed real convex hull of its extreme points. It is not the analytic variant of KMP.

The nontrivial transfer is not obtained by assuming arbitrary complexification preserves KMP. Instead the proof uses:

- all complex rational disk masks and countable real-algebraic auxiliary envelopes;
- four-phase alignment in convex sectors, avoiding false exact-sign identities;
- a finite-cell variation comparison with a continuous real-part objective;
- a nonnegative phase deficit, uniform forest cost estimate, and simultaneous finite phase-mask inequalities;
- complex band projections, radial truncation of unbounded RN densities, and positive-measure decomposition of complex kernels.

The original ordered rank construction, record isolation, interpolation, barycenter decomposition, and forest iteration are attributed to Sun and Sun. Classical DFJP interpolation and Schachermayer's adjacent square-isomorphism result are cited explicitly.

## Files

- `paper.tex` — source-relative analytical proof with exact adaptations and source references.
- `paper.pdf` — compiled manuscript (publication build).
- `VERIFICATION.md` — review scope and limitations.

Build: run `pdflatex paper.tex` twice, using a conventional LaTeX distribution.

This is not a proof assistant formalization or an independent new proof of the complete real construction. It makes no assertion about arbitrary complexifications, the source Appendix A, analytic KMP, or external acceptance. External mathematical scrutiny remains necessary.

