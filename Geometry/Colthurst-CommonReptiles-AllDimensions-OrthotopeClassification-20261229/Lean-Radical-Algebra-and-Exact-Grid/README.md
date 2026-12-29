# Lean 4 formalization of the orthotope classification algebra and grid witness

**103 declarations, 206 axiom reports**, fresh pinned author and director builds of nine modules and standalone importer, zero admissions/new axioms/warnings/errors. Director replay log SHA256 c4d951481656c6791cc8c92d2cc5ea3ca48fc4e83b1a24936bd54b2aac407687.

[Actual necessity theorem](Necessity.lean): explicit rational side-coordinate generalized-volume polynomial identity and root scaling for every allowed order implies the literal generated subgroup of positive rational classes modulo Dth powers is finite and its order divides D. [Actual finite-family grid witness](FiniteOrders.lean): for arbitrary finite positive integer family, the subgroup divisor gives positive D side lengths and, for every order, a permutation and positive integer counts satisfying the exact scaled side ratios and product. [Prime coordinates](PrimeCoordinates.lean), [UFD linear factors](LinearFactors.lean), [free multiplicity](FreeMultiplicity.lean), [literal radical group](RadicalGroup.lean) and [grid](Grid.lean) are formalized.

Run `CLONECHAIN_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean bash build.sh` from the folder. The builder checks the exact dependency revisions and uses a fresh empty object directory. All sources included. [Root replay](root-replay.log).

**Geometric bridge remains prose:** alignment of arbitrary rotated box tilings, generalized-volume additivity from a geometric dissection, boundary edge closure and closed-union/disjoint-interior grid geometry are not formalized in this package. See [parent manuscript](../manuscript.pdf). No full-geometry Lean or external review claim.
