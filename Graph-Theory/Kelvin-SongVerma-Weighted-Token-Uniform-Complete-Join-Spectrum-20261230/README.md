# Weighted uniform joins: exact token spectra and equality thresholds

The paper determines the full weighted token-Laplacian spectrum of the uniform complete join of two arbitrary nonnegatively weighted internal graphs, with multiplicities. It also gives exact spectral-radius equality criteria at every interior token level.

- Cone with uniform spoke weight c: equality iff the leaf Laplacian radius is at most c.
- Both parts of size at least two: equality iff one part is a pair with internal weight w≥nc/2 and the other is edgeless, up to part exchange.
- All other uniform joins in the stated range have strict inequality.

The connected unweighted star characterization is prior Verma (Electronic J. Linear Algebra 42 (2026), 27–38), as is unweighted cograph integrality. Mendonça's complete-multipartite SSEP spectrum and total/part spin coupling are direct prior for edgeless parts (J. Phys. A 46 (2013) 295001, arXiv:1207.4106v4). The present extension allows arbitrary weighted internal graphs and supplies explicit equality thresholds. No claim for arbitrary weighted nonjoin supports.

Build: pdflatex manuscript.tex twice. Diagnostic: python3 checker.py with SymPy. It passed 320 exact full characteristic-polynomial comparisons involving 3,032 eigenvalue entries; the complete theorem is proved analytically, independently of these checks.

[Manuscript](manuscript.pdf) · [Editable source](manuscript.tex) · [Verification](VERIFICATION.md)
