# Golden-ratio Mahler products: shifted unit Hankel determinants and automatic Jacobi fractions

Han's revised Conjecture 2.20 (p. 275) asks for the shifted base-five Mahler series modulo eleven. We prove the shifted assertion and a universal golden-ratio ring extension: all ordinary, once-shifted and mixed Hankel determinants are units over Z[c]/(c²+c−1), with five normalized ratio states and seven joint Jacobi states. Every field specialization follows, including c=±3 mod 11 (appropriate sign twist).

**Priority scope:** The original arXiv:2612.42464v1 stated both ordinary and shifted conjectures. The author's revised 29 December 2026 PDF at immutable commit 6029029c000933f10a6c16752549b6304736d0b7 proves the ordinary case in Theorem M4. His companion M9, Theorems 2(a) and 13, additionally proves ordinary automaticity over the golden-ratio field and its specializations. Both are credited; this is not a first ordinary result. M8 concerns shifted convergents, not the shifted moment series. General shifted determinant formulas (Han–Yang, arXiv:2611.21968) are also credited. Absolute priority and external expert review remain open.

- manuscript.pdf: standalone complete proof.
- manuscript.tex: source.
- certify_golden.py: integer-pair exact ring arithmetic and state closure.
- certify_base5.py: independent direct modulo-eleven state closure.
- VERIFICATION.md: verification procedure and status.

Reproduce with Python 3 (standard library only):
```
python certify_golden.py
python certify_base5.py
pdflatex manuscript.tex
pdflatex manuscript.tex
```

Research and implementation developed with OpenAI AI assistance.
