# The Fiala–Golovach Packing Coloring reduction has pathwidth at most five

[Read the two-page note](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

**Question 14:** Packing Coloring is NP-complete on trees of pathwidth at most five, even with a decomposition supplied. Consequently it is para-NP-hard by pathwidth.

This is a structural observation about the original [Fiala–Golovach author-preprint construction](https://iti.mff.cuni.cz/series/2008/376.pdf), and answers [Kim–Lidický–Masařík–Pfender, Question 14](https://arxiv.org/html/1712.08373). Their introduction described the original reduction as having unbounded pathwidth. The note shows that the four literal constructions have width bounds 2, 3, 4, and 5. The entire original NP-hardness reduction is credited to Fiala and Golovach. No sharper minimal hard width or interval-graph classification is claimed.


[Lean: actual pathwidth decomposition and four-stage schema](Lean/SpineSchema/README.md).
