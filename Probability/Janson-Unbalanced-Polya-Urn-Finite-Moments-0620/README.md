# Unbalanced Pólya urns: finite-order moment convergence under a positive dominant left eigenvector

**Status:** separate claim-first and full internal mathematical audits of both proofs passed. External review and priority confirmation are pending. This is a broad affirmative class for Janson's 2025 Problem 1.1, not an unrestricted solution (the unrestricted statement has known counterexamples).

- **[Primary paper (PDF)](paper.pdf)** · [LaTeX source](paper.tex) · [Independent audit](AUDIT.md)
- [Companion paper: all-moments alternate proof (PDF)](all-moments-companion.pdf) · [source](all-moments-companion.tex) · [independent audit](AUDIT-all-moments-companion.md)
- [Prior-art comparison](PRIOR-ART.md) · [File integrity checks](SHA256SUMS)
- Primary question: [Janson, Moments of Balanced Pólya Urns, Problem 1.1](https://doi.org/10.1007/s10959-025-01447-4), Theorems 3.1–3.3 and Appendix A.

## What is proved

Fix any real moment order `p ≥ 2`. Consider a finite-color, infinite-run tenable urn with positive activities, fixed nonzero starting composition, and signed, possibly unbounded replacements having finite moments of order `p`. Assume its intensity has a simple strictly dominant real eigenvalue `b > 0`, a **strictly positive left eigenvector**, and a nonnegative right eigenvector. This includes all irreducible supercritical Metzler intensities, without balance or even balance in expectation.

Its nonleading spectral projections and centered composition obey the same upper-order moment rates as in balanced urns:

- small: `sqrt(n)`;
- critical: `sqrt(n) (1+log n)^(ν+1/2)`;
- large: `n^β (1+log n)^ν`, where `β` is the real-part eigenvalue ratio and `ν` the maximal Jordan nilpotent degree.

The primary paper proves **uniform integrability at order p**, requiring no `p + ε` moments. It follows that small/critical normal limits hold with every ordinary or absolute moment through order `p` (including the endpoint), and large spectral Jordan-normalized vectors converge both almost surely and in `L^p`. Centering by deterministic `n b v` or the expectation gives the same stated rates and normal limits. The companion derives the all-orders version by a distinct deterministic product bootstrap and gives the corresponding global large-mode expansion.

## Why it matters

An unbalanced triangular urn can spend an exceptional but consequential long initial run in a slow color. Typical histories may have a normal limit, yet those rare runs can dominate variance and invalidate moment convergence. This obstruction was demonstrated by a recent counterexample and explicitly left the irreducible regime separate.

A strictly positive dominant left eigenvector supplies a new mass coordinate that grows at a uniformly positive conditional rate even when the sampling activity is unbalanced. Tenability also bounds negative additions for every drawable type. Together these facts give an exponential lower-mass tail without requiring bounded positive replacements. Direct normalization by that mass, a slowly growing Lyapunov weight, and a truncated martingale argument give the exact endpoint moment control.

## Scope and prior work

The unrestricted Problem 1.1 is already negative, including He's bounded triangular counterexample. Desmarais (2026) proves estimates under balance in expectation; this theorem does not require that structural hypothesis. Classical distributional normal limits are prior and are not claimed as a blanket new discovery. The new result is endpoint discrete-time moment convergence at the balanced-urn rates in the positive-left-dominant class.

No universal theorem for all reducible urns, no finite-time extinction conditioned away afterward, no zero-activity cases, and no universal matching lower bounds. Degenerate limits are allowed. No external peer review or Lean verification is claimed.

Build either source with `pdflatex` twice using standard LaTeX packages `geometry`, `amsmath`, `amssymb`, `amsthm`.
