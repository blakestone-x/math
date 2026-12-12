# Comparison, scope and next questions

Review date: 2026-12-12. This packet addresses the *largest possible
symmetric-difference error at a prescribed small excess*, not the
aspect ratio at which strips first become minimizers.

## Dependencies

* The project's [uniform strip theorem](../uniform-many-area-rectangle-strips-1601/theorem.md)
  supplies the strict charge gap, the single spanning core per label
  and the approximation bridge. It gave the two orders of magnitude
  but not the sharp constants or all wave equality cases. Its numerical
  certificate is needed for the .63 hypothesis. The present
  [diagnostics](check.py) do not replace that certificate.
* The [three-area comparison](../three-equal-areas-all-rectangles-1593/theorem.md)
  contains the one-free-wall lens argument. We repeat it and use
  its centered version for a group away from the walls.
* A. Braides, S. Conti and A. Garroni,
  [Density of polyhedral partitions](https://arxiv.org/abs/2105.14530),
  Theorem 2.1 and Corollaries 2.4–2.5, provide the polyhedral
  approximation input. Exact areas and the finite-network conventions
  use the project's additional corrections.

## Related work

* H. Brezis and A. Bruckstein,
  [A sharp relative isoperimetric inequality for the square](https://doi.org/10.5802/crmath.243),
  determine a one-set profile. A profile specifies the minimum for
  a volume, not the extremal distance of all near-minimizers.
* S. Alama, L. Bronsard and S. Vriend,
  [The standard lens cluster in $\mathbb R^2$ uniquely minimizes relative perimeter](https://arxiv.org/abs/2307.12200),
  and M. Bonacini, R. Cristoferi and I. Topaloglu,
  [A stability inequality for the planar lens partition](https://arxiv.org/abs/2407.21677),
  treat the planar lens between infinite chambers. The circular lens is
  classical geometry here, not introduced in this packet. The half-lens
  carries a distant label; the distance cost comes from the chain of
  shifted interfaces.
* M. Caroccia and F. Maggi,
  [A sharp quantitative version of Hales' isoperimetric honeycomb theorem](https://arxiv.org/abs/1410.6128),
  treat stability in a different multi-chamber geometry. B. Deng,
  J. Li and Y. Liu, [cube stability, v2, §8](https://arxiv.org/html/2610.08644v2#S8),
  treat competing model families for a three-dimensional two-phase problem.
  Those shape transitions concern rival minimizers. Both effects in this
  packet instead measure deviations from a **single kind** of minimizer.
* G. Croce and B. Dacorogna,
  [On a generalized Wirtinger inequality](https://doi.org/10.3934/dcds.2003.9.1329),
  and M. Ghisi, M. Gobbino and G. Rovellini,
  [Symmetry-breaking in a generalized Wirtinger inequality](https://doi.org/10.1051/cocv/2017059),
  are context for sharp one-dimensional inequalities with integral
  constraints. At small slopes there is a classical quadratic-energy
  phenomenon: testing a mean-zero graph displacement $u$ against its
  sign and applying (5) and Cauchy gives
  $\int|u|\le\|u'\|_2/\sqrt{12}$ on the unit interval. Here the
  perimeter integrand is nonlinear, cuts need not be graphs, and failure
  of indecomposability matters. We make no novelty assertion about the
  linearized constant, tent comparison, circular arcs or lens shape.

Searches included relative and quantitative isoperimetry in strips,
squares and boxes, free-boundary partitions, thin domains, planar lens
stability, soap-film channels, Poincaré and Wirtinger inequalities,
and prescribed arc-length graph deviation. I did not locate an equivalent
exact all-sign equality classification together with a uniform two-scale
many-chamber envelope. This limited literature pass does not establish
priority. Check other terminology and new work before any novelty claim.

## Limits

* No exact satellite-dominated maximum or second-order coefficient is
  asserted. The number 50 is a convenient error allowance, not claimed
  optimal. With unequal areas a permutation can move some target slots by
  very small amounts even if it exchanges two faraway labels.
* No improvement to the uniform sufficient area threshold is claimed.
* Possible next steps are a precise satellite-regime correction, rigidity
  of sequences approaching the lens envelope, and a uniform coefficient
  closer to the connected staircase obstruction.
