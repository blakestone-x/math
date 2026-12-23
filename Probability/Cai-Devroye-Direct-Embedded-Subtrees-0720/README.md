# Largest complete embedded subtrees of conditioned Galton–Watson trees

**Status: independently internally audited theorem answering the 2017 question under stated offspring-law hypotheses.** Novelty remains provisional; not formal Lean verification or external peer review.

[Cai–Devroye's final question, printed p. 610](https://arxiv.org/abs/1602.03850), concerns complete r-ary subtrees obtained by deleting entire hanging subtrees but retaining edges. The proof gives a four-consecutive-integer localization of their maximum height for every nondegenerate critical finite-variance offspring law admitting r children. An inverse threshold b_n is defined by exact root-success recursion: the maximum height lies in [b_n−2,b_n+1] with probability tending to one.

A stable-domain extension gives a deterministic bounded-width localization. Finite r-th moments yield height asymptotic to log_r log n; a regularly varying offspring tail of index α>1 yields log_min(r,α) log n. Height determines the complete subtree size exactly. All assertions are along admissible conditioned sizes. Arbitrary finite-mean laws outside the stated hypotheses are not covered, nor are topological embeddings permitting contractions.

[Paper PDF](paper.pdf) · [LaTeX source](paper.tex) · [Cold audit](AUDIT.md) · [Prior-art gate](PRIOR-ART.md) · [Checksums](SHA256SUMS)

Reproduction: run pdflatex paper.tex twice with standard TeX Live.
