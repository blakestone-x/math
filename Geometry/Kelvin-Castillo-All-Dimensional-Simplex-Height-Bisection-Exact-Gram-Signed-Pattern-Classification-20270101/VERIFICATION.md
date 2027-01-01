# Verification and scope

Proof packet includes the full facet criterion, all-dimensional one-edge rigidity for arbitrary proper cuts of non-height simplices, exact old/new foundation Gram inequalities and their single-interval simplification, complete ternary sign-pattern existence criterion, and robust cycle/complement counterexamples for every d≥4. Theorem statements explicitly allow right dihedral angles, arbitrary positions of zero vertices on the cut, and no equal-volume assumption. The sign criterion concerns existence of some metric realization; individual simplices use the exact Gram interval test.

Supplementary exact rational diagnostic: `node checker.js`.
- m=3: 27 ternary labeled patterns, 0 admissible (negative graph connected, positive graph no isolates), 0 bisectable.
- m=4: 729 patterns, 27 admissible, 27 bisectable.
- m=5: 59,049 patterns, 4,642 admissible, 4,090 bisectable. Zero discrepancies between sign predicates and direct rational inequality intersections.
- The checker evaluates the four old/new combinations separately, not the single-interval shortcut. All integer arithmetic is exact within safe range. For explicit Gram choices M=4m³, connected Laplacian bound explained in paper certifies rank and positivity.

Raw SHA-256:
- checker.js (2205 bytes): 13c314aee0d28e1120008597316a9297e4e7bc0354914cc1a65246261422a781
- checker-output.txt (496 bytes): bb5805ed5aaf14e918b55fce3c320f805124fb450530d9d4b7eeba1bc1945940

The finite check is diagnostic only, not a proof of unrestricted claims. Primary Castillo (December 2026) and Castillo–Smith (July 2026) prior three-dimensional theorems directly verified from current v1 primary full text. Fiedler (2005) Theorems 2.5–2.6 already prove the connected-acute sign-realization theorem and underlying Gram perturbation construction. The novelty screen targets the all-dimensional rigidity, saturated metric and signed-pattern bisection criterion, and strict-dimension counterexamples, not the underlying sign construction. Exact repository, recent and older literature screens do not constitute absolute priority; no proof of external acceptance or full higher-dimensional decomposition theory is claimed.

