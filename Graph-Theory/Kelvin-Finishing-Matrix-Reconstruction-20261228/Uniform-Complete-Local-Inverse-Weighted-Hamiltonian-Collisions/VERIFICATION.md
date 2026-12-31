# Verification

## Scope and prior work

The source is Philip Weiss's MathOverflow question 519774 (December 2026), which specifically concerns connected simple unweighted graphs. Lovász–Winkler (1993) established the uniform cycle/complete graph result; Buchanan–Horn–Rombach arXiv:2209.08079v2 addresses the outgoing-uniform directed case. Idnani–Salem arXiv:2610.15115v1 gives homogeneous biased-cycle forward probabilities. The earlier companion papers establish cut-row, small-boundary, cycle-support inverse and reversible spectral results. These are explicitly credited. No new unweighted collision, global inverse, or all-dimensional reversible counterpart is claimed.

## Analytical verification

Independent analysis checked the inclusion-exclusion identity, killed-chain continuity at irreducible boundary supports, exact first derivative and all three invariant tangent eigenvalues, positivity of the local complete inverse chart, continuum of distinct nonuniform matrices for each proper Hamiltonian support, and the four-state symmetric regular Klein-four construction.

## Exact diagnostics

The author checker uses BigInt rational operations. It independently sums the differentiated Dirichlet equations over each subset and tangent-basis state pair, then compares with the closed-form Jacobian. Every tangent basis vector was included for n=4 through 8.

Actual execution:
```json
{"bases":130,"entries":5274,"subsets":233376,"result":"PASS"}
```

These finite checks supplement, not replace, the analytic proof for all n. No external peer review or proof-assistant formalization is asserted.

Fresh independent analytic PASS and independently implemented rational diagnostic over n4..9 checked 9,810 entries; root independently reconstructed all proof and replayed both checkers, exact author 130 bases/5274 entries/233376 contributions also matched. Root plus fresh analytical PASS.

Five-page manuscript compiled twice and visually inspected. Final current-main and 90-day plus older source gate before release, external priority provisional.
