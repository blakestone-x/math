# Verification evidence

Two independent mathematical reviews reconstructed the hardness reduction (maximality of every host-node clique, fallback loss for an absent group, exact paired range penalty, candidate uniqueness, and private witnesses in the converse), the multiway comparison refinement giving at most five leaves per vertex subtree, and the XP algorithm (global-subtree bound, private-witness enumeration, compressed interval-cover equivalence and the last-two-interval recurrence).

## Exact diagnostics
Run `python verify.py` using Python's standard library. The log records 30 generated nontrivial reduction instances (26 yes, four no), 287,296 candidate-subset completions, 62,148 actual marker-clique maximality comparisons, and 600 interval-cover dynamic programs compared against brute-force minimal covers. For a fixed candidate subset the diagnostic uses the canonical completion on private arms: when a group is selected, replacing a selected fallback by all suffix singletons increases cardinality and preserves all candidate witnesses, since the fallback covered only its private arm. This justifies exhausting the candidate subsets instead of enumerating all the numerous local singleton selections. Actual bitset private-witness tests check the completions. The finite tests are separate corroboration of the general proof.

## Primary sources and prior checks
- Milanič–Uno arXiv:2309.14103v4: general chordal NP-hardness, previous class algorithms.
- Jaffke–de Lima–Nikabadi, MFCS2026.99: interval and rooted-directed-path algorithms; their §5 Q2 is simultaneous interval number, not leafage. The proof here does not claim that question resolved.
- Gollin–Hanaka–Köhler–Milanič–Uno arXiv:2610.04917v2: solution-size parameter W[1]-hardness, distinct.
- Habib–Stacho, ESA2009: minimum-leaf clique tree computable in polynomial time, actual author PDF pp2,11.
- Historical/current exact leafage and fixed vertex leafage five searches found adjacent primary antecedents above but no matching structural classification. Current own-repository earlier UCT packets address simultaneous-interval XP and directed path/strongly chordal scope, not this leafage theorem. Live registry direct UCT query produced no matching entry. Classical Helly and interval private-witness ideas credited.
