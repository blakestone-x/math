# Reproducibility

- Mathematical statement and proof: manuscript.tex and freeze.md.
- Complete finite GF(2) barcode-birth check: `python check.py` (Python standard library only).
- Observed output:

```
PASS 772 connected labeled graphs n≤5 23170 landmark subsets 4512 girth≥5/forest 18658 short-cycle
```

The diagnostic enumerates all connected labelled simple graphs on 1–5 vertices, all nonempty landmark subsets, and all finite metric-filtration scales. It directly computes ranks and positive-length births using the vertices, edges and triangles of the actual Dowker complexes. It is secondary to the general mathematical proof.
- Typeset PDF: compiled twice with pdfLaTeX; all four pages visually inspected, no undefined reference or overfull warnings.
