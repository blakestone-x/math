# Pre-assignment for unique Hamiltonian cycles and paths

This manuscript answers the inner-logarithm running-time question of Nagao–Ono–Seto–Umebayashi (arXiv:2612.18364v1, §5): all three clue models have exact optimization time `2^{2^{O(w)}} n^{O(1)}`. The two-basis clipped multiplicity argument is compatible with the common pre-assignment dynamic program; a fixed number of surviving cycles is also supported. A companion transfers the source's designated-edge hardness to unique Hamiltonian paths and obtains the same parameterized upper bound. No ETH-tightness claim is made.

See `manuscript.pdf` or `manuscript.tex`. Run `python verify.py` for an exact finite diagnostic of the rank compression, not a substitute for the proof. See `VERIFICATION.md` for scope and checks.
