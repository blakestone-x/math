# Reverse-owner mortality and multipartite synchronization

**Status:** two independent cold audits at each theorem stage, primary prior checks; no external acceptance or definitive priority.

For every strongly connected synchronizing DFA weakly preserving a complete k-partite graph, reverse thick-owner mortality yields rank≤k in at most h(h+1)/2 steps (h nonsingleton parts). This gives O_k(n) reset length. All such synchronizing automata, even non-strong, satisfy Černý for k≥4 and n≥binom(k+2,3)+1; complete bipartite and tripartite classes satisfy Černý for all n. Also general invariant-graph distance profile and monotone multipartite excess bound. Nonstrong counterexample explains why constant short transversal requires strong connectivity.

[Full proof](manuscript.md) · [PDF](manuscript.pdf) · [LaTeX](manuscript.tex)

Run `python verify.py` for 38,167 exact sync binary cases (12,101 strong) and 197 threshold checks. Independent exact audits used millions of small instances including 318,250 strong pairs. Standard partial mortality and low-rank Pin/Berlinkov–Szykuła bounds credited. Recent Wang–Dong cubic claimed result distinguished. No unrestricted Černý solution. PDF rendered by ReportLab/Matplotlib; standalone Pandoc LaTeX not compiled here.
