# Signed spin partial permutations and degree-one filtration

A literal carrier monoid is constructed from a group homomorphism into
permutations: the elements are pairs (finite carrier, group lift) whose
permutation fixes every point outside the carrier. Multiplication takes
the union and product. A central involution projecting to the identity
acts freely on the carrier lifts if it is nontrivial.

The signed algebra is the quotient of the actual complex monoid algebra
by the two-sided ideal which is *exactly* the complex linear span of the
relations [c a]+[a]. The theorem `source_exact_linear_relations` gives the
literal kernel equivalence, and `source_independent_representatives`
proves no relation on a vector supported on at most one of every
involution pair. `source_distinct_lift_nonzero` proves each such class
is nonzero under the free involution hypothesis. Multiplication and sign
relations are kernel-checked.

The degree is 2|D|−|supp θ(g)|. The literal support-loss inequality
`source_support_loss`, degree subadditivity and degree=|D|+fixed points
are proved. The actual signed quotient submodule filtration satisfies
`source_filtration_mul` and is monotone. Restriction to carrier subsets
and forgetful maps are actual algebra homomorphisms, with cut composition
equal to intersection and cuts preserving the filtration.

The finite binomial carrier multiplicity is an exact bijection and
`source_forget_fixed_lift_sum` proves the full forgetful image of the
fixed-lift carrier sum is choose(|T|−|D|,t) times the group signed class.
Relabeling gives actual algebra endomorphisms with identity, composition,
inverse from the group action, and independence of the lift when the
kernel is {1,z}; the fixed algebra is a subalgebra.

This formalization covers the constructive algebra, support-degree
filtration and carrier counting components of the manuscript, not
the Schur split-class characterization, even invariant odd-partition
basis, spin character normalization, Γ identification, or the numerical
Matsumoto conjecture in its original character-basis formulation.

Run with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
using MATHLIB_ROOT and LEAN_BIN as described in build.sh. All source and
fresh-import theorem reports must agree and use only standard axioms.
