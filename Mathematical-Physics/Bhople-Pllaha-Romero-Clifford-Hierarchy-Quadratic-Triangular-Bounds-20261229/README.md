# Quadratic Clifford-hierarchy level for all triangular permutation gates

[Five-page manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).

[Bhople–Pllaha–Romero arXiv:2612.41496v1](https://arxiv.org/abs/2612.41496), §6, explicitly asks to sharpen exponential hierarchy level bounds for triangular permutations. For n≥3, we prove that every triangular permutation is in Clifford hierarchy level at most binom(n,2), and every Boolean-signed triangular permutation is in level at most 1+binom(n,2). The n=1 and n=2 cases have their ordinary Pauli/Clifford bounds. The same bound applies to controlled versions with arbitrary mixed-polarity controls, using their total number of bits.

This replaces the source's exponential upper bound with a quadratic one by analyzing arbitrary successive Pauli commutators, affine triangular prefixes, and finite differences. The result does not assert optimal levels or that general hierarchy levels form groups. No device, hardware or implementation claim. Two independent mathematical hard audits, priority provisional.

[Lean-checked Boolean degree and signed-relative-commutator core](lean/README.md): 32 declarations and separate importer replay; full hierarchy induction and complex interpretation remain prose.
