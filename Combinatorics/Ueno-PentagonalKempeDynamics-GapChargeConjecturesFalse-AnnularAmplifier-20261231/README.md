# There is no pentagonal Kempe gap

A full counterexample to Ueno's Conjectures 7.1, 7.4 and 7.6 (arXiv:2612.46238v1). An annular construction turns any persistent pentagonal disk into nonpersistent classes whose full-boundary coloring proportions approach 1 exponentially. Righi's prior persistent examples supply a concrete core.

- manuscript.pdf / manuscript.tex: complete proof, with a 131-vertex exact counterexample (and a simpler 221-vertex certificate).
- verify.py: independent dependency-free arithmetic and graph checker; run `python3 verify.py`.
- witness67.txt: unmodified prior graph/seed data by Michael Amor Righi, fetched from https://raw.githubusercontent.com/righi/kempe-degree-five/main/anc/witness67.txt (SHA-256 8bf9ac4fa23047012639febfc81db2e09ba64ca20ef9dc56e9b6d901e0379a2c), included under the MIT license in RIGHI-LICENSE.txt. Source paper doi:10.5281/zenodo.25365237.
- verify.log: expected checker output.

No novelty claim for existence of persistent classes; the new theorem is the annular amplification and the three negative answers.
