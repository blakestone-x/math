# Local Lean verification of the integer cokernel

`ArithmeticPivotCokernel.ordered_cokernel_equiv_int` is an actual additive isomorphism from the integer Laplacian quotient of the ordered construction to ℤ. It constructs integral solutions exactly when the right-hand side has zero dot product with the primitive kernel, and proves saturation. Thus the torsion critical group of this pivot-generated structure is trivial, not just a Smith reduction assertion. The global search forest count and complete Catalan inequality are not formalized here.

Exact two-module fresh local build and standalone importer independently passed, 50 distinct standard-only reports including the 33 previous core declarations, zero warnings. No new axioms. Build using `bash build-cokernel.sh` with the same pinned package and compiler variables as [core instructions](README.md). [Full axiom report](COKERNEL-AXIOMS.txt). No public clean-checkout CI claim.
