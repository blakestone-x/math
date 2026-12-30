# Emergency Vertex Cover: formal finite compression and harmonic budget selection

Lean 4.30.0-rc1 and pinned Mathlib. This is the actual finite algebraic/combinatorial compression portion of the Niu–Jia Emergency Vertex Cover PTAS paper, not an end-to-end formalization of its metric graph geometry or complexity theorem.

## Checked theorem
`EmergencyCompression.uniform_compression` works on arbitrary finite station type V, finite component-index type J, arbitrary edge/obligation type E, cost function V × E → ℝ, and nonnegative original budgets. The hypotheses state the concrete information supplied by Sections 2–3 of the prose graph proof:
- H(k) consists of k heavy stations; residual component budget masses R(k,j) plus heavy budgets total at most S.
- Every deleted edge has an original heavy cover; for each residual component an assigned heavy station has an access bound giving cost at most its original budget plus twice the component mass, and the designated local station has the one-station bound R+q/2.
- The sum of the candidate light maxima q(1), …, q(K) is at most S, as follows for the decreasing original budget list. The threshold H_K≥4/ε² is explicit.

The construction is not assumed. It actually assigns to each station its increased heavy budget if applicable plus the sum of its designated large-component budgets. This uses addition rather than maximum when assignments coincide, which remains feasible and respects the same proved upper cost bound. The support is contained in the union of the heavy set and the image of large-component assignments. No disjointness or injectivity is needed.

For S, ε>0, the theorem constructs a nonnegative vector b covering all obligations, with sum b ≤ (1+ε)S and its positive-support cardinality at most K(1+4/ε). Cardinality is naturally integer; the stated real inequality is the exact bound, stronger than its ceiling. The harmonic threshold is shown attainable by a dyadic growth proof for H_(2^m). Every finite budget-array, arbitrary component assignment, and real parameter allowed by the theorem is covered. The finite bound is not a numerical case check.

Other declarations prove exact budget-sum identity, heavy/local retention, exact support containment cardinality bound, large component count S/τ, arbitrary threshold compression cost S+2kτ+qS/(2τ), harmonic pigeonhole choice kq≤ε²S/4, and optimized τ=εS/(4k). A list service walk with nonnegative edge weights cannot contain a deleted edge if its prefixes of length ≤p exclude all deleted edges; the prefix-length inequality is actually proved from the whole walk length. The latter is the local deletion argument once the graph-specific cost-vs-prefix inequality is supplied.

## Scope
Not checked here: shortest-path expansion to pendant gadgets; diameter and continuous-center merging, rounding to local original vertex; graph derivation of deleted-edge assignment and residual access; sorted budget extraction and input-model bit complexity; support enumeration algorithm; asymptotic claim about all graph instances. Those appear in the accompanying manuscript with independent mathematical audits. The formal theorem's hypotheses are the exact outputs of its geometric reduction, not a premise asserting the compressed solution. No claim that the entire PTAS or source recurrence was Lean-verified. 

## Reproduce
The source can be compiled with `./build.sh` after setting `MATHLIB_ROOT` to the pinned Mathlib checkout, `MATHLIB_DEPS` to pinned dependency checkouts if separate from .lake/packages, and `LEAN_BIN` to the exact executable. The script compiles to a fresh directory and reimports the actual module using Check.lean. All 15 axioms reports are checked against the independent importer. The only axioms are standard propext, Classical.choice, Quot.sound. No admissions, native_decide, or new axioms. Local stdin compilation of exact frozen Full.lean was successful; a root independent replay is required before public release.
