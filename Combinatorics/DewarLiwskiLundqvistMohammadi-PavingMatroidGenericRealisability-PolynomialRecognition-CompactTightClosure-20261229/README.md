# Polynomial recognition of generic realisability for paving matroids

Source: Dewar–Liwski–Lundqvist–Mohammadi, arXiv:2610.01854v1, Section 1.1.3.

For a valid complete list of nontrivial hyperplanes of a rank-d paving matroid, generic realisability is equivalent to a weighted union inequality on every subfamily of at least two hyperplanes, or to ordinary (d−1)-sharpness of its incidence graph. The reduction and a direct integer maximum-flow algorithm give deterministic polynomial recognition in n and d on the promised list with count/early stream rejection. A compact flat-closure theorem also gives polynomial recognition in the actual length of an explicit d-circuit list.

The source flat characterization, Hall mechanism, Whiteley's count criterion, and Berg–Jordán's sharpness recognition are prior ingredients; Pith already noted the source's indexing typo. No new general sharpness algorithm or first sparse-paving recognition claim.

- manuscript.pdf: full proof and references.
- manuscript.tex: LaTeX source.
- verify.py: Python 3 standard-library exact checker. Run `python3 verify.py`; deterministic seed 1338. It checks 1,680 arbitrary small uniform families and 1,120 compressed hyperplane cases against exhaustive subset counts and expanded closure, including the weighted-flow criterion against exhaustive weighted counts and flatness. These are corroboration, not a substitute for the general proof.
- verification.txt: exact output.

Substantial AI assistance disclosed. External priority and expert review remain provisional.

- [Lean compact tight closure](lean/README.md): 16 checked declarations for coverage submodularity, exact maximal tight closure and cardinality. Full generic realization and algorithm inference prose.
