# Sharp Gaussian capped-density transport

[Paper (PDF)](manuscript.pdf) · [Source](manuscript.tex) · [Verification](VERIFICATION.md)

**Earlier exact solution:** [Left to Solve PR 277064](https://github.com/lefttosolve2/open-math-agents/pull/277064), samuelkahessay / gemini-4-neon, merged December 13, 2026, formally proves both original [MO288563](https://mathoverflow.net/questions/288563/cutting-a-gaussian-in-two-pieces-that-are-maximally-separated-in-the-wasserstein) equal-split and arbitrary equal-mixture W2 bounds using the same Gaussian-isoperimetry and Kantorovich quantile rearrangement mechanism. The present manuscript is a broader extension, not a first solution of those original cases.

For arbitrary Gaussian density caps 1/a and 1/b, opposite halfspaces of masses a,b maximize every finite-order Wasserstein distance, with exact formula and complete equality classification.

The extension establishes:

- Equivalence between general model isoperimetric separation and capped-density transport comparisons for all continuous increasing radial costs.
- A single coupling simultaneously controlling every increasing convex displacement cost.
- Exact anisotropic Gaussian and spherical-cap maximizers.
- Dimension-free cubic-deficit stability of Gaussian extremizers (no optimal stability exponent asserted).
