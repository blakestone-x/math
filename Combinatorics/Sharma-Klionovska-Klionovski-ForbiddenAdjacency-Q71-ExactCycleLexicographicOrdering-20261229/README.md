# Exact cycle-lexicographic ordering for forbidden adjacency (Question 7.1)

Complete answer to the literal all-parameter Question 7.1 of arXiv:2612.42741v1, for loopless permutation digraphs and every admissible number of lists. Cyclic Lucas polynomials and a uniform factorial-tail estimate plus small exact integer certificates replace the source asymptotic comparison. Q7.2 remains open here. Source restricted cases, small computations and classical polynomial antecedents credited.

[Proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact checker](checker.py). Run `python3 checker.py`; expected output `1466 3577214 3628800 (12, 2)` and `129 1004`. Three independent internal hard audits reconstructed the proof and independently reproduced the exact checks. The finite checker is not Lean; the separate weighted-tail argument is formalized. No external review or first-priority claim.
