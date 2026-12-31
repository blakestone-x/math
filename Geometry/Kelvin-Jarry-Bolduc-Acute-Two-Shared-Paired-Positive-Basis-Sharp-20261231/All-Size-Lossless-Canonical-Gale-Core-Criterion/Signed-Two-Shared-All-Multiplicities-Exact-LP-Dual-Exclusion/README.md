# Complete signed two-shared Gale exclusion for positive bases

For the normalized Gale class e=1,r=2 (one excess extreme row, two nonextreme shared directions), with arbitrary residual dimensions d_i≥1, the squared polar radius satisfies R²>B0+11, B0=Σd_i². This strictly rules out the full branch at the balanced conjectural value k+3t when k≥t=n−k≥4.

Three centered conditional witness laws and a coupled normalized gamma-product inequality reduce the certificate to two scalar parameters A,B, ten marker partitions, and an enhanced conditional law or one extra violating row. Positive-semidefinite and quadratic-perspective cuts are affine. SciPy LP is used only to propose dual certificates; acceptance uses exact Python Fraction arithmetic and rational variable bounds. All three independent/author executions agree on 310 nodes,160 terminal leaves and all ten partitions PASS.

Compile `paper.tex` twice with pdflatex. Run `OPENBLAS_NUM_THREADS=1 python verify.py`; optional arguments 0 through 9 choose specific partitions. See `VERIFICATION.md` for exact scope and execution counts.

This completes e=1,r=2, not unrestricted deficit four; e=0,r=4 with four distinct selected crossings and actual extra cutters remains unresolved. No proof-assistant or external peer review claim.