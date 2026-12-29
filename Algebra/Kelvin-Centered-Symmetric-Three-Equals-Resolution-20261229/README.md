# Explicit minimal weighted resolution of the centered symmetric three-equals ideal

For six variables, over R=Q[e₂,e₃,e₄,e₅,e₆] of weights 2,3,4,5,6, the centered invariant ideal has minimal free resolution:

0 → R(-25) → ⊕_{j=19}^{22} R(-j) → R(-12) ⊕ R(-14) ⊕ R(-15) ⊕ R(-16) → I → 0.

This answers the exact [MO519998](https://mathoverflow.net/questions/519998) resolution question, with every differential explicit. Exact elimination and Buchsbaum–Eisenbud grade establish the complex; an independently derived unmixedness/multiplicity proof avoids elimination. The graded top Ext³ module is explicit and recovers the previously known double-triple-root non-Cohen–Macaulay locus.

- [PDF](manuscript.pdf) · [proof with generators and matrices](manuscript.md) · [standalone LaTeX](manuscript.tex)
- `python verify-resolution.py` with SymPy 1.14: exact QQ matrix products, adjugate identity, elimination basis 35 with six x-free, target basis six, all reductions zero, Hilbert numerator. [Output](verification.txt).
- Two cold exact proof audits, including independent BigInt Gröbner implementation and second proof without elimination. FJMM Hilbert-series result, BCES non-CM and prior BGG resolutions credited, not claimed as new.
- PDF rendered with ReportLab/Matplotlib; standalone TeX not compiled here. SHA-256 660c4b14c4e27800a4bd6cc31f5066db424fff005409241943c1a7706756cbf3.

Internally independently audited, not external refereeing or settled priority.
