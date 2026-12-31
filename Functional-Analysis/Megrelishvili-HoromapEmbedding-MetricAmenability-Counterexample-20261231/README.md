# An embedded horomap does not guarantee metric amenability

A negative answer to the embedding-sufficiency clause of Question 15.66 in Michael Megrelishvili's *Topological group actions and Banach representations*.

The counterexample is a countable bounded complete uniformly discrete metric space built from the free group on two generators and one fixed basepoint. Its horomap is a topological embedding, but its affine horocompactification has precisely one fixed point: the image of the basepoint. A twelve-word signed functional proves the obstruction exactly.

The known positive conclusion for amenable groups is included for comparison. This does not classify all metrically amenable actions or affine extreme points.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Technical verification](VERIFICATION.md)

**Formal proof:** [Lean 4 counterexample, exact metric and fixed-locus theorem](Lean/README.md). The bundled `q1566_counterexample` proves the original embedding-sufficiency counterexample with the pointwise topology and closed convex hull.
