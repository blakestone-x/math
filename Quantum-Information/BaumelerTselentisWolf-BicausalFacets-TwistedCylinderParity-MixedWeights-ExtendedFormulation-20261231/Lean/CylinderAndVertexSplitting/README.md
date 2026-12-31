# Two-track cylinder cut-rank parity and weighted vertex splitting

Exact mathematical formalization of Sections 3–4 of the parent manuscript.
The directed graph is literal: vertices are finite types, arcs have separate
tail and head, and no loops or parallel arcs occur. The cut of a vertex
subset is the real-weight sum over arcs with tail inside and head outside.

## Cylinder theorem

For m=n+2, Parity.lean defines the actual Fin m × Bool vertex set and the
4m vertical/horizontal arcs indexed by vertex and direction. The column
successor is cyclic rotation, flipping the track at the last column iff
tw=true. The source's epsilon is -1 for twist and +1 for no twist.

- cyl_simple and cyl_card give simplicity and exact sizes.
- source_cylinder_minimum proves every nonempty proper outgoing cut has
  size at least two; selected_rows exhibits the singleton, complementary
  singleton and single-column cuts of size exactly two.
- source_cylinder_parity_iff proves full triviality of the real
  annihilator kernel of every weight-two cut row iff (-1)^m != epsilon.
- source_cylinder_sharp_and_rank combines sharp minimum, full kernel iff,
  and the condition that every outside arc avoids some minimum cut.
- The negative direction has a direct proof avoiding classification of
  contiguous intervals. The explicit alternating sign vector H flips
  under both the vertical and horizontal permutations. Its signed
  vertical exit sum equals the total H over the vertex set. The doubling
  identity for the horizontal permutation equates twice that total
  with the sum over outgoing sources plus missing image targets. With
  one vertical and one horizontal exit, every involved term is ±1 and
  hence they match. With zero exits of either type, invariance and the
  signed sum identity give cancellation. This exhausts size-two cuts.

## Mixed-weight construction

Split.lean proves the parent vertex-splitting lemma for arbitrary finite
loopless weighted digraphs, including every membership case for the split
vertices and actual cut weights. source_vertex_split preserves nonnegative
weights, all nonempty proper cuts of weight at least one, all singleton
cuts of weight exactly one, and the full annihilator kernel. Base.lean
proves these properties for the actual four-vertex twisted base with
eight arcs of weight 1/2. It recursively constructs a simple loopless
graph with 4+k vertices and 8+k arcs. For every k>0,
source_mixed_family proves it has all these properties and explicitly
distinct arcs of weights 1/2 and 1.

FullKernel quantifies actual real arc-coordinate functions and exact
weighted cut rows. This is the full mathematical cut-annihilator
formulation of the rank condition, not a formalization of the convex
polytope, its affine dimension, general facet characterization,
bi-causal correlation lifting, or the extended formulation/LP
complexity. The latter remain in the parent manuscript.

## Reproduction

Use the specified Lean 4.30.0-rc1 and Mathlib checkout
a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built imported dependencies.
Set LEAN_BIN and MATHLIB_ROOT, then run ./build.sh. It checks source hashes,
compiles all modules from source into a fresh temporary olean directory,
and compares their axiom reports against a separate fresh import.
Only the standard axioms propext, Classical.choice and Quot.sound are
permitted. No native_decide or custom axioms are used.
