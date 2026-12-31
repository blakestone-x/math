# Verification

December 31, 2026.

- Primary source: Ma–Yang arXiv:2612.48075v1, Section 3 and Lemmas 2–4, checked for exact witness quantifiers, three types of mandatory cross edge, active-path criterion, anchor incidence, and source order formula.
- Root independent mathematical audit: PASS for the complete positive-integer result, including empty and full core-label cases and preserving individual matching edges. Fresh independent cold mathematical review: FULL PASS, all integer parameters and mandatory-edge cut, source attribution checked.
- Exact finite corroboration: `node checker.js`. Every deletion subset is examined on five toy lifts; disconnected-cut counts 23, 1,143, 37,379, 303, 107,939; equality-cut counts 7, 19, 43, 22, 52. Each of 21 designated matching edges individually deleted and violating cuts found.
- Prior search: recent arXiv (rolling 90-day) plus older fixed-toughness/product queries surfaced Ma–Yang (t=1), Hasanvand, the December 2 Gaiser result (variable t), and special-class/ordinary-product work. No matching fixed-all-positive-integer theorem located. Root checked exact current repository main and categories for overlap. No absolute-priority claim.
- This is a deductive proof with finite corroboration, not a formal proof-assistant certification or external review.
- Fresh independent exhaustive checker: `node independent-checker.js`; 324 base graphs considered, 196 1-tough, 1,584 anchor selections and lifts, 5,036,068 disconnected cuts, 19,568 tight cuts, and 6,336 individual mandatory-edge cut certificates. All PASS.
