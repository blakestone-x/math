# Kaser–Lemire: cube similarity and correction of orbit cardinality

**Status:** two independent cold mathematical audits passed, with exhaustive finite regression checks. Not externally peer-reviewed or Lean-verified. Priority provisional.

The source's Conjecture 5 that binary cube similarity is GI-complete follows from the previously known colored hypergraph incidence encoding; this is a **prior-based explanatory corollary**, not a newly invented GI mechanism. The distinct correction: their duplicate-slice factorial formula for the number of distinct reordered binary allocations omits coupled symmetries. Already the identity matrix has distinct slices but orbit size n!, not (n!)². A weighted quotient automorphism formula corrects this, and exact finite orbit counting is GI-equivalent under polynomial Turing reductions in the stated explicit/sparse model.

- [Paper PDF](paper.pdf) · [Exact audited manuscript](manuscript.md) · [PDF renderer](render_pdf.py)
- [Cold audit 1](audit-predual.md) · [Cold audit 2](audit-recovery4.md)
- [Standalone exact checker](check.py), director replay passed 376 orbit/automorphism cases
- [Original source](https://arxiv.org/abs/cs/0702143) · [Prior folklore incidence equivalence](https://arxiv.org/abs/1905.02518)

The cardinality claim concerns binary allocation masks and their normalization orbits, not arbitrary real-value equivalence classes that can be infinite.
