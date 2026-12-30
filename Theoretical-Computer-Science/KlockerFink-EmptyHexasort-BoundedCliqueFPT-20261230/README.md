# Empty Hexasort is FPT on graphs of bounded clique number

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Checker](verify.py) · [Output](checker.log)

Positive result for the tractability question in Klocker–Fink FUN2026 §4: Empty Hexasort is FPT in threshold + number of colors + clique number. In particular both threshold and colors can be the only parameters on any fixed bounded-clique-number graph class, including all planar and bipartite boards with no degree restriction.

In bounded-degree graphs a parameter-bounded induced subboard exactly preserves feasibility; the key is grouping placements by eventual elimination, rare/abundant template packing, and modular routing of repeated templates. Constructive Ramsey either bounds the degree or supplies a sufficiently large induced star.

This is not a result for unrestricted graphs with parameter threshold + colors alone, and does not compress the input sequence to a polynomial kernel. Internally independently audited; priority provisional.
