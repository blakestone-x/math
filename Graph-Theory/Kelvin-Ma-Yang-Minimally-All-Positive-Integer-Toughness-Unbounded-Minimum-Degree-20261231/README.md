# Unbounded minimum degree at every fixed positive integer toughness

For every fixed integer t ≥ 1 and every degree target D, infinitely many pairwise nonisomorphic finite simple minimally t-tough graphs have minimum degree at least D. A mixed clique-fiber lift proves exact toughness while preserving the individual mandatory matching edges supplied by Ma–Yang's recent core-and-path construction.

- [Manuscript PDF](manuscript.pdf), [LaTeX](manuscript.tex).
- [Exact finite checker](checker.js), [independent checker](independent-checker.js) and [verification record](VERIFICATION.md).

Ma–Yang ([arXiv:2612.48075v1](https://arxiv.org/abs/2612.48075v1)) already establish unbounded minimum degree at toughness one, with exact connectivity. The [December 2, 2026 Lean-checked Gaiser result](https://lefttosolve.com/p/arxiv-2505.08131) already settles Hasanvand's variable-toughness ratio conjecture. Our separate extension fixes any positive integer toughness in advance. The underlying Ma–Yang witness construction is credited; the new part is the mixed lift with mandatory-edge preservation. No result for fixed noninteger toughness, exact connectivity or bounded maximum/minimum degree ratio is claimed.
