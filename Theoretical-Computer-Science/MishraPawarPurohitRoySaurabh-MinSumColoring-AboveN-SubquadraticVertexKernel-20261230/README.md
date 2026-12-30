# A subquadratic vertex kernel for Minimum Sum Coloring Above n

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Mishra et al. prove a quadratic vertex kernel for Minimum Sum Coloring Above n in their [FSTTCS 2026 paper](https://doi.org/10.4230/LIPIcs.FSTTCS.2026.42), and ask whether it can be made linear.

**Improvement:** the same problem admits an ordinary equivalent-instance kernel with at most

    2k(t+1)+k+1 vertices,

where t is the least positive integer with t(t+1)/2 > k. Thus the kernel has O(k^{3/2}) vertices, strictly subquadratic. The linear-vertex target is not claimed.

The reduction uses a globally absent color of incremental cost at most t, applies the classical expansion lemma to pay for simultaneous recoloring of a crown, and enforces all forced non-1 vertices using a single shared gadget of k+1 independent new vertices. The output has no annotations and retains the excess budget.

Primary source: Mishra–Pawar–Purohit–Roy–Saurabh, *Minimum Sum Coloring Revisited*, FSTTCS 2026.42, Sections 4 and 6. The expansion tool is classical (Thomassé; Jacob–Majumdar–Raman survey).
