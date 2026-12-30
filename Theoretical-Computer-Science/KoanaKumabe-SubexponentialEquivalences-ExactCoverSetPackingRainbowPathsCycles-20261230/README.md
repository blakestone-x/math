# More problems exactly as hard as FPT = W[1]

Koana–Kumabe ([arXiv:2612.10657v1](https://arxiv.org/abs/2612.10657v1)) ask for further exact subexponential equivalences. The following each admit a deterministic subexponential parameter algorithm **if and only if FPT = W[1]**:

* Exact Cover and Set Packing by universe size.
* Set Packing by requested packing size times maximum set size.
* Rainbow s–t Path (including shortest and all-colors variants) and Rainbow Cycle (including all-colors) by palette size, even on series-parallel graphs and acyclic digraphs for paths.

The proof combines a logarithmic-universe bit-incidence construction with the source's monotone circuit theorem. Gadekar's 2024 compact set-packing reductions are credited. No unconditional subexponential claim.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)
