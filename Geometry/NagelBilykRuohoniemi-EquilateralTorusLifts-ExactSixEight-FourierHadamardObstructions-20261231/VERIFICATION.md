# Proof and reproduction record

The analytic proof was frozen 31 December 2026 (12,681 bytes before
priority-scope amendment). Two independent mathematical reconstructions
checked every step of the parity Hadamard reduction, Fano triple
classification, antipodal matching, binary-affine digit representation,
distance-one-versus-three character formula, and multiplicity contradiction.
The odd-order determinant uses all nonzero cyclic Fourier frequencies,
including nonprimitive ones; the cyclic field intersection and ordinary
Hadamard parity obstruction were also checked.

Supplemental independent exact enumeration: run `python check8.py`.
It enumerates exactly 24 Fano matchings and eight coordinate-distance
patterns per allowed matching edge, covering every seven-coordinate
candidate after the analytic normalization. It visits 51,296 recursive
nodes and returns zero solutions. The analytic proof does not depend on
this computation. The supplied script needs only Python's standard library.

Primary sources: arXiv:2510.25442v1, Section 2.6, explicitly supplies the
upper witnesses for N=6,8 and asks exact minimum dimensions; arXiv:2612.43624v1
supplies the setting and divisibility. Own prior Dec29 repository manuscript
(immutable 4fc24a1095ee2db74bbfa3ad829f434f0dd285b6) already proves the odd
multiples of three obstruction and sign-paired cyclic GH equivalence;
these are cited, not new claims. No exact matching six/eight minimum or
cyclotomic/even obstruction was found in independent targeted current and
historical checks. Hayden's Cartesian-array theorem requires homogeneity,
so no claim is made for all odd composite N.

Two-pass TeX build completed with no warnings or overfull boxes. Four PDF
pages rendered and checked visually.
