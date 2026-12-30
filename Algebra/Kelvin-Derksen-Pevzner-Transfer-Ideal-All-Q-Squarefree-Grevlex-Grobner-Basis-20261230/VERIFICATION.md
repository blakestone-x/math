# Verification

Two nonauthor analytical reviews independently reconstructed and passed the full theorem: incidence presentation, scheme-theoretic minor containment, swap comparison including e_0=1, bounded support and column selection, arbitrary-field birationality by resultant specialization and gcd descent, weighted Hilbert leading coefficient, and equality via reduced equidimensional coordinate components.

Both reviews also verified the prior-art specialization of Conner–Michałek–Schindler–Szendrői Theorem 4; no first-solution claim for the determinantal equality is made.

## Exact diagnostics

- Original JavaScript checker, executed in V8: p=2..7 and q=1..5, 30 parameter pairs; 47,236 minimal support gap compositions; 411,996 antidiagonal index identities. For q≤3, p≤6, 372 selected minors and 3,456 nonzero permutation terms checked for unique ordinary grevlex antidiagonal leading term. 1,450 BigInt weighted rising factorial identities (p=2..30, q=1..50).
- Independent Python checker: 969 minimal supports and weighted coefficient identities with p=3..6, q=2..4, pq≤22.
- The second nonauthor reviewer supplied an independent analytic reconstruction; no claimed numerical replay by that reviewer.

These exact finite diagnostics are not a computer algebra elimination or a formal theorem-prover verification. The manuscript's proof supplies the universal claim. External expert acceptance and absolute priority are not asserted.
