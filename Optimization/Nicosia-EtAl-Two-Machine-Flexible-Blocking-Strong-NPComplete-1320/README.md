# Strong NP-completeness of two-machine flexible blocking flow shops

This paper answers the two-machine, unfixed job sequence, blocking-and-flexibility row left open in [Nicosia et al., Computers & Operations Research 184 (2025) 107219](https://doi.org/10.1016/j.cor.2025.107219).

**Theorem.** Makespan feasibility for two-machine FIXB is strongly NP-complete even for strictly positive integral operation durations, identical duration on both eligible machines, and a common job template (one mandatory first and last operation, and the same number of shiftable intermediate operations). The shiftable-operation count may grow with the instance. Not a claim about three-machine fixed order, constant shiftable count, preemptive or hybrid models.

- [Paper (PDF)](paper.pdf) and [LaTeX](paper.tex)
- [Prior-art gate](PRIOR-ART.md)
- [Matroid exact mathematical audit](AUDIT-MATROID.md) and [Peres exact mathematical audit](AUDIT-PERES.md)
- [Independent supplemental core replay](check-core.py), with direct permutation/split exhaustive enumeration, and [full uniform-template replay](check-uniform.js), direct scheduling dynamic programming including every added split.
- [Replay details](REPLAY.txt) and [SHA-256 manifest](SHA256SUMS)

The proof is analytical, not a conclusion drawn from finite tests. This is internally verified research, not external peer review or a Lean formalization. Priority remains provisional, and no industrial performance claim follows.
