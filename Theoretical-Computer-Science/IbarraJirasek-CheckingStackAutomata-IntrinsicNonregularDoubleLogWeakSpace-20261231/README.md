# A nonregular stack language of intrinsic double-logarithmic weak space

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

An explicit nonregular language has optimal weak-space order **Θ(log log n)** across checking, non-erasing and unrestricted one-way stack automata:

- A checking stack automaton recognizes it with exact-length weak space Θ(log log n).
- Every stack automaton recognizing the same language has nondecreasing weak-space envelope Ω(log log n), even if it can erase and resume writing.

The forbidden words are exact binary-counter tableaux with binary bit addresses, plus optional padding. Read-only discrepancy detectors accept every noncanonical word with very little space. A finite-prefix distinguishability argument then forces doubly exponentially many states in any height-capped finite automaton, yielding the matching intrinsic space lower bound.

This extends our [sharp double-logarithmic result for regular-language stack automata](https://github.com/blakestone-x/math/tree/d7e749f8dba228e4c9c9bc6d9b30582352e8fc43/Theoretical-Computer-Science/IbarraJirasek-CheckingStackAutomata-SharpDoubleLogWeakSpace-RegularLanguages-20261231) and supplies an explicit exact language-level intermediate order in the classification discussed in [Ibarra–Jirásek–McQuillan–Prigioniero, §5/Table 2](https://arxiv.org/abs/2212.00891). Earlier addressed-counter weak-space results by [Bednárová–Geffert–Reinhardt–Yakaryılmaz](https://arxiv.org/abs/1405.2892) and the classical sub-double-logarithmic regularity theorem are credited. No first existence claim for nonregular low-space stack languages is made.

The lower bound for arbitrary recognizers is for the nondecreasing measure and this specific language, not every nonregular language.
