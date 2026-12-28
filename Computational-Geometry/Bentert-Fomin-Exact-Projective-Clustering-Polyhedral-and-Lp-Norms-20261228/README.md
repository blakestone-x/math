# Exact projective clustering beyond Euclidean geometry

Scoped answers to [Bentert et al. STACS 2026 §6](https://doi.org/10.4230/LIPIcs.STACS.2026.13) (and final DCG) asking for exact XP algorithms under non-Euclidean ℓp distances. Rational input, nonnegative rational weights, exact algebraic optimum and attaining algebraic witness:

- Any explicitly given centrally symmetric rational polyhedral norm (including ℓ1 and ℓ∞), every flat dimension, integer aggregation exponent q≥1. For fixed q, XP in dimension d and number k of flats. Key: parametric LP active bases give a common finite denominator catalogue independent of the data points.
- Hyperplanes under every rational p≥1 (including p=∞), integer aggregation q≥1, normalized dual normals avoid one extra radical per point.
- Point centers under each integer p≥1 and loss power q divisible by p, including conventional p-powered loss.

The source's sign-cell method, LP basis/Cramer formulas, Hölder duality and Basu–Pollack–Roy real algebraic methods are prior. This is a precise extension, not the full arbitrary nonpolyhedral intermediate-dimensional question or an FPT runtime. [Polyhedral proof](Polyhedral-Norms.md) · [Additional nonpolyhedral slices](Hyperplanes-and-Point-Centers.md) · [Prior audit](Audit-Prior.md) · [Director audit](Audit-Director.md). Two independent internal mathematical/source audits passed; direct WRS/Diderot searches had no exact matching theorem; historical priority provisional, no external peer review or Lean claim.
