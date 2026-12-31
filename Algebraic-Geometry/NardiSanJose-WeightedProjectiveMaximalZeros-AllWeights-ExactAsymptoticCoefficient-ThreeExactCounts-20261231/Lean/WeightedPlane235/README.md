# Lean: three exact weighted projective plane zero-count maxima

Companion to the Nardi–San-José (2,3,5) results. All finite characteristic fields and all sizes are included.

## Exact finite theorem

For an arbitrary finite field K with q elements, the explicit finite point model is the disjoint sum

* chart coordinates (u,t) in K × Kˣ (x0,x1 nonzero, x2 allowed zero),
* two boundary tori Kˣ, and
* three coordinate vertices.

The predicates `zeros7`, `zeros10`, and `zeros12` give the exact chart and boundary equations for each coefficient family. The counts are literal finite cardinalities of subsets of this point type, not numerical tests over selected fields. The three maximum theorems prove:

* `degree7_maximum` : the greatest count for nonzero (A,B) is 2q+1. In fact every nonzero family gives this value (`degree7_exact`).
* `degree10_maximum` : the greatest count for nonzero (A,B,C,D) is 3q.
* `degree12_maximum` : the greatest count for nonzero (A,B,C,D,E) is 3q.

The degree-10 and degree-12 upper bounds are exhaustive proofs over all coefficients, using actual finite fiber counts and elementary field root bounds in all characteristics. The coefficient choice A=B=D=0, C=1 (and E=0 in degree 12) attains the maximum.

## Connection to the weighted plane

The three monomial support equations 2i+3j+5k=d are exhaustively solved for d=7,10,12 in Lean. The corresponding literal polynomials are explicitly defined, their chart evaluations (including denominator nonzero conditions) are proved, and the side restrictions are computed.

Integer character kernel generators are proved to be bases by an explicit unique representation, including both boundary tori. Even more directly, `main_orbit_iff`, `side0_orbit_iff`, and `side1_orbit_iff` establish exact equivalence of the chart coordinates with weighted scalar orbits over an arbitrary field, on their stated nonzero supports. Surjectivity is by explicit representatives. The three `*_fixed_iff` results verify that weighted geometric orbits are invariant under a field endomorphism exactly when the corresponding chart coordinates are invariant. These are actual algebraic orbit criteria; no naive Fq* quotient cardinality is assumed.

The standard algebraic-closure facts that every nonzero scalar has the required positive-integer root, and the Frobenius fixed field is Fq, identify the three coordinate vertices and give the finite model of Frobenius-fixed weighted-projective points. Those standard geometric/fixed-field applications are stated in the paper, not formalized as an algebraic-closure quotient type in this file. The exact count theorems use the finite chart model and the orbit/evaluation correspondence above. The general fixed-degree leading coefficient theorem for arbitrary weights (factorization, Lang–Weil and asymptotic counting) is not formalized here.

## Reproduction and proof scope

Use Lean 4.30.0-rc1 (commit 714601ba) and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN and run `bash build.sh`. The named proof module and separate fresh importer both report the exact same axiom dependencies. Only standard axioms (propext, Classical.choice, Quot.sound or fewer) are allowed. No native decision, additional axiom or admitted theorem is used.
