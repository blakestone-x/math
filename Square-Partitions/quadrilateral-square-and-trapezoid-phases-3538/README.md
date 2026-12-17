# Which quadrilateral has the longest shortest fence?

These two proofs refine the disk comparison by asking which four-sided shape wins within its class. Write p for the smaller area share, and normalize the total area to one.

- **All convex quadrilaterals:** up to p=1/π, the winners are exactly the rectangles with shorter side squared at least πp. From p=1/π through p=17/50, the **square** is the unique winner. [Proof](square-band.md) · [Independent audit](square-band-audit.md).
- **All trapezoids:** above 1/π the square stays optimal until an exact threshold p* (approximately 0.42766). At p* it ties one non-square isosceles trapezoid. Above p* a unique isosceles trapezoid wins; an implicit one-variable equation determines it up to bisection. [Proof](trapezoid-phase.md) · [Independent audit](trapezoid-phase-audit.md).

Both arguments use Bogosel–Bucur–Fragalà’s exact polygon profile formula, and their theorem already solves bisection over all convex quadrilaterals. The full intermediate-share optimization over arbitrary quadrilaterals is not settled here. See also the [uniform disk versus quadrilateral comparison](../quadrilateral-all-share-fence-3537/). Internal mathematical audits are not external peer review.