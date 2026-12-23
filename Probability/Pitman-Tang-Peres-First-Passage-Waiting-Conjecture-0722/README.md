# Peres's first-passage pattern waiting-time conjecture

**Status: complete proof of the published order conjecture, independently internally audited.** Novelty remains provisional; not formal Lean verification or external peer review.

Pitman and Tang (2015), [Conjecture 1, equation (30), printed p. 65](https://www.columbia.edu/~wt2319/Patterns.pdf), attributed to Yuval Peres:

For a simple symmetric random walk, wait for an n-step window that first reaches a negative level at its last step, where the level divided by √n tends to a fixed negative number. We prove that its expected detection time is bounded above and below by positive constants times n log n. This holds for every admissible endpoint sequence, including the original parity correction.

The proof combines exact overlap geometry (credited to Pitman–Tang), a second-moment upper bound, and a ladder-time renewal argument controlling clusters of occurrences. This fully addresses the order conjecture. The stronger question of an exact asymptotic constant is not asserted in this packet.

[Paper PDF](paper.pdf) · [LaTeX source](paper.tex) · [Cold audit](AUDIT.md) · [Prior-art gate](PRIOR-ART.md) · [Checksums](SHA256SUMS)

Reproduction: run pdflatex paper.tex twice with standard TeX Live.
