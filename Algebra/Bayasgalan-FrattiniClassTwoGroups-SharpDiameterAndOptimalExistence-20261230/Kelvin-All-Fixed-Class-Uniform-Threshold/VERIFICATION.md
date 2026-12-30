# Verification record

## Exact scope

For fixed p and c, all finite p-groups with Frattini class at most c satisfy the manuscript's universal iterated-logarithm diameter bound. The exact asymptotic criterion d(G)/log|G| → 0 is necessary and sufficient for worst-generating-set sublogarithmic diameter. The companion extends the criterion to finite nilpotent groups with fixed bounds on nilpotency class and exponent.

No claim is made about sharpness of the particular iterated-logarithm quantitative rate for higher classes.

## Analytical review

Two independent internal mathematical reconstructions passed the entire theorem and corollary. The review independently checked:

- Strong-central filtration indices, elementary-abelian layers, bilinear graded brackets, and the distinction between power linearity modulo the next layer and the p=2 degree-one square map modulo the commutator span.
- Uniform bounded-length representatives of a basis in each layer, including the actual power and bracket generating families.
- The preceding class-two rectangular bilinear lemma as published, not just its statement for alternating forms.
- Greedy high-prefix/low-suffix rank reduction; the 2T-vector spanning dictionary with a small expected exceptional rank mass; exact backward residual subtraction and regrouping in the graded quotient, with all deeper-layer errors corrected later.
- The layer induction, the large- and small-rank cases, uniform constants over generating sets, the Burnside basis theorem, and the quotient lower bound.
- The nilpotent corollary: Frattini class at most ec for a Sylow p-group of exponent dividing p^e and nilpotency class at most c, and exact CRT isolation of lifted words in Sylow factors.

The proof is analytical. Random dictionaries are used for deterministic existence, not to claim a runtime or approximate numerical result.

## Reproducible finite algebra diagnostic

```sh
python3 checker.py
```

The diagnostic literally constructs five unitriangular groups over F₂ and F₃, with orders 8, 64, 1024, 27, 729, computes their lower exponent-p central series from exact powers and normal commutator closures, and checks the following:

- 9 layer basis reconstructions, choosing 14 basis representatives.
- 8,400 strong-central relation samples.
- 1,800 power-lift checks and 800 linear higher-power checks.
- 3,600 bilinear bracket checks and 1,000 degree-one power-modulo-bracket checks.

All pass using exact modular matrix arithmetic. These checks corroborate the filtration conventions and basis/power/commutator formulas only; they do not test or establish the asymptotic diameter estimate, dictionary existence theorem, or external priority.

SHA-256 of the actually tested checker: `f9cbb20af3fe95c33d14f6eeb23fa3c6ad9f5963ef37027af38aa3b1205562ea`.

The final manuscript compiled twice to five pages, without unresolved references or overfull-box warnings, and was visually inspected.

## Sources and overlap

- [Bayasgalan, arXiv:2612.47020v1](https://arxiv.org/html/2612.47020v1), class-two diameter and density question.
- [Suciu, arXiv:2107.05148](https://arxiv.org/abs/2107.05148), Section 5.3, Stallings' mod-p lower central series as an N-series and associated graded bracket/power operations.
- [Immutable canonical class-two full threshold](https://github.com/blakestone-x/math/tree/0c980854402f0492bbe5cc580eb2970cf56f911a/Algebra/Bayasgalan-FrattiniClassTwoGroups-SharpDiameterAndOptimalExistence-20261230/Kelvin-Full-Uniform-Threshold) and [earlier higher-class companion](https://github.com/blakestone-x/math/tree/0c980854402f0492bbe5cc580eb2970cf56f911a/Algebra/Bayasgalan-FrattiniClassTwoGroups-SharpDiameterAndOptimalExistence-20261230/Kelvin-Higher-Class-Diameter) were directly read. Their exact scopes and reusable ingredients are credited.
- Prior-art searches across the preceding 90 days and older group-diameter literature did not identify the same uniform fixed-class rank/order separation theorem. Random Cayley graph results and general polylogarithmic diameter bounds are distinct; historical priority remains provisional.
