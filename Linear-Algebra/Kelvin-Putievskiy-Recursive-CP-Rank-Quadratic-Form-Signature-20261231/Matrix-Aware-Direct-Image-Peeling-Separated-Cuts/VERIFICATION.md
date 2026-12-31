# Verification

## Mathematical audit

Two independent cold reviewers verified the matrix-aware vertex-removal and separated-cut closures, including the scalar equality argument, direct crossing block, one-side-edgeless case, generic independent-port example, greedy peeling, and recursive all-field formula. The earlier matching-cut quotient/Sylvester proof and standard substitution are explicitly credited. The bound is analytic, not inferred from sampled ranks.

The separated-cut example is structurally strict: two four-cycles with 16 crossing edges have triangles, and every vertex has two coincident internal image lines (no eligible initial deletion); each vertex's four crossing images are independent. The matching-cut criterion alone cannot split any triangle. The matrix-sensitive cut applies, so the full graph's fixed family has edge sum 24 and exact rank 24 in the displayed full-image case.

## Exact executable evidence

- `python checker.py`: 108 generator cases, 36 each complete independent ports, one-side independent bipartite ports, and strict separated cuts; 12 singleton scalar matches, 12 mismatches, 48 whole-field scalar sets, 36 local-defect cases. 324 modular block-scaled constructions, 108 zero significance sums. All 24,273 expanded sparse coefficient records checked, retaining 24,088 nonzero target records. Unlike a sampled coefficient test, the checker expands every nonzero product coefficient and compares complete sparse dictionaries. It checks eligibility/cut directness exactly. This is a constructive upper-bound test, not a generic tensor rank oracle.
- `node rank-triangle.js`: enumerate all 343 nonzero simple tensors in the 3×3×3 ambient over F2; exact rank-at-most-two reachable set size 43,562. Test all 128 scalar/singleton profiles of a fixed triangle with independent rank-one endpoint ports; none rank ≤2, exactly 64 rank three and 64 rank four. Rank≤3 decision is exact by XOR of one simple tensor and the full rank≤2 set. Every rank-four case has explicit four-term reconstruction. Zero failures.

## Sources and priority

Putievskiy arXiv:2612.48704v1, Remark 7.10 and Conclusion. Classical substitution credited to Landsberg–Michałek Prop. 3.1, Swernofsky ECCC 2018/086 §2.2 and Shitov viXra:2307.0100v1 §4. The exact graph-only matching-cut theorem is the preceding immutable companion; no claim that its proof method is independently new here. Recent and older targeted searches did not find this matrix-sensitive exact certificate. The known W3⊗W3 rank-eight result (arXiv:1705.09379 and 1708.08578) is cited only as scope boundary. No external review or exhaustive priority claim.

Two additional independent nonauthor final manuscript fidelity checks passed (formal and fresh). The coordinator independently reran both exact checkers with matching stdout and inspected the five-page PDF. Pinned predecessor citations do not alter the mathematical theorem.
