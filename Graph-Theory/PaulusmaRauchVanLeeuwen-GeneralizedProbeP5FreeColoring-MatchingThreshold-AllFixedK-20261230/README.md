# The matching threshold for colouring generalized probe P5-free graphs

A restricted-model answer to Paulusma–Rauch–van Leeuwen, STACS 2026, Problem 29. Initial edges among non-probes need only be a perfect matching for NP-completeness, even with an explicit 2P2-free completion and degree k at every non-probe vertex. The previous polynomial result for independent non-probes gives the exact threshold for k=3. The hardness construction works for every fixed k≥3; it does not settle independent non-probes at k≥4.

- [Paper](manuscript.pdf), [LaTeX](manuscript.tex)
- [Verification and prior-art notes](VERIFICATION.md)
- Local exact checker: `python verify.py`

No first unrestricted-hardness or external peer-review claim is made.


**[Full mathematical graph reduction in Lean](lean/README.md).** All finite input graphs, ordinary fixed K≥3 colouring iff, exact construction degrees/vertex counts/matching, explicit completion and exclusion of induced 2P2 and P5 checked in 36 theorems. 72 matching source/importer axiom reports; fresh pinned root and portable-wrapper local replay exit 0, standard axioms or fewer. Complexity-theory inference and polynomial runtime remain prose; no public hosted CI claimed. [Verification](lean/VERIFICATION.md).
