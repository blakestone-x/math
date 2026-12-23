# Exact stochastic single-machine completion-time counting complexity

**Status:** complete restricted-class counting-complexity theorem, internally independently audited twice; not externally peer reviewed and not Lean formalized. Priority is provisional.

For one nonpreemptive machine, all ordinary jobs released at zero with independent equiprobable strictly positive integer durations, one long deterministic late job, and every weight one, the scaled exact optimal expected sum of completion times is #P-complete under polynomial-time Turing reductions. Exact value and threshold computation are #P-hard even for this class. The optimum *policy* is simply mean-order sorting with the late job last; this is not a hardness claim for policy search. The broader exponential-duration and precedence branches of ORdős 42 remain open here.

- [Manuscript PDF](paper.pdf) and [LaTeX source](paper.tex)
- [Independent mathematical audit](audit-1.md), [second mathematical and finite computational audit](audit-2.md)
- [Prior-art gate](prior-art.md)
- [Supplemental exact Bellman checker](check.py) and [replay](replay.txt). Run `python3 check.py`; this reproduces the structure of the second audit independently of the mathematical proof.
- Verify content with `sha256sum -c SHA256SUMS`.

The stop-loss finite-difference identity is explicitly credited to Jäger's 2021 dissertation Theorem 9.30 (fixed-list NP-hardness). The extension to optimal adaptive positive unit-weight scheduling is the new argument; Moseley–Pruhs–Uetz–Zhou 2026 parallel-machine results are also credited. No strong novelty assertion is made.
