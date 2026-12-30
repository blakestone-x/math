# Factorial delayed periods: exact finite support and conjugacy arithmetic

Pinned Lean 4.30.0-rc1 and Mathlib. This module verifies the core integer arithmetic in the factorial-period conjugacy decision construction for the Hall-type solvable group, not an end-to-end formalization of its group construction or computational complexity.

## Actual delayed-period arithmetic
- `period n=n!` (as an integer), positive and forming a divisibility chain. If a≤b then a! divides b!. If an eventual factorial argument is at least s>0 then gcd(n!,s)=s. The delayed period (k+T+2)! exceeds k.
- `short_modEq_eq` proves congruence of two integers with difference in [−L,L] modulo m>L is actual equality, including signed shifts.
- `Compatible p r a` exactly models unknown large period: if p is none, r=a; if p is a natural factorial parameter, r≡a mod p!. `central_compatibility` proves, for any family of large finite factorial periods or infinite periods, each >4L and bounded representatives a_i∈[−2L,2L], with a distinguished nonzero-large component i₀ and arbitrary small congruences modulo divisors of factorials≤4L, that simultaneous feasibility is equivalent to all a_i=a_i₀ and that a_i₀ itself satisfying every small congruence. It proves this without needing the large periods to be known.

## Literal sparse coefficient matching
A finite-support integer function f has a Finset S containing its support; `reduce m S f r z` sums the actual coefficient of each index i∈S whose shifted index i+r is congruent to z modulo m. The module proves support-set independence, invariance under congruent shifts, evaluation at a unique short-window index, and exact shifted reduction identity.
`large_match_iff` gives the exact source assertion for any finite S,T contained in [−L,L], supported integer functions f,g, f nonzero, and m>4L. Equality of all modular coefficient sums after shift r holds iff there exists a∈[−2L,2L] congruent to r mod m with the actual integer-sequence equality f(i)=g(i+a) for all i. Necessity extracts an aligned nonzero index by finite sums, then proves no spurious modular collisions throughout the comparison window. Sufficiency uses exact translated support reindexing. `ordinary_shift_unique` proves the ordinary matching shift is unique for nonzero finitely-supported f by its maximal index. These are literal coefficient functions and finite sums, not only abstract congruence assumptions.

## Literal maximal-distance wedge support
`wedgeAt u w k i=u(i)w(i+k)−w(i)u(i+k)` is the actual central coefficient for distance k in the antisymmetric bilinear expression. For w with nonzero extreme support p,q and u with extremes p_u,q_u, set k=max(q_u−p,q−p_u). Lean proves:
- every potentially nonzero coefficient at maximal distance k is among start indices p,p_u;
- if a u index lies outside [p−D,q+D] for D≥0, then k>D and k>q−p, and at least one maximal-distance coefficient is nonzero;
- this component stays nonzero after reduction modulo any positive m>k, since the two possible start indices differ by at most k.
The actual `wedge_support_interval` proves that if all components of distances k>D vanish in the infinite-support-index (ordinary) interpretation or in finite-period interpretation with m>k, then u cannot have support outside [p−D,q+D]. This directly verifies the bounded-conjugator support lemma, even with arbitrary integer coefficients and cancellation within smaller distances. The support-set representation at maximal distance is proved, not assumed.

`factorial_wedge_bound` specializes the result to arbitrary delayed factorial choices (k+T+2)! or infinity, and removes the explicit extrema assumption on u by constructing extrema from any finite support superset in the nonzero case. Vanishing beyond D is supplied as the exact hypothesis from the right-hand side of the original conjugacy equation. This bound needs no halting or period oracle.

## Scope
The actual shifted free class-two group multiplication, residual finiteness, torsion-freeness, derived length, word/conjugacy problem computational models, effective bounded simulation, integer linear system Smith form and general CRT algorithms are not formalized here; nor is the whole conjugacy decision proof or generalized torsion undecidability. The source's reduction to the finite coefficient equations remains prose. These checked finite facts are the technically delicate support and unknown-period compatibility components used in that proof. No claim of entire decidability theorem Lean-verified.

## Reproduce
Set MATHLIB_ROOT, LEAN_BIN, optionally MATHLIB_DEPS to the exact pinned checkouts and executable and run ./build.sh. The script checks revisions, compiles the exact module in a fresh directory and runs the separate Check.lean importer. Exactly 28 source and 28 importer axiom reports, all standard propext, Classical.choice, Quot.sound or fewer. No admissions or native_decide. Exact frozen source passed the local pinned stdin build cleanly. Independent root replay required before public release.
