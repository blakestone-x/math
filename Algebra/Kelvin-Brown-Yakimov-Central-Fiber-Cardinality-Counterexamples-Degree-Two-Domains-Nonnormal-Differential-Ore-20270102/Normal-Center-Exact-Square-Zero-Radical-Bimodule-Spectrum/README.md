# Exact square-zero central fibers over normal centers

[Six-page proof (PDF)](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic](check_slots.py)

Fix the PI degree and a Braun multiplicity profile over an algebraically closed field, with simple dimensions $d_i$ and multiplicities $a_i$ satisfying $\sum_i a_id_i=n$. For prime affine PI algebras with normal centers, every central fiber whose radical squares to zero is a split extension of its semisimple quotient. The radical's simple rectangular bimodule multiplicities are **exactly** the arrays satisfying

- $m_{ij}\ge a_i a_j-\delta_{ij}$;
- $m_{ii}=0$ whenever $a_i=1$.

Every permissible array is realized simultaneously by an **affine domain with smooth center**, in all characteristics. The resulting classification concerns the entire square-zero fiber isomorphism type, not just total dimension or radical depth.

Braun's determinant specialization (1985), Brown–Yakimov's trace-closed formulation (2018), and classical matrix order gluing are credited. The preceding exact trace-profile and Loewy-length manuscripts did not classify full central-fiber types. No claim for nonnormal centers, prescribed higher Loewy layers, fixed centers, or external priority/acceptance.

Build by running `pdflatex paper.tex` twice. The standard-library diagnostic `python check_slots.py` supplements the proof, but is not a formal proof.
