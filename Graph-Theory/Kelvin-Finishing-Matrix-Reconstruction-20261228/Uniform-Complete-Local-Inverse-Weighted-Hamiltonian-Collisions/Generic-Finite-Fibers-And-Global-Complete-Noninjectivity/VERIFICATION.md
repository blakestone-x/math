# Verification

- The exact original problem is Weiss's MathOverflow 519774, asking about simple unweighted graphs. The classical uniform cycle/complete collision and characterization are Lovász–Winkler (1993). The local complete-support inverse theorem is credited through the preceding companion. Standard semialgebraic dimension and finite-cell facts are credited to Bochnak–Coste–Roy and Coste.
- Two separate analytical checks independently verified the generic finite-fiber arguments, full-support and restricted reversible dimension scopes, open two-branch global noninjectivity, minimum-entry separation under relabelings, invariant relative branch dimensions, all-order symmetric collisions, and reversible circulant cross-support construction.
- The four-state rational witness is proved directly by two-state absorbing equations and inclusion-exclusion. It does not rely on either local inverse or numerical approximation.
- No unweighted collision, global injectivity, arbitrary nonreversible competitor exclusion for generic reversible data, or open symmetric overlap in the full reversible manifold is claimed.
- Analytical proof; no external referee acceptance or proof-assistant formalization asserted.

The independent four-state diagnostic used exact Fraction arithmetic and a visited-subset recursion, not the two-state formula derivation. It checked 600 parameter cases (all denominator bounds ≤50, including unreduced duplicates), the formula and involution pairs. All passed; runnable source is `checker.py`. The analytical fiber classification was independently checked as well.
Root final PDF compiled twice, five pages visually checked, SHA256 `8eba309ec6de7e957174328a394082221997487e11d396b3ef743abb4974e088`. Root replayed `checker.py`: PASS 600 rational cases; both example rows exactly (0,23/70,12/35,23/70).
