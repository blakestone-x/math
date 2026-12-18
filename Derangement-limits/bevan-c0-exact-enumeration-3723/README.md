# Bevan's all-decreasing four-cell grid: exact count

How many permutations can be cut into four decreasing cells? This proof gives the exact generating function at every size for [Bevan's class C₀ (PDF p. 27)](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27). Unlike C₁ and C₂, the number of components in the legal-cut set can grow with the permutation size. Adjacent breaks have a direct marked count, while a genuinely skipped cut is unique and has a three-by-three encoding.

- [All-size proof](theorem.md)
- [Audit and prior-art scope](audit.md)
- [Independent finite replay](check-c0.js): `node check-c0.js` through size eight, or `node check-c0.js 9`.
- [Counts through size nine](counts.csv)

The exact generating function was audited internally. The conjectured basis and the general unicyclic counting problem are not proved here.
