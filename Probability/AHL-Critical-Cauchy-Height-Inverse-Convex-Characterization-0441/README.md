# Critical Cauchy trees: exact inverse characterization for slowly varying height scales

**Result.** For a positive slowly varying scale Λ growing faster than log n, height/Λ(n) → 1 in probability for a size-conditioned critical Bienaymé tree with a local Cauchy offspring distribution if and only if t ↦ Λ(e^t) is asymptotically equivalent to a positive convex increasing function on a tail. The proof constructs a critical offspring law with all probabilities positive from every such representative.

**Source question.** Addario-Berry, Donderwinkel and Kortchemski, [Critical trees are neither too short nor too fat](https://arxiv.org/abs/2311.06163), Theorem 1.3 and Section 6 Question 4. The prior height limit theorem and centering are explicitly credited. This exact inverse characterization applies to their local Cauchy class, not all critical offspring laws. It avoids replacing the correct height integral's upper limit by n.

[Read the proof (PDF)](proof.pdf) | [LaTeX source](proof.tex) | [Independent internal cold audit](audit.md).

**Relation to earlier work.** The earlier 0418 research packet gave a negative example for the unrestricted proposed local-Cauchy inverse scale assertion. This new theorem gives the full iff classification in the same local Cauchy setting, not merely another counterexample.

**Status.** Complete analytic theorem in stated class, independently internally audited December 23, 2026. External peer review and priority remain outstanding. Targeted prior search found related height asymptotics but no matching inverse characterization. No computational evidence is required.

**Reproduce.** Compile `proof.tex` twice with `pdflatex -interaction=nonstopmode -halt-on-error proof.tex` in a normal LaTeX distribution with amsmath, amssymb, amsthm and geometry.

**Joint companion:** [Exact local-Cauchy joint height-width inverse characterization and normalized product interval](../AHL-Critical-Cauchy-Joint-Height-Width-and-Product-Interval-0446/README.md), strengthening separate inverse height results.
