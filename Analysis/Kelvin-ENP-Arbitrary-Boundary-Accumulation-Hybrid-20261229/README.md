# Enhanced Neumann Pólya inequalities with arbitrary prescribed compact boundary accumulation

**Status:** complete analytic construction theorem, independently internally audited.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and primary sources](VERIFICATION.md)

For n≥2 and every nonempty compact K⊂∂(0,1)^n, there are positive constants depending on n and K such that every infinite list of positive cube side lengths with sufficiently small sum of their (n−1)st powers admits a placement of all the exact cubes, with compact disjoint closed triple collars in the unit cube, whose centers and distinct holes accumulate exactly on K. The complement is connected, has positive volume and compact H¹→L² embedding, and satisfies the enhanced Neumann Pólya inequality at every positive spectral threshold. K may be fractal, have positive boundary measure, or equal the entire boundary. The finite-list version holds without a nonempty accumulation assertion.

The construction places most sizes in a conical dyadic cluster at one p∈K, and an adaptively selected tiny subsequence near dense repeated targets in the rest of K. At each spectral threshold, the finite bracket includes a controlled set of sparse holes avoiding a clear reflected local box. Harmonic polynomial rank truncation controls the main tail, while a uniform mass bound controls omitted sparse holes. This bypasses the critical dimension obstruction to the earlier [distributed subcritical packing result](../Kelvin-Fractal-Accumulation-Summable-Perimeter-ENP-20261229/README.md), without claiming sizes can be uniformly distributed across K. It is a construction for prescribed size lists and accumulation sets, not a theorem for arbitrary hole locations or the general Pólya conjecture. Compile twice with standard pdflatex, AMS, and microtype.

**Strengthened constants:** [Dimension-only uniform constants](UNIFORM-CONSTANTS.md) extends the theorem so that A*(n) and C(n) are independent of K. The fold and uniformly inward boxes were independently audited. Placement remains existential and nonuniform.
