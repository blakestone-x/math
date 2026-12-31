# The sharp double-logarithmic weak-space gap for regular-language stack automata

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

A one-way checking stack automaton can have exact-length weak space **Θ(log log n)** even when it accepts every input word. This is the sharp smallest unbounded nondecreasing weak-space envelope among all one-way stack automata accepting regular languages.

The mechanism uses a binary counter whose bit addresses are themselves binary words. A short read-only stack can expose discrepancies at truncated addresses, while a fully consistent sequence forces a prescribed stack height and has doubly exponential length. Optional padding yields the exact pointwise bound for all large input lengths.

This strengthens the [rational-power spectrum and sharp unary logarithmic gap](https://github.com/blakestone-x/math/tree/78bf0ac01f92a67fa624f8e0deefd4b75b6df9c2/Theoretical-Computer-Science/IbarraJirasek-CheckingStackAutomata-RationalWeakSpaceSpectrum-SharpUnaryLogarithmicGap-20261231), and refutes the square-root lower gap and discrete weak-space order conjectures in [Jirásek's 2026 thesis, Section 4.9, p. 88](https://harvest.usask.ca/server/api/core/bitstreams/8cc24274-9187-49e0-be43-406b9b6c4a23/content).

Scope: machine-level weak space, with the universal lower bound restricted to regular accepted languages. No minimum over every recognizer of a fixed nonregular language is claimed.
