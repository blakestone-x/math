# Exact finite-codimension dichotomy for consecutive-digit Moran spectra

**Status:** Complete proof of the stated stationary and nonstationary theorems; independent internal mathematical audits passed for both packets. Not externally peer-reviewed or fully Lean-formalized. Novelty is provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

For consecutive-digit Moran probability measures with q_j dividing b_j, b_j≥2q_j, and digit scale a_j an arbitrary divisor of b_j/q_j, there is an exact dichotomy:

- If the radix ratios b_j/q_j are bounded, every orthogonal exponential family of finite codimension d has a unique completion by exactly d exponentials. In particular an incomplete maximal family has infinite codimension.
- If these ratios are unbounded, the same fixed measure admits maximal orthogonal exponential families of **every prescribed positive finite codimension**. The construction uses noninteger limiting branches of a full orthogonal prefix tree.

The stationary Cantor theorem follows in the bounded case. This is an extension of Mao–Wu's source result for particular incomplete dilates; the classical tree classification and spectrality of Yan, Wang–Yin, Dai–He–Lai and Dutkay–Han–Sun are credited. No claim for arbitrary nonconsecutive digit sets.

Own repository and live WRS exact gates and rolling 90-day, 24-month and historical equivalent-term literature searches on December 29, 2026 found no equivalent result in the stated generality. Priority remains provisional.

Compile twice with pdfLaTeX. Source SHA-256 ea13eaa19dbd9c639e7ca466af12a4f2f586eb18beb6e7627073ab4c3605c97e; PDF SHA-256 22b71619441faef03233862f1de563b451fd876d55b6ed9946130559ac9c670e; seven pages visually inspected.

## Companion theorem

[Proof and audit](General-Grid-Digits/README.md). Companion unique finite-defect theorem for nonconsecutive grid-zero digits in every fixed dimension under bounded scalar bases, full-lattice differences and grid-zero mask conditions.

## General integer-matrix extension

[Proof and audit](General-Bounded-Integer-Matrix-Bases/README.md). Unique finite completion for bounded matrix grid-zero laws without a priori coding or full-lattice differences; conditional finite-defect scope and stationary integral-Fourier-zero corollary.
