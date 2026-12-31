# Local-global size of ideals and completion invariance

**Source questions:** Zhan Jiang, [Size and quasilength](https://arxiv.org/abs/2612.47833), v1, December 30, 2026, Question 4.1(2) and (3).

This paper proves:
- The size of any finitely generated ideal in any commutative ring of finite positive characteristic equals the largest of its maximal-localization sizes. No Noetherian hypothesis is needed. The local size function is upper semicontinuous, and the maximum is attained.
- In arbitrary characteristic, the same maximum principle holds for every semilocal ring.
- In prime characteristic, the size exponent is an actual log-growth limit, with explicit lower bounds at the critical exponent (ordinary-power and generator-power constants are distinguished).
- Localization at **every** maximal ideal does not preserve size, even in a smooth affine domain at maxima containing the ideal.
- Excellent henselian local rings preserve every individual quasilength under completion, in arbitrary characteristic. Excellent local splinter domains of prime characteristic preserve size under completion, including excellent regular local rings of prime characteristic.

The remaining cases of the broad localization and completion questions are not claimed. Integrality of size and the polynomial-presentation question remain untouched.

**Verification:** Two independent internal analytic reviews passed after correction of an explicit ordinary-power lower-bound constant. The primary proof uses the Hochster–Huneke Frobenius and finite split-extension mechanisms, Artin–Popescu approximation, and finite Galois normalization. No computational proof, Lean proof, external peer review, or established priority is claimed.

**Files:** [paper.tex](paper.tex), [paper.pdf](paper.pdf), [VERIFICATION.md](VERIFICATION.md).

Build with standard pdfLaTeX twice. Source paper, exact earlier results and provisional overlap status are documented in the paper.

