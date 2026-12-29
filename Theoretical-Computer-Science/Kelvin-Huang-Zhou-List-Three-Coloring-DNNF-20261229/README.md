# Compiling list three-colorings of induced-path-free graphs into DNNF

**Status:** internally audited theorem built on Huang–Zhou's structural algorithm and existing DNNF approximation theory.

For fixed t, the state algorithm of Huang–Zhou (arXiv:2612.45155v1) can be compiled into a polynomial-size decomposable negation normal form encoding exactly the valid list three-colorings of a P_t-free graph. Class-size restrictions, equitable feasibility, integer-cost optima and nonnegative rational vertex-color weights follow by explicit circuit transformations. Meel–de Colnet's prior DNNF FPRAS yields approximate counting and sampling for these restricted models.

This is a representation and transfer result, not a new generic FPRAS, a deterministic exact-counting theorem, a fixed-parameter tractability claim in t, or a claim that the external FPRAS was run. The recent exact subexponential equitable-coloring work of Dell–Husfeldt–Nikabadi is credited.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
