# All probabilistic frame duals: convex-order characterization and exact Wasserstein projection

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Answers the characterization of all finite-dimensional transport duals raised by Chen–King–Shonkwiler: convex-order upward closure of deterministic pushforward duals, plus an equivalent ordinary-Wasserstein support inequality. The nearest dual to any finite-second-moment probability admits a finite-dimensional cross-moment projection formula and explicit repair; all minimizers characterized, uniqueness for absolutely continuous input, a discrete continuum of nonunique minimizers. W₂ closure is not weak closure. Prior Wickman–Okoudjou arXiv:1609.05998 Definition 1/Theorem 2 and Lemma 8 (pushforward and gluing), Chen–Schmoll Proposition 5.8 converse, Prop5.10 convexity and their scalar point-mass cases are credited. No extreme-point or infinite-dimensional classification claimed.

- [PDF manuscript](paper.pdf) · [exact LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md) · [audit 2](AUDIT-2.md)

Verify integrity with `sha256sum -c SHA256SUMS`. No external acceptance claimed.

PDF source `paper-layout.tex` adds geometry, line-breaking and explicit prior credit only; no proof changes. Compile twice with `pdflatex -jobname=paper paper-layout.tex`.
