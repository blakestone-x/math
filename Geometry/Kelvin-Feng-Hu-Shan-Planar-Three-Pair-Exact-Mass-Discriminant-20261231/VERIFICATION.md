# Verification

## Independent reviews

Two nonauthor mathematical reviews passed both the exact fixed-exponent mass discriminant and the near-zero triangle threshold. The reviews independently checked:

- The source's six-facet support parameterization, positive scale elimination, orientation and total degree transfer.
- Shape-map properness at both nonvertex boundary points and all three vertices.
- Injectivity of the source's compact strictly convex nonnegative-determinant region; the Jordan separator and uniqueness of a nonnegative solution.
- The ordinary boundary fold local degree zero; all exceptional rank-one singularities precisely the three stated points.
- The nonzero cubic coefficient and opposite sign to the regular derivative at the exceptional critical points, the resulting local degree minus one, and the ordinary cusp nondegeneracy conditions.
- Finite fibers and exact degree counts, including at the exceptional points.
- Strict triangle mass existence at exponent zero by an explicit interior shape, persistence by the implicit function theorem, exclusion of strict imbalance, and a separate logarithmic argument excluding the mass equality case.

The independent symbolic audit actually executed seven SymPy identities: the regular derivative, second and third derivatives, cubic coefficient, its signed product with the regular derivative, the source determinant identity, and the cusp boundary identity. All passed.

## Exact rational diagnostic

The supplementary checker `cusp_coefficient_checker.js` recomputes the derivatives and cubic coefficient by exact BigInt rational arithmetic, comparing against the simplified closed form and checking its negative product with the regular derivative. Run:

```sh
node cusp_coefficient_checker.js
```

Actual V8 output:

```json
{"kchecks":1540,"status":"PASS"}
```

These are parameter checks, not a finite-sample proof of the real-variable theorem. The manuscript gives the analytic identity and exact sign for every positive real parameter other than one.

## Prior and scope

Primary: Feng, Hu and Shan, [arXiv:2612.49016v1](https://arxiv.org/abs/2612.49016), direct [HTML](https://arxiv.org/html/2612.49016v1). Their Theorem 7.2, equations (7.3)-(7.4), source degree formula and injectivity proof are credited. The source already proves the general two-to-four bound, the exact exponent minus-one count, and the two-fold behavior under near-equal mass hypotheses. The new statements are the complete fixed-exponent arbitrary-mass discriminant and exceptional-point local degrees, and the exact near-zero all-mass threshold.

Related earlier work includes Stancu on the planar logarithmic Minkowski problem, Böröczky–Lutwak–Yang–Zhang's logarithmic Minkowski theorem (JAMS 2013, pp. 831–852), and Cheng–Xia–Yuan's 2024 numerical saddle-node discussion for a planar equation. None is counted as a new result here. Focused recent and older searches for this specific three-pair discriminant and cusp classifications, including current proof registries, found no equivalent earlier theorem in the inspected sources. This is provisional, not exhaustive priority certification. No general variable-exponent branch count, additional support, higher dimension, Lean formalization or external peer review is asserted.
