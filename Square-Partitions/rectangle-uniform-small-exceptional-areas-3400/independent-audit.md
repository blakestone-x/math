# Independent audit: uniform small exceptional areas

**2026-12-17 · PASS for the stated scope.** Internal analytic and reproducibility review. The two parameter ranges are sufficient, not asserted sharp. In a crowded configuration the theorem supplies strictness, not the exact perimeter. This is not external peer review or a formal proof.

Frozen SHA-256 hashes:

* `theorem.md`: `7a1a62a662408b82c14207101a4f4063c35f216e2e0eb9955fdffa1c2a161bf3`
* `check.mjs`: `a4147e19d4f965d53d74914228425ffd2a95ea982f969cd59010ac8e76a893bc`

The inputs are the finite regular representative from 2673 and the cap calculation from 3352, not an assertion that chambers of an arbitrary competitor are regular. Existence permits carrying out the lower-bound and rigidity arguments on a minimizer.

## Checks beyond the guard

1. **Componentwise projection and flux.** A connected open chamber has positive slice length at every height in its open projection interval. Incidence, in contrast, implies membership only in the two *closed* projections. The affine tests extend continuously and have zero flux on any exterior wall met by the chamber. Summing the divergence identities yields the stated positive area term with each internal edge counted once. The horizontal projection counts all jumps on generic sections, including repeated chambers and the single-run case. Horizontal interfaces contribute zero to that projection but not to the flux; (3) applies at their projected endpoint heights as well.

2. **Adjacency and signs.** Each short projection has length strictly less than \(\beta\). Thus adjacent midpoints have separation strictly less than \(\beta\), even when the closed projections meet in only one point. Skipped classes in (8) have separation at least \(\beta\), including the two extreme middle neighbors \(L_3,R_3\) at \(\beta=1/8\). Same-sign tests use \(H\le h(|q|)\). For opposite signs, the negative side of each lower bridge allows positive magnitudes of its own and both neighboring lower classes. Reflection gives the upper check. The middle charge handles either neighboring sign with \(a=.40\), and two middle charges are compatible by concavity of \(p\). No restriction on horizontal ordering or chain length is used.

3. **Ordinary components.** In row A the charge \(D_Q\) allows all opposing magnitudes, and its integral is strictly above \(1/12\). In row B a negative magnitude exceeding \(.48\) must have closed projection entirely above \(.968\); the reflected strict statement holds at \(.032\). Thus the choice at the precise transition heights is safe. For chambers near both walls, the marked-band penalty is at most \(.032k\cdot .52\); testing the lower expression at \(w=1,\ T=1-.032k\) is valid by the two strict derivative signs. Every short ordinary projection pays strictly above the appropriate lower bound. A label with no full projection therefore pays strictly over one; any additional chamber beside a full projection costs positively. This proves the one-chamber conclusion in both rows without assuming an ordinary label is present everywhere beforehand.

4. **Rigidity.** Equality forces one wall chamber for each exception, one full-projection chamber for each ordinary label, and no repeated runs at generic occupied heights. The endpoint deduction rules out an outermost exceptional run. Two wall chambers on the same side have strictly incompatible equality normals at every interior interface height; opposite walls have separated projections. Ordinary interfaces are vertical. The normal law for the remaining flanks excludes horizontal tangencies, short-end contacts and triples strictly before the terminal projection height. Hence the two flanks have fixed distinct neighbors and a constant midpoint, and their width vanishes at the apex. Integration gives (2). In the common vacant band, which is a consequence of equality rather than an assumption, the ordinary order is fixed. Crossing one or more simultaneous apex heights changes only the inserted exceptional runs. Two caps in a single slot would require repeated ordinary runs or an exceptional–exceptional edge. Existence thus yields strictness whenever slots are insufficient.

## Computational cross-check

A direct execution of the frozen JavaScript as a Node module returned:

```
PASS: four bridges, ordinary charges and two end-band minima.
```

I checked that the integer square-root enclosures are applied on the correct sides, the panel nodes are exactly representable, and the concavity lower bound also applies to the minimum in (10). An independent Python calculation with rational arithmetic and integer square roots reproduced the seven floor numerators at 16 panels. Repeating with 48 panels, scale \(10^{12}\) and \(Q<.866025403785\) gave the respective lower numerators in millionths
\[
       641617,\ 634091,\ 648383,\ 621493,\ 90102,\ 270265,\ 111212.
\]
The two lower endpoint values in (11) exceed \(1.00369\) and \(1.08986\), respectively. The numerical checks support only the elementary inequalities; the classification uses the analytic steps above.
