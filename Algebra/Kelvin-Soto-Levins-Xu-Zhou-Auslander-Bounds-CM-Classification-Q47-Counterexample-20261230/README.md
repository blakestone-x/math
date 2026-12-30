# Module and complex Auslander bounds: Cohen–Macaulay equality and failure of simultaneous finiteness

This paper addresses Question 4.7 of Andrew J. Soto Levins, [The Auslander bound for complexes](https://arxiv.org/abs/2402.06130v2), Archiv der Mathematik 126 (2026), 29–39.

## Results
1. **Universal equality exactly characterizes commutative Noetherian Cohen–Macaulay rings**, including nonlocal rings without a dualizing module. For every bounded finite complex, finite-length module targets already suffice to compute its complex Auslander bound.
2. **Exact parameter reduction:** quotienting a local ring by an arbitrary regular sequence preserves the entire finite normalized Ext-degree spectrum using the derived first-argument reduction. In the Cohen–Macaulay case any regular system of parameters gives the module-target reduction.
3. **Exact syzygy formula:** for bounded nonzero finite complexes over CM rings, the Auslander bound equals the lowest-cohomology shift plus the module bound of the corresponding syzygy. Also, exact equality holds for any module over a commutative Noetherian ring when Ext to the ring itself eventually vanishes.
4. **Counterexample to simultaneous finiteness:** a fixed finite-length module over a one-dimensional complete commutative local Q-algebra has module bound `-infinity` and complex bound `+infinity`. The source uses the convention `b<+infinity` and explicitly treats `-infinity` as finite. A semilocal product variant realizes every nonnegative integer module bound with infinite complex bound and a genuine nonzero module witness.

The negative result answers the first part of Question 4.7; the positive result gives the exact ring-level characterization of universal equality, not a classification of all individual pairs over non-CM rings.

## Attribution and scope
Xu–Zhou [arXiv:2612.45782v1](https://arxiv.org/abs/2612.45782v1) proved the finite-dimensional algebra module-target reduction. Their injective-truncation method is adapted to all Artinian local rings. Soto Levins Example 4.6 already gives non-CM-local inequality using the residue field. The counterexample uses Jorgensen–Şega [arXiv:math/0306001](https://arxiv.org/abs/math/0306001), Theorem part (1), with their fixed module and unbounded finite Ext witnesses over the Gasharov–Peeva Artinian algebra; our result is a tensor-product lift to a positive-dimensional local ring and the separation of module and complex bounds. It does not claim a new original Auslander-condition counterexample over Artinian algebras or contradict Xu–Zhou's separate bounded-extension results.

## Files
- `manuscript.tex`: standalone proof, exact construction and references.
- `VERIFICATION.md`: independent analytic review and prior-art limits.

Compile with `pdflatex manuscript.tex` twice. No computer experiment is needed for the proofs.
