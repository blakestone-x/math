# Conjunctive-query homomorphism/minimal-support equality: formal mathematical proof

## Exact statements formalized

The formal model uses a finite type of query variables, arbitrary
relation-name and constant types with decidable equality, atoms with
ordered lists of terms (variables or constants), and actual finite sets
of ground facts. The well-formedness assumption `Occurs` requires each
query variable to occur in an atom, as in the source. Schema arity
consistency is imposed explicitly where needed. Repeated atoms are
immaterial because the query is a finite set.

- **Comparable-image certificate (Section 2)**:
  `certificate_iff` and `failure_iff` identify the manuscript's count
  equality on **every finite database** with absence of distinct
  assignments with comparable fact images. Constants need not form a
  finite universe. `homs` enumerates maps to the finite active domain
  of the actual database and `minSupports` filters the actual powerset
  by minimal satisfaction. `mem_homs` proves equivalence with image
  inclusion; `count_iff` proves the exact finite cardinality criterion.
- **Fixed two-binary-relation reduction (Section 3)**:
  `source_fixed_binary_reduction` is the literal reduction from an
  arbitrary finite hypergraph to a query over the two-element relation
  type Bool, with distinct vertex and edge constant labels, plus an
  infinite set of other constant names. It proves nonrecognition iff
  the hypergraph has a proper two-coloring. `fixed_schema` proves
  every constructed atom has arity exactly two.
- **Constant-free varying-vocabulary reduction (Section 4)**:
  `source_constant_free_reduction` proves the same equivalence for
  the literal private unary/binary relation construction (over any
  constant type with two distinct elements). `cf_schema` proves the
  actual relation arities and absence of constants.
- **Exact unary criterion (Section 5)**:
  `source_unary_iff` proves the criterion for every actual unary query,
  including constants. The condition that each variable has nonempty
  private relations with empty intersection of ground sets is made
  explicit by `criterion_intersection`.
- **Anchor, finite-name, and decision bounds (Sections 2 and 6)**:
  `source_anchor` proves the necessary template anchor condition;
  `source_L_bound` proves the exact L bound using a finite injection
  of template fibers into words over c+1 coordinate symbols.
  `bounded_pair_certificate` proves distinct comparable assignments
  can be relabelled into the query constants plus any disjoint pool of
  at least twice as many fresh names as variables. `fresh_pool` proves
  such a pool exists over an infinite constant type.
  `source_finite_search` proves the actual finite certificate enumeration
  has no witnesses iff the recognition property holds.
  `source_recognition_nat` uses a concrete fresh interval above the
  maximum query constant and gives the complete anchor-plus-search
  criterion over natural-number names. After the anchor guard, it
  bounds the entire candidate pair space by (c+2L)^(2L).
  This is not a bound merely on successful certificates.

Both reduction equivalences hold even for arbitrary finite hyperedges,
so the source's 3-uniform restrictions are included. The formalization
does not encode a Turing machine, input bit sizes, or a complexity-class
definition, and does not separately formalize Schaefer's NP-completeness
theorem. The complexity conclusion combines these formal mathematical
reductions and enumeration bounds with the cited classical complexity
result and implementation-cost arguments in the manuscript.

## Provenance and replay

Byte-identical source manuscript at
`Theoretical-Computer-Science/BienvenuFigueiraLafourcade-HomomorphismMinimalSupportEquality-ExactRecognitionComplexity-20261231/manuscript.tex`,
commit `87184b4bc825bc9d49eee51594a5f0cdef91706d`, blob
`63a15310cec6651775f74d9be527f31f75d949ab`, SHA-256
`8b8a8f7811ad3906141bfaf68d11c17aa8914149dcb5a98156cfab652cec8db7`.
The source credits Bienvenu–Figueira–Lafourcade's Open Question 44,
their Proposition 42, and Schaefer's classical NP-completeness result.

Use Lean 4.30.0-rc1 and Mathlib commit
`a090f46da78e9af11fee348cd7ee47bf8dd219d2` with built dependencies.
Set `LEAN_BIN` and `MATHLIB_ROOT`, then run `bash build.sh`.
The script checks hashes, compiles every module in a clean temporary
directory, imports all declarations in a separate source file, compares
exact axiom reports, and checks the standard axiom whitelist.
