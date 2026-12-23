# Forest growth limits for covered patterns with bounded free ranks

This extends the [covered triple-pair theorem](https://github.com/blakestone-x/math/tree/56a6c9f37e20588cb774f0a7506ada4fc22fe74b/Combinatorics/Ren-Covered-Triple-Pair-Monotone-Colored-Forest-Stanley-Wilf-Limits-0810) to a different broad family of covered forbidden sets.

**What is proved:** the normalized rooted-tree and rooted-forest exponential growth limits exist and agree if the set contains either `312` or `321`, together with a least-first increasing pattern and a least-first pattern whose suffix decreases. The two suffix lengths may be any integers at least two. The value-complement family has the same result. Extra forbidden patterns can have arbitrary lengths; existence also holds for infinite sets.

The proof treats one path colour as monotone and the other as freely ordered but bounded in its number of occurrences along a path. It gives a general finite-state weighted growth theorem, not a collection of finite-size examples.

Example genuinely beyond the earlier triple-pair result: `S = {312,1234,1432}`. This is covered, contains no least-first triple, and need not have bounded tree height.

**Effective rate approximation:** for finite forbidden sets in this family and the preceding triple-pair family, the common rate is a computable real. The new lower-rate certificate is combined with the prior general upper certificates of [Zixuan He, WRS-P007601-v1](https://worldresearchstate.com/research/papers/WRS-P007601/v/1/). The result is not a claim of a new general upper-bound method, efficient complexity, or computability for infinite bases.

**Still open:** arbitrary covered sets outside these restrictions, many exact rate values, and the separate stronger ratio and asymptotic conjectures.

- [PDF](paper.pdf) · [LaTeX](paper.tex)
- [Independent internal mathematical audit](audit.md)
- [Prior-art scope](prior-art.md)
- [SHA-256 manifest](SHA256SUMS.txt)

Primary problem: [Michael Ren, arXiv:2310.02499](https://arxiv.org/abs/2310.02499), Conjecture 1.1; [Garg–Peng, arXiv:2005.08889](https://arxiv.org/abs/2005.08889), first portion of Conjecture 7.2.

Proofs are deterministic and analytical, with no reliance on numerical solvers. Rebuild using `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice. Internal independent mathematical audit is not external peer review or Lean formalization; priority remains provisional.
