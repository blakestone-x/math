# Order-optimal compact joint routing

Companion to the general-degree maximum orientable directed-genus reduction. A fixed network on d≥2 wires uses O(d log d) switches and realizes every ordered pair of port permutations at exactly its binary sign-defect agreement cost. This replaces the quadratic routing gadget and gives expanded graph size O(m log m), preserving the optimum and constructive embedding recovery.

The matching Ω(d log d) counting lower bound is only for a fixed universal binary network realizing all local target pairs at the specified optimum. It is not a lower bound for arbitrary graph reductions or genus algorithms. The ordinary one-permutation routing is classical Waksman/Beneš-style; the new mechanism is the parity-state compiler using complementary constant-size blocks.

Build: pdflatex manuscript.tex (twice for references). Run python3 checker.py for exhaustive finite diagnostic of ordinary targets through d=7 and joint pairs through d=5. The argument is analytic, not dependent on the finite checks.

Sources: Waksman 1968 DOI 10.1145/321439.321449; Chen arXiv:2612.27829; Babenko arXiv:2612.46880; Anari arXiv:2605.29566 §7. No new end-to-end near-linear runtime claim.

[Manuscript](manuscript.pdf) · [Editable source](manuscript.tex) · [Verification](VERIFICATION.md) · [Parent theorem](../README.md)
