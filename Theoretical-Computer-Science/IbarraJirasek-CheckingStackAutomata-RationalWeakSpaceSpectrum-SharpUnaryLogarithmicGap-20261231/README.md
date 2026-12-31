# Logarithmic and rational-power weak space for checking stack automata

[Read the paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

A checking stack automaton writes its stack once, then reads it without changing it. Its **weak space** is the smallest stack height among accepting runs, maximized over inputs of a given length.

Our modular-discrepancy construction gives:

- Exact weak-space order **Θ(n^α) for every rational 0 < α < 1**, even for machines accepting every word over their alphabets.
- Exact order **Θ(log n)** over a two-letter alphabet, and the same order for the nondecreasing envelope of a unary machine.
- A **matching logarithmic lower bound** for every unary checking stack automaton accepting a regular language with unbounded weak-space envelope.
- An elementary Ω(log log n) envelope lower bound for general stack automata accepting regular languages, if their weak space is unbounded.

This rules out a missing interval of power exponents and contradicts the proposed nonconstant square-root lower gap in Jirásek's 2026 thesis, as well as its discrete weak-space order conjecture. The key is to test a nested list for a counting inconsistency with a small modulus, while a consistent input requires precisely a prescribed power of its size.

Sources: [Ibarra–Jirásek–McQuillan–Prigioniero, Section 7](https://arxiv.org/abs/2212.00891); [Jirásek, Complexity Aspects of Stack Automata, Section 4.9, p. 88](https://harvest.usask.ca/server/api/core/bitstreams/8cc24274-9187-49e0-be43-406b9b6c4a23/content).

These are machine-level weak-space results. They do not assert language-level lower bounds for all machines recognizing a language or classify all possible growth functions.
