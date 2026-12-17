# Two strictly stable bubble clusters with the same areas, pressures, and neighbors

![Two mirror-related reference hinge angles, before breaking the area symmetries](reference.svg)

[Theorem and proof](theorem.md) · [Exact Python checker](verify.py) · [Reference replay](replay.txt) · [Independent proof audit](independent-audit.md) · [Independent BigInt checker](independent-check.js) · [Cold review and replay](root-audit.md)

Two free planar 15-bubble clusters can have the same prescribed areas, pressures, perimeter, and combinatorial type, yet not be congruent even if relabeling is allowed. Both have positive area-constrained second variation apart from rigid motions. The nonuniqueness persists for an open set of **distinct** area lists. This disproves [Morgan’s Conjecture 1.5](https://arxiv.org/pdf/1605.07423v1#page=2) and also shows why fixed pressures do not always determine a nearby equilibrium.

The diagrams show the exact symmetric reference pair, not the distinct-area perturbations. The proof constructs the overlapping labeled area charts, and the integer certificate checks the full constrained Hessian, not just symmetric modes. Neither shape is asserted to be a global minimizer. Both audits are internal mathematical reviews; earlier floppy rings and nonnegative stability are distinguished in the paper.
