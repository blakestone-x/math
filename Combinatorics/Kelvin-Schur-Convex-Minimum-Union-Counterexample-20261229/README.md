# Failure of Schur-convexity for minimum unions

**Status:** internally audited complete negative answer to the k=1 question in [MathOverflow 519856](https://mathoverflow.net/questions/519856/proving-schur-convexity-of-minimum-over-families-of-sets); no definitive priority or external acceptance claimed.

The vector (4,4,3⁷,2) majorizes (4,3⁹), yet their exact minimum unions with mutual intersections of size at most one are 9 and 10. A direct elementary proof establishes both exact minima. A reproducible supplementary finite search establishes minimal smaller-union ground size 9, not minimum vector length.

[Proof](manuscript.md) · [PDF](manuscript.pdf) · [LaTeX](manuscript.tex)

Run `python verify.py`; no dependencies beyond the standard library. Two independent cold audits reconstructed exact minima and witnesses, and independently checked the finite certificate. The PDF was rendered with ReportLab/Matplotlib; standalone LaTeX generated using Pandoc, not compiled here.
