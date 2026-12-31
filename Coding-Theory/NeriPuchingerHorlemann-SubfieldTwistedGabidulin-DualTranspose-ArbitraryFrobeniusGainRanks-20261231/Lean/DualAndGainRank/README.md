# Trace-dual subfield-evaluation codes and exact arbitrary-shift gain ranks

This directory gives formal mathematical statements for the two principal
mechanisms of the parent manuscript, over arbitrary fields (hence the
finite-field cases), with actual code sets, coordinate dot products,
submodules, gain walks, quotient components and dimensions.

## Dot duality

Dual.lean uses an arbitrary paired basis indexed by I ⊕ J, a general
coefficient matrix T, and the actual word set with coefficient rows
[I | T]. source_dot_dual proves its ordinary vector-dot orthogonal set is
the word set with index blocks exchanged and twist matrix -Tᵀ.

Trace.lean derives the pairing for a finite additive group of distinct
field automorphisms from the trace-basis expansion
x = sum_i g_i sum_r act_r(h_i*x). It proves independence of the distinct
automorphisms via Mathlib's Artin independence of monoid homomorphisms,
obtains cancellation of all nonidentity trace coefficients, and applies
an arbitrary field embedding into the physical coefficient field.
source_trace_pairing is the exact coordinate-dot pairing.
paired_span derives that the dual vectors span, from pairing and equal
cardinalities, via finite-dimensional linear independence.
source_moore_dual applies the general negative-transpose result to
actual coordinate vectors, with source_rotated_dual giving the rotated
h-basis at the block offset. The trace expansion and distinct cyclic
automorphism action are stated explicitly as classical inputs; the
finite-field trace/basis infrastructure itself is not rederived.

## Gain rank and Frobenius shifts

Gain.lean defines an actual gain multigraph with unit-valued gains,
pinned vertices, and finite walks with reversal and concatenation.
Components are the quotient of reachability by walks; balance means
every closed walk has unit gain one. The submodule Sol consists of
vertex values satisfying every pin and edge constraint.
componentEquiv is an explicit linear equivalence between Sol and field
values indexed by balanced unpinned quotient components. Nonzero solutions
force balance and lack of pins; the inverse uses a chosen path from the
component representative, with path-gain uniqueness proved.

Rank.lean proves that the actual span of pin unit rows and two-coordinate
edge rows has dimension |V| minus the number of balanced unpinned
components. The dimension equality uses the exact dot functional map,
the row-annihilator equality and finite-dimensional duality.

Shift.lean defines actual pure and one-twist rows with arbitrary nonzero
coefficients, shifts by an additive group index and field automorphism.
It proves these are exactly the gain-graph rows (gain = -inverse of the
shifted coefficient), preserving parallel edges and duplicate pure pins.
shiftedCode is the actual semilinear image submodule of the original
row-span code, not merely a set of generators. source_shifted_sum proves
the exact dimension of the supremum over an arbitrary set of shifts.

Intersection.lean defines actual coordinate-dot orthogonality of
submodules, proves its dimension formula, commutation with every
semilinear shift, and reversal of sums into intersections.
source_shifted_intersection proves the exact component count for the
intersection of shifts of the dot-dual sparse code. Apply to the
transposed sparse dual in the distinct-hook-and-tail source case.

## Scope

The results are field-generic mathematical statements. They cover the
main trace-dual coefficient-graph and arbitrary-shift rank mechanisms.
The classical identification of the finite-field trace-basis setting,
the equivalence-class counting corollaries and full MRD coding theory,
algorithmic complexity, and the separate scalar-subfield boundary theorem
remain outside this formalization. In particular this does not claim
general dual closure for arbitrary evaluation subspaces.

## Reproduction

Use Lean 4.30.0-rc1 and Mathlib
a090f46da78e9af11fee348cd7ee47bf8dd219d2 with imported dependencies built.
Set LEAN_BIN and MATHLIB_ROOT and run ./build.sh. Source hashes are checked,
all modules compiled fresh into temporary oleans, then a separate fresh
import checks identical axiom reports. Only standard axioms propext,
Classical.choice and Quot.sound are allowed. No native_decide or custom
axioms are used.
