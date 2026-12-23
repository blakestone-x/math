# Connected matroids can have arbitrarily many face-vector peaks

Companion to the complete negative answer to Ferroni–Schröter Question 3.4. The main paper provides explicit connected sparse paving counterexamples and arbitrarily many peaks through direct sums. This companion strengthens the latter statement to **connected** matroids: for any fixed m, a uniform hub and m sparse-paving leaves joined by 2-sums have at least m+1 peaks for sufficiently large leaf size.

The proof counts distinguished-marker faces and uses the exact product-slice description. The result is connected, but is not asserted to be sparse paving after joining. Independent internal mathematical audit passed; not external peer review or a formal Lean proof.

Compile the self-contained TeX with pdflatex twice. The only companion dependency is the explicitly proved separated-hypersimplex face-count estimate in the already published primary manuscript.


- [Full paper PDF](Connected-Matroids-Arbitrarily-Many-Peaks.pdf) · [TeX](Connected-Matroids-Arbitrarily-Many-Peaks.tex)
- [Independent audit](independent-cold-audit.md)
- [Original explicit counterexample](../Nonunimodal-Matroid-Base-Polytope-Face-Vectors-0205/README.md).
