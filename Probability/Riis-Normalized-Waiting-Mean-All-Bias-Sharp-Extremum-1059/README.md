# Sharp normalized waiting-time means for binary words

**Status:** complete analytic theorem; independent internal mathematical audits passed. Priority provisional; not externally peer reviewed. Exact fixed-count and singleton extrema/equality and global normalized expectation supremum now independently Lean-kernel-replayed in [formal companion](Lean-Formal-Sharp-Waiting-Mean-1207/README.md); the separate polynomial phase-boundary analysis is not claimed formalized. This is not a solution of the full Riis–Paterson race problem.

For a binary word with exactly j≥2 ones and arbitrary zero count, its occurrence probability times its expected first waiting time is maximized uniquely by the pure-one word. For exactly one 1 the exact maximum is attained by a centered 0^b1 0^b word. The unrestricted positive-one class has a sharp all-bias supremum and a unique polynomial phase boundary between finite attainment and nonattainment.

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Machine-checked statements and independent clean replay](Lean-Formal-Sharp-Waiting-Mean-1207/README.md)
- [Exact independent referee report](AUDIT.md)
- [Independent proof and prior-art review](PRIOR-AND-AUDIT.md)

Compile with two passes of pdflatex paper.tex. Exact source SHA256 94c41c5420dbd05ad01efb70f02cdbf105a8aeea440525252a22b5cc259164e7. Source citations: Riis–Paterson arXiv:2601.16580v2 Theorem 5 and Guibas–Odlyzko 1981.