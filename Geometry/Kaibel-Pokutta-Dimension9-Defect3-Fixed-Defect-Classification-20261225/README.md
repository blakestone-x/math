# Kaibel–Pokutta antipodal defects: exact dimension-nine defect-three example and eventual fixed-defect classification

**Status:** Candidate theorem; independent internal mathematical reviews passed. External peer review and research priority unconfirmed.

Candidate exact missing defect-three construction in dimension 9 (606 simplex facets, six antipodal pairs), rigorous planar Gale-slack criterion and integer certificate. Combined with existing free-sum theorem, every fixed defect 0 or ≥2 occurs in all sufficiently high dimensions, while defect1 impossible. Does not classify all dimension-defect pairs or prove antipode-free existence.

[PDF](paper.pdf) · [LaTeX](paper.tex) · [Audit 1](AUDIT-1.md) · [Audit 2](AUDIT-2.md) · [Exact integer certificate](checker.py)

Reproduce: run `python3 -B checker.py` to verify exact Gale relations and integer hull support, ridge completeness and antipodal count; no numerical hull library dependency. Compile paper-layout.tex twice with pdflatex and verify SHA256SUMS. This is an exact fixed-defect existence classification, not resolution of the full dimension-by-dimension question.
