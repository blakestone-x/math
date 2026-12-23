# Critical Galton–Watson trees: answers to height/width scale questions

**Status:** independently internally audited (PASS), not externally peer-reviewed or Lean-certified. Novelty remains provisional.

The source is [Addario-Berry, Donderwinkel and Kortchemski (2025), Section 6](https://ahl.centre-mersenne.org/item/10.5802/ahl.231.pdf). Their Theorem 1.3 is an essential prior result; this paper gives explicit tail constructions and inverse-scale obstructions.

- Question 1: affirmative, along the entire sequence. For every prescribed divergent function f(n), a local Cauchy critical offspring law has conditioned height o_P(f(n) log n) and width ω_P(n/f(n)).
- Question 4: negative, even for increasing slowly varying targets. A necessary monotonicity property of the normalized height scale prohibits certain targets.
- Question 2: positive realization of height scales log n g(log n) for g regularly varying of strictly positive index. This is not a complete characterization.
- Question 3: credited to Donderwinkel and Khanfir (2026); not claimed here.

[Proof PDF](Critical-Tree-Height-Width.pdf) · [LaTeX](Critical-Tree-Height-Width.tex) · [Internal audit](AUDIT.md)

Reproduce the typeset manuscript with pdflatex Critical-Tree-Height-Width.tex. No computational certificate is needed; the proof is analytical.


**Stronger companion:** [Full inverse convex characterization for local Cauchy height scales](../AHL-Critical-Cauchy-Height-Inverse-Convex-Characterization-0441/README.md). This extends the earlier Q4 counterexample to an exact iff characterization in the specified class.
