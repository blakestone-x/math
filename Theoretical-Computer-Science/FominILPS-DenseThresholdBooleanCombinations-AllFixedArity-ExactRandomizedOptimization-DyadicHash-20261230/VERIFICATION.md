# Verification and source scope

- The true/false/unknown conservative rank-block recursion extends the prior interval-union manuscript, which adapts Chan's [moderate-dimensional dominance counting](https://tmc.web.engr.illinois.edu/high_ors3_17.pdf), Section 3.
- The terminal search uses Alman–Chan–Williams [arXiv:1608.04355v1](https://arxiv.org/abs/1608.04355), Theorem 1.4, for randomized exact Hamming farthest/nearest neighbors in logarithmic and moderately growing dimension.
- Impagliazzo–Paturi–Schneider [FOCS 2013](https://arxiv.org/abs/1212.4548) treats linear-wire depth-two threshold circuits. Impagliazzo–Lovett–Paturi–Schneider [arXiv:1401.5512](https://arxiv.org/abs/1401.5512) treats dense 0–1 ILP with linearly many inequalities. Both are antecedents; the present optimization theorem concerns a linear number of bounded-arity Boolean combinations of dense threshold/interval predicates, not necessarily a linear wire count.
- Bounded integer violation penalties are allowed; arbitrary binary weights on the top gate/penalty sum and deterministic exact optimization are outside the theorem's scope.

## Exact diagnostic

Run `node verify.js`. It checks disjoint dyadic-box membership, one-sided hash costs, and equality whenever no false-prefix collision occurs, on ternary true/false/unknown status tables and nonmonotone constraints. The recorded overcounts deliberately use tiny hash alphabets to stress collisions. They are conservative as required. The diagnostic verifies the local identity, not the probability tail, fast-search implementation, or full asymptotic time theorem.

See [verification.log](verification.log).
