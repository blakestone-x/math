# Every closed communication class and exact class-entry probabilities

In the [Wu–Kang–Jia finite linear reaction model](https://arxiv.org/abs/2610.11443), classify every closed communicating class (including nonpositive recurrent classes) without spectral assumptions.

- Boolean extinction reachability identifies immortal species. Immortal counts and induced SCC rank are irreversible.
- Admissible immortal token blocks conserve their totals and feed only mortal species unable to reach immortality. Every closed class has fixed block totals and arbitrary active mortal descendants.
- Individual class-entry probability is the exact coefficient of a support-specific marked branching PGF.
- Finite inclusion–exclusion evaluates total probability of entering any closed class; rational rates give a real algebraic computable number.

General class algorithms and Petri-net reachability are prior: [Gupta–Khammash 2018](https://doi.org/10.1137/17M1134299), [Xu–Hansen–Wiuf](https://arxiv.org/abs/2006.09802), [Xu endotactic 2026](https://arxiv.org/abs/2601.00176), [Esparza 1997](https://www.mimuw.edu.pl/~sl/teaching/13_14/ATW/LITERATURA/bpp.pdf). Classical branching generating functions are likewise credited. We do not assert a first general class algorithm or classify recurrence subtypes in this paper.

[Manuscript](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md).

- [Lean Boolean extinction and immortal-token core](lean/README.md): 18 independently compiled and imported declarations; full CTMC class theorem prose.
- [Recurrence classification companion](../AllClosedClassRecurrence/README.md).
