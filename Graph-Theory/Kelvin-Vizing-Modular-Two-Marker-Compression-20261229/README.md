# Two-marker compression of modular graph substitutions in Vizing’s conjecture

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For an isolate-free graph skeleton Q with arbitrary nonempty graph modules substituted for its vertices, compress each module to a single marker or two independent markers according to its intrinsic target domination cost. The theorem preserves the one-factor target domination number and **cannot increase the required dominating-set size when compressing either factor of a Cartesian product with any arbitrary graph**. The same local map transfers all-target fair reception groups.

Two consequences for [Vizing’s domination conjecture](https://en.wikipedia.org/wiki/Vizing%27s_conjecture):

- Vizing’s inequality holds for all arbitrary module substitutions into distance-hereditary skeletons, using Kurz’s all-target fair reception result.
- A minimum-order counterexample could have no nontrivial proper module other than an independent twin pair.

The ordinary generalized lexicographic product domination-count formulas are prior; the new scope is product monotonicity and the fair-reception lift. Earlier Gözüpek–Hujdurović–Milanič, Nowakowski–Rall and generalized lexicographic work credited, [Kurz 2612.06756v1](https://hexagonmath.org/2612.06756v1) full primary PDF and pinned [Lean source](https://github.com/jameskurz-filecoin/math/blob/5625e7bdd671ea602bf674dce88b0d23e77ab225/lean/vizing/Vizing/DistanceHereditary.lean) subsequently inspected; equivalent fair-reception convention, constructive distance-hereditary and false-twin lemmas credited. Lean module not rebuilt. No full Vizing conjecture claim. Two independent audits passed. Run `node checker.js` and `node independent-checker.js` for exact diagnostics.


**Reviewed companion:** [Fair-reception deficit reduction and trace-two optimum](Fair-Reception-Deficit-Reduction/README.md) proves exact all-target to full-target reduction under pendant paths (≤3n vertices) and optimal trace-two targets in any finite graph. Kurz Problem 4.2 remains open in general.
