# Ten follow-up investigations · 12 December 2026

[First release](Wall-transport-and-coverings-2026-12-12.md) · [Transport supplements](../transport-extensions/README.md) · [Coverings](../twofold-cube-coverings/README.md) · [Gaussian testing](../gaussian-bh-43/README.md)

All ten questions below received mathematical or computational investigation. Several depend on the same method. This record counts investigations and explicitly identifies partial answers. It makes no claim to ten solved open problems or to global priority. The manuscripts, code and referee reports are AI-generated, with no external peer review.

| # | Question | Outcome and evidence |
|---:|---|---|
| 1 | Does the bounded correction in the optimal flux expansion converge? | [Proposed existence proof](../transport-extensions/asymptotics/limit.md). Insertion of a frequency interval at a common quiet cut on the two walls controls the upper error uniformly in the added length. Two rational enclosures put the limit strictly between −2.629965 and −2.2595. The exact value is open. |
| 2 | How does a Hessian budget change flux? | [Proof proposal](../transport-extensions/asymptotics/hessian.md) with a dimension-independent variational constant multiplying $B^{2/3}$. It uses the ordered Hessian norm and the original no-slip conditions. |
| 3 | Can an exact strip optimizer share channels across horizontal frequencies? | [Classification](../transport-extensions/rank/Noise-Rank.pdf) proposes rank exactly twice the number of active radii. |
| 4 | What survives in higher dimensions? | [Frame analysis](../transport-extensions/rank/rank-audit.md) reduces exactness to pointwise orthonormality, bounds the minimum between $N+1$ and $2N$, and gives four for two radii. Distinct directions can share channels. General minimum unresolved. |
| 5 | Can finite-budget error be certified on both sides? | [Four integer checks](../transport-extensions/finite/README.md) give flux in [11.050157, 11.061708] at budget 100 and [271.652662, 271.871430] at 1,000, uniformly in dimension. |
| 6 | What if the design admits only a few frequency magnitudes? | [Uniform upper and lower estimates](../transport-extensions/fixed-scales.md) by a weighted distance inequality on the logarithmic axis and an explicit geometric construction. With fixed $N$, flux grows as $B^{2N/(N+1)}$ up to constant factors. |
| 7 | How far can the binary covering certificates extend? | [Two calculations](../twofold-cube-coverings/extensions/bounds.txt) exclude sizes below the displayed bounds for ten new even lengths, 22 through 40. Length 40 requires at least 54,117,426,638 words. |
| 8 | Can this improvement be uniform? | [Analytic proof](../twofold-cube-coverings/extensions/proof.md) gives density strictly above $6/(3n+2)+1/n^3$ for even $n\ge8$, beating Yang's general rounded bound from 10. No exact minima follow. |
| 9 | Does the antipodal argument extend to three or four coverings per point? | [Tables and progressions](../twofold-cube-coverings/extensions/multiplicities.md) give further proposed lower bounds, with explicit comparisons to Krotov–Potapov. |
| 10 | Is 44 the fewest possible tests for two-sided Gaussian BH failure with one nonnull at unrestricted level? | [43-test counterexample](../gaussian-bh-43/README.md) including a positive-definite example at $q=2\bar\Phi(27)$ with FDR exceeding $1.000002q$. The level is tiny. Minimality and practical significance remain open. |

## Verification and limitations

The original [mean-equation manuscript](../stochastic-wall-transport/paper/Heat-Transport.pdf) supplies the Fourier reduction, half-slab localization and gap lemma used in the extensions. Its gradient cost is different from the fixed-shape hypothesis in [Flandoli, Lange and Nobili](https://arxiv.org/abs/2611.41078). The [asymptotic audit](../transport-extensions/asymptotics/limit-audit.md) records a corrected directed rounding error. The finite upper proof corrects the previously inverted interpolation factor to $(x+y)/(1+xy)$. The two lower checks use power and Bernstein bases. Replay all four integer programs before relying on the finite bounds.

The [Yang comparison](https://severinvisionary.github.io/oeis-a004045/) concerns the general formula and its special length-eight refinement. The [higher multiplicity prior work](https://arxiv.org/abs/1902.00023) already uses spectral and parity methods. The new calculations use a further antipodal constraint. The 43-test example compares with [Meng, Hexagon version 1](https://hexagonmath.org/pdf/2612.00070v1). Replacing conditionally dependent residuals by independent residuals in the switching correction is invalid. It only works for the baseline terms. A separate [review](../gaussian-bh-43/audit.md) and [supplement review](../gaussian-bh-43/refined_audit.md) check the signs, covariance and quadrature deductions. Independent numerical diagnostics have a different recurrence but do not replace the error proofs.

## Next questions

1. Derive a quantitative error bound for the insertion lemma, or find the obstruction to a rate. Is the correction constant the sum of independent bulk and boundary infima?
2. For $N\ge3$ investigate shared directions on higher-dimensional tori. A frame example must also have a realizable set of active radii to give an unrestricted optimizer.
3. Decide whether a twofold covering of size 61 exists in length eight. Local overlap constraints may rule out saturation of the spectral bounds.
4. Optimize the Gaussian construction at 42 tests or at a substantially larger level. The extended-panel lower bound at thresholds 26 and 26.5 is inconclusive. Preserve that distinction when evaluating new attempts.
