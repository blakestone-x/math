# Graphical symplectic matroids of cactus graphs: exact representability over all fields

**Status:** original analytical classification, with two independent internal mathematical audits. Priority is provisional; not externally peer reviewed or Lean-verified.

For Chow’s graphical symplectic matroid of any finite cactus multigraph, count the distinct vertices of a cycle through which another cycle can be reached outside it (its *active ports*). The exact condition in characteristic two is at most one active port per cycle over `F₂`, or at most two over any larger field. The construction gives a sparse explicit isotropic representation and a linear-time graph decision criterion. Ganguly’s existing theorem settles the remaining characteristics: every non-loop cycle must have length two.

A simple nine-vertex cactus answers the obstruction part of Ganguly’s Question 9.1 negatively: it has no characteristic-two representation, but no forest contraction has a rigidly linked cycle pair. The same classification also gives simple-cactus counterexamples to both closure laws of Question 9.2. The literal multigraph Question 9.2 and its looped triangle obstruction were already refuted by the Omega Institute in November 2026; these are explicitly credited. No unrestricted characterization in Question 9.1 or complexity resolution in Question 9.3 is claimed.

- [Manuscript PDF](manuscript.pdf) and [LaTeX](manuscript.tex)
- [Exact checker](checker.js) (run `node checker.js`)
- [Verification and priority scope](VERIFICATION.md)

Source: [Ganguly, arXiv:2611.01241v2](https://arxiv.org/abs/2611.01241v2). Prior: [Omega Institute’s Question 9.2 result](https://the-omega-institute.github.io/trureturing-mdbook/Problems/ganguly-2026-graphical-symplectic-joins.html).
