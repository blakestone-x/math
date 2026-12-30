# ETH-tight dependence for PAU-HC

An explicit reduction from 3SAT rules out `2^{2^{o(w)}} N^{O(1)}` time under ETH for each of the Include, Exclude, Mixed unique-Hamiltonian-cycle clue models. Reduced graphs are cubic bipartite with logarithmic pathwidth. It also gives the corresponding path-clue lower bound (two leaves, all other degrees three). No planar lower bound is claimed.

The companion [upper bound](https://github.com/blakestone-x/math/tree/d5273e3bb3d1d2943db5bd38d56c7e296f19a95c) gives the matching double-exponential order, answering the two treewidth-dependence questions from Nagao–Ono–Seto–Umebayashi arXiv:2612.18364v1 §5.

Read `manuscript.pdf`, `manuscript.tex`, and `VERIFICATION.md`; `python verify.py` runs supplemental exact diagnostics.
