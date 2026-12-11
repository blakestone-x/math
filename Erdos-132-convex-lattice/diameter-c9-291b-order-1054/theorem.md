# The extraneous second algebraic branch of canonical C9 word291

The 208q²−128q+1 branch of the finite coordinate model for the ordered six-rank word291 cannot realize that ordered distance word. This is an exclusion of this canonical branch, not of an unordered six-distance coordinate configuration or all models numbered291.

## Explicit inherited scope

The complete diameter-C9 classification is pinned at6fb1edd5fb879b4cff532349da3170b4e3c05abb, `Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md`. Its labels are increasing positive distance ranks, and canonical transformations preserve rank order. The coordinate derivation for word291 and its two algebraic factors is the finite-model packet1008 atad460f1d05a45f2a8ed204fb45d991509afc16b6, `Erdos-132-convex-lattice/n18-eight-c9-finite-1008/finite-models.md`. We use the exact resulting208q²−128q+1 branch, not a new assertion that its algebraic equations have no other solutions.

The included `sat291b.py` and `finite-classes.json` are byte-for-byte copies of the population-free point-extension inputs in1048, pinned at1c9340858527c3d15c9c8a2d1de58de63e747f33, `Erdos-132-convex-lattice/n19-nine-h13-m1-complete-1048/theorem.md`. The checker executes only the coordinate construction and its complete36-pair equality verification, before candidate enumeration. It checks all six palette values are distinct and retrieves them by the canonical word's actual rank labels, rather than sorting their numerical values.

## Contradiction

Both roots q are positive. More explicitly, the quadratic has one root in(0,1/100) and one in(3/5,5/8): endpoint signs are exact and the vertex4/13 lies strictly between those intervals. The degree is two, so these are all roots. Its irreducibility is also checked by the copied model.

In either embedding the squared lengths assigned to canonical ranks5 and6 are respectively

    L5²=3, L6²=(4−4q)/3.

Consequently L6²−L5²=−(5+4q)/3<0. This contradicts the mandatory increasing order L5<L6. In particular even the assertion that rank6 is the diameter fails; no finer ordering assumption is needed.

The other304q²−296q+1 branch is not excluded here. Previous equality-only extensions overcovered the208 branch; this stronger ordered-model rejection does not invalidate those conservative checks.

## Replay

Run `python3 verify.py`, requiring SymPy. Rational endpoint signs and vertex locations are checked with Fraction. In each real embedding the complete36-pair model-to-word mapping is freshly checked and both exact rank expressions are asserted. There is no floating-point inference and no n18/n19 population hypothesis. The core classification and model parametrization are the explicit inherited dependencies; neither classification search is rerun here.
