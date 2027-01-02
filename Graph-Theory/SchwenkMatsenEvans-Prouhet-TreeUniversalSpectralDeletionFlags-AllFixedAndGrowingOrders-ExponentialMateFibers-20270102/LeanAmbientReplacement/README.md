# Arbitrary rooted graph context replacement, literal polynomial histograms

Companion to the [tree universal spectral deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md).

* `graphForestOutput` constructs valid literal graph survivor pencils for every finite rooted graph and proves their exact root-attachment readout via the actual survivor-coordinate equivalence. The determinants specialize to 1 under diagonal specialization (all x_d=1 and z=0); no separate invertibility or graph-polynomial assumption is required.
* `graphForest_preserves` proves exact finite integer histogram equality for arbitrary child families at root attachment whenever each child's labelled boundary histogram agrees up to the deletion threshold. The proof uses restricted squarefree polynomial coefficients, their multiplicative closure and pushforward of finite profile counts. Both absent/present determinants, the surviving-root flag and boundary adjugate entry are preserved jointly.
* `arbitrary_root_context_preserves` is the actual recursive context substitution theorem: the hole can be nested at any finite depth, with arbitrary fixed finite sibling graphs at each parent. Vertex sets of the two input graphs need not be the same type. No schematic assumption about determinant recurrence is made.
* `arbitrary_context_parity_polynomial_counts` instantiates the theorem for the concrete parity constructions. For every finite label domain, every support J of size less than M, and every joint profile value in ℤ×ℚ[x_d,z]^3, the two filled context graphs have identical integer counts.

The actual tree/nonisomorphism preservation of a tree context and ordinary unlabelled deleted-set multiplicity quotient are separate companions. The typical exponential mate-fiber result requires additional analytic and unlabelled-class counting arguments.

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`; seven exact earlier source manifests, 337 dependency source reports, then 23 source/fresh-import reports.
