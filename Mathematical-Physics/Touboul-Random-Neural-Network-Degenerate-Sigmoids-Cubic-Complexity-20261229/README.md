# Critical equilibrium complexity for higher-order degenerate sigmoids

**Status:** Complete proof of the scoped finite higher-odd-order theorem; two independent internal mathematical audits. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

Touboul arXiv:2612.43803v1 explicitly leaves higher-order activations outside its quadratic/cubic cases. For a bounded Lipschitz sigmoid satisfying the source assumptions and with first nonlinear term −a y^(2k+1), a>0, all finite k≥1, the large-network annealed equilibrium complexity remains cubic in ε=σ−1 near the critical transition. The leading coefficient is 16 k² E[Z^(4k)]/(27 E[Z^(2k+2)]²). The equilibrium shell scales as ε^(1/k), and the manuscript gives the exact shell profile. Under the source's global derivative bound |S'|≤1 the scoped statement is global; otherwise local.

The source variational Kac–Rice/Gaussian determinant and dual machinery and earlier tanh/cubic complexity results are prior. k=1 is a recovery of the source result; k≥2 is the explicitly uncovered finite-order subclass addressed here. No unrestricted infinitely flat or all degenerate activation theorem, quenched count, training performance, stability or experimental AI result.

Current primary, historical/24-month/90-day equivalent-term, own and live WRS checks on December 29, 2026 found no matching finite higher-odd-order theorem. Priority provisional.

Compile twice using pdfLaTeX. Source SHA-256 8c91795f87ac0415dcf300b0789933c8655de35363c7dd7fb5736025951daf22; PDF SHA-256 d7eb0824cd5bc548f9a885d01805174eae3dde5fa48da845100d29f17cdb5741. Five pages individually visually inspected.

**Extension:** [general Gaussian moment scales, fractional slow variation and even-leading noninteger exponents](General-Gaussian-Moment-Scales/README.md).

**Further degenerate branch:** [generic Δ=0 three-halves transition and Lean coefficient/profile verification](Delta-Zero-Three-Halves/README.md).

**Infinitely flat activations:** [explicit global contraction examples exhibiting continuum exponents between 2 and 3 and refined log-shell law](Infinitely-Flat-Continuum/README.md).

**Complete finite-order / fractional extension:** [every local pure-power exponent (1,2), finite-order tuning and Lean scalar core](Integer-Fractional-Cancellation-Hierarchy/README.md). Combined explicit examples span polynomial exponents (1,3], with log correction above two and local versus global scope as stated.
