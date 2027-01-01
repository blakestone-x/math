# Exact analytic increasing-chord curves with exponential length

[Source manuscript](https://github.com/blakestone-x/math/blob/db3be27c50234e2e1914ca9b2dc1144528b5ed77/Geometry/BinmoreLarmanMcMullen-DumitrescuLangi-IncreasingChords-ExponentialDimensionLowerBound-NegativePolynomialQuestion-20270101/paper.pdf) answers the explicit polynomial dimension-bound question in Dumitrescu–Lángi, [arXiv:2509.01580v1, Section 5 Question 1](https://arxiv.org/html/2509.01580v1#S5).

## Exact checked scope

For every natural number m, `HelixChord.exact_helix m` proves the actual explicit family with c=3,R=200:

* Euclidean coordinates indexed by Unit ⊕ (Fin m × Bool), exactly 2m+1 coordinates; the metric is the Euclidean L2 metric, not the product maximum metric.
* `gamma m` is a topological embedding, real-analytic at every real parameter; the first coordinate is the parameter and every circular block resets at t=1.
* Endpoint distance exactly 1; derivative norm exactly 2^m at every real t.
* The actual metric variation `eVariationOn (gamma m) (Set.Icc 0 1)` equals `ENNReal.ofReal (2^m)`. This is the curve length via supremum over all finite monotone partitions of the closed interval, not a speed-only proxy. The upper bound uses the exact Lipschitz constant from the derivative. The lower bound uses the uniform meshes, the exact translation-invariance of chords, and their limit from the actual vector derivative.
* For arbitrary real ordered parameters t1≤t2≤t3≤t4, the exact four-point increasing-chord inequality holds. Strict inequality is separately proved whenever the inner parameter interval is strictly shorter.
* `HelixChord.no_polynomial_bound C hC k` proves directly that for every C>0 and natural k some m≥1 has C(2m+1)^k < 2^m. Thus the displayed family already rules out every polynomial dimension bound on length divided by endpoint distance.

The frequency weights are the manuscript's W_j=3·4^(j−1), ω_j=2π·200^j for j starting at 1. The Lean expression uses j starting at 0. The formal proof of the finite sinc sum uses an alternate geometric induction instead of explicitly splitting at the frequency cutoff. With the same elementary bounds sinc(x)≥5/6 for 0<x≤1 and sinc(x)≥−1/4 for x>0, this induction proves the slightly stronger uniform derivative multiplier lower bound 37/196, versus the manuscript's sufficient 13/588. All trigonometric inequalities and finite geometric sum estimates are included in the kernel-checked source.

The formal family covers all odd dimensions 2m+1 and directly disproves the polynomial-bound question. The elementary zero-padding extension to even dimensions, the sharper arbitrary-c theorem approaching the reciprocal sinc minimum, and rational polygonal approximation stability are not formalized here.

## Reproducibility

Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with dependencies built. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. Six ordered modules compile into a fresh temporary directory; a separate Check.lean imports the final module and reprints all 51 named declaration axiom reports and both literal headline theorem types. The script checks the exact source manifest, requires byte-identical direct-source and fresh-import reports, and rejects warnings/errors and nonstandard axioms. The preliminary direct kernel check of the declaration bodies passed all 51 named reports, standard axioms only.
