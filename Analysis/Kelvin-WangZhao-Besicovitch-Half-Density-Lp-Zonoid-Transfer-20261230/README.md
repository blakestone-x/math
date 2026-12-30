# Besicovitch's half-density criterion beyond Hilbert spaces

**Status:** independently internally audited transfer of Wang–Zhao's December 29, 2026 preprint; no external referee acceptance or Lean certification.

The theorem: if a real Banach space embeds linearly isometrically into (L^p), (1<p\le2), or is finite-dimensional and isometrically embeds into (L^1), then every Borel set of finite one-dimensional Hausdorff measure whose lower density is strictly greater than one half almost everywhere is countably one-rectifiable.

In particular this covers every real normed plane, infinite-dimensional real (L^p) for (1<p\le2), and finite-dimensional ℓ1. It replaces the Gaussian width input in [Wang–Zhao, arXiv:2612.46731v1](https://arxiv.org/abs/2612.46731) with an exact first-moment scalar width and moment chaining; deterministic widths handle finite-dimensional zonoid norms.

**Attribution:** Wang–Zhao already proved the Hilbert and Euclidean-plane theorem. We rely on their scalar merging lemma and subsequent metric proof, explicitly mapping all dependencies. The stable-law and zonoid representations are classical. We make no claim for infinite-dimensional (L^1), (p>2), arbitrary Banach spaces, or sharpness separately in every newly covered space. Priority is provisional.

See `manuscript.tex` for the complete transfer proof and `VERIFICATION.md` for the independent audits.

[Compiled manuscript](manuscript.pdf).
