# Structural-zero odds classes in Dirichlet hyper-Markov tables and reversible super-lumping chains

A complete structural-zero extension of the earlier positive-table work, motivated by [Lin, Super-lumping Markov chains, §5.2](https://arxiv.org/abs/2612.39704).

For a nonnegative rectangular probability table whose row and column margins have prescribed Dirichlet laws and whose margins are independent of their respective conditional kernels:

- Equal total concentrations: every connected component of the bipartite support must have equal row and column concentration sums and satisfy strict weighted Hall inequalities. These conditions are sufficient. A unique explicit probability density on the column scaling parameter determines the conditional table law for every admissible odds class, even with singular odds distributions or structural zeros.
- Unequal total concentrations: the only possible table is the outer product of independent Dirichlet margins; no structural-zero class is possible.
- For reversible super-lumping chains with prescribed Dirichlet stationary de Finetti law, the exact class is all transpose-invariant admissible odds mixtures, including disconnected supports.

The new scope is structural-zero feasibility and conditional uniqueness, and unequal total concentrations. The earlier equal-total positive-table results are not claimed again:

- [Positive-table rectangular odds/Dirichlet converse](https://github.com/blakestone-x/math/tree/9a02863a163c52aec943223dbe44b8fc819ea2db/Probability/Byrne-StrongHyperMarkov-RectangularOddsDirichletConverse-LinAllAlphabetReversibility-20261230)
- [Positive singular odds tables](https://github.com/blakestone-x/math/tree/9a02863a163c52aec943223dbe44b8fc819ea2db/Probability/Lin-Byrne-InvertibleOdds-SingularTables-DirichletNecessity-20261230)

Byrne–Dawid's strong hyper-Markov odds construction, earlier parameter-independence work, Lin's binary odds classification, and He WRS-P013972's general table criterion are credited. This does not classify arbitrary non-Dirichlet stationary laws.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)
