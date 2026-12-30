# Odd-order tetravalent distance-magic candidates: modular exclusion and exact kernel

**Status:** internally independently audited proof and exact finite spectral certificate; external priority and peer review provisional.

Rozman–Šparl ([arXiv:2612.46977v1](https://arxiv.org/abs/2612.46977), §4) ask whether a connected tetravalent vertex-transitive graph of odd order can be distance magic. Their singular 10,125-vertex nonabelian Cayley graph is a specific candidate.

This work contributes:
- A uniform modular obstruction: every tetravalent Cayley graph on an odd-order group with abelian quotient by a normal (p)-subgroup is nonsingular modulo that odd prime (p).
- For the specific 10,125-vertex candidate, exact adjacency nullity 24; the full kernel separates every vertex pair. In particular, it contains an integer-valued harmonic vector with distinct entries and sum zero.
- An integer three-array additive decomposition of each layer's kernel values, isolating a remaining combinatorial constraint.

**Not a solution to distance magic:** distinct centered integer values need not be consecutive. We do not claim the source's Questions 4.1 or 4.3 are solved, or a complete classification for Problem 4.2. Source singularity and previous abelian/prime-power exclusions are prior.

Read manuscript.tex and VERIFICATION.md. Run `node checker.js` and `node independent-checker.js` to reproduce the exact finite certificate (no floating arithmetic or data downloads).


[Compiled manuscript](manuscript.pdf).

[Exact 24-variable consecutive-label factorization](Consecutive-Label-Factorization/README.md): equivalent bounded integer Laurent identity and necessary restrictions; existence remains unresolved.
