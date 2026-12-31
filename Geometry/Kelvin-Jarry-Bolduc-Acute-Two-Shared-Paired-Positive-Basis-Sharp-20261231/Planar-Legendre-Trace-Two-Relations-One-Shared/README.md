# Stronger planar centered polar bound; two-relation, one-shared exclusion

For the normalized Gale representation of a unit positive basis, let `e` count the excess of distinct extreme rows over kernel dimension, `r` count nonextreme shared occurrences, and `B0 = Σ d_i²` be the residual dimension baseline.

- If `e=2,r=0`, the result improves the planar polar-radius excess to `R² > B0 + 23/2`.
- If `e=2,r=1`, the result establishes `R² > B0 + 209/16`, strictly exceeding the balanced target in the near-maximal regime. All residual multiplicities and arbitrary signed-plane tilt are covered.

The proof strengthens the centered planar polygon law through an exact Legendre allocation inequality; a finite rational certificate then proves its numerical lower bound. The same planar law works on the one-shared slice and a centered two-level mixture. This is a strict structural contribution toward [Jarry–Bolduc Conjecture 2.6](https://arxiv.org/abs/2612.30920), not a full deficit-five solution. The one-relation three-shared branch and all-distinct five-shared cutter branch remain unresolved here.

Files: `paper.tex`, `trig-checker.py`, `trace-checker.py`, `independent-checker.js`, `VERIFICATION.md`.

Predecessors: [lossless Gale canonical representation](https://github.com/blakestone-x/math/tree/a2190aeb428a9f84b7e7a9e2ec9236b3d3b3e3e6), [complete deficit four](https://github.com/blakestone-x/math/tree/224ca3004ac5d9205786226519b369f6862f7e9b), and [five-shared coincidence exclusion](https://github.com/blakestone-x/math/tree/8215fc795adf16cec00b17a22a3de589e8ff3e81). Liu's centered cone-volume law and the classical polygon identities and convex-dual inequality are credited.
