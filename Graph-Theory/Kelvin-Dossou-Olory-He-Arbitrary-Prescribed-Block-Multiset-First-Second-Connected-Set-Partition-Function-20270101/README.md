# First and second connected-set partition-function maxima for arbitrary prescribed graph blocks

Exact first and second distinct largest values, and all attaining configurations, among connected finite simple graphs with a fixed multiset of nontrivial blocks, at every positive size activity. Blocks may be asymmetric, not just cycles or cliques.

The maximum is a common-vertex bundle using a maximizing root in every block. The runner-up is either a bundle with one nonmaximal root, or a two-center graph using one central block and attaching one smallest-rooted-count external block at the second port. Explicit competing deficits use only local single- and double-root partition functions. The description includes every tie, degenerate one-/two-block case and finite algebraic activity phases.

**Prior:** Zixuan He [WRS-P003508-v1](https://worldresearchstate.com/research/papers/WRS-P003508/v/1/) already solves the second-extremum cactus problem given order and cycle count. We stopped that duplicate and extended the inverse-rank mechanism to arbitrary prescribed blocks, including asymmetric roots and positive activities. The ordinary gluing/strict reattachment and first-rank tools of Dossou-Olory–Alghafri–Gnonlonfoun, and He's other exact extrema, are credited. No second-minimum, general varying-cycle-budget or absolute priority claim.

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact diagnostic](checker.js) and [output](checker-output.txt).

Replay the standard JavaScript checker using `node checker.js`. It is a finite check against direct connected-subset enumeration, not the proof.