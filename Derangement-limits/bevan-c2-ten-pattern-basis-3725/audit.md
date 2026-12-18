# Independent audit and exact finite replay

The all-size witness theorem was reconstructed independently using nested left/right cut intervals as well as the direct first-right-cut proof in this packet. Both show the required proximity of the two obstructing pairs to the cuts. Checked individually infeasible columns, empty prefix/suffix edge cases, rank standardization, the coverage of every cut in the induced witness, and both strict separation orientations.

A complete exact check through size eight is sufficient specifically because of the witness bound. The dependency-free exhaustive checker in this packet lists exactly ten minimal nongriddable permutations, one of size four, five of size five and four of size six. Independent search and checking of all single deletions gave the same result. This is a proof with a finite computational step, not a guess from a finite prefix of the class, a Lean formalization, or outside peer review.

[Albert–Brignall (2016)](https://arxiv.org/abs/1511.00473) already established finite basing and its relative juxtaposition framework. [Bevan's PP25 slide, PDF p. 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27) lists a conjectured basis of size ten for this exact orientation. On 2026-12-18, targeted searches by the ten permutations and class did not locate an earlier exact proof; no priority guarantee.
