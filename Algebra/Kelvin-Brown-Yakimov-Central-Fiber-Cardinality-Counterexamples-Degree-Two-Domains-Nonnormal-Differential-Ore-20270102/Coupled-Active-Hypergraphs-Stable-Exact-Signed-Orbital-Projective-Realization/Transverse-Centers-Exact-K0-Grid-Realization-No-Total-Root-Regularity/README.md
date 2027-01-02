# Exact grid realization over transverse regular centers via a reference K0 image

**Status:** independently internally audited research; external expert review and priority remain provisional.

Companion to the [all-characteristic polynomial coupled cyclic theorem, immutable revision 9c47a75c](https://github.com/blakestone-x/math/commit/9c47a75c5b97b55b9be0055b0004f1df80dac431).

Over any regular integral affine center with transverse active functions at finitely many specified supports, and a reference order having exact split grids with every joint cell positive, actual grids of the same full periods and prescribed generic Brauer class and degree (or finite-depth unital suborders of those grids) exist if and only if their full width vectors after permitted cyclic rotations lie in the integral residue image of reference K0.

The theorem works in every characteristic. The total root ring need **not** be regular, normal, connected, reduced or even generically reduced. A graded comparison lattice is double-dualized over the original center, and the active monic root ring's coefficient Frobenius pairing transfers reflexivity to its regular local ring. Local graded rank-one Morita then gives the exact primitive-row counts, without assuming any global split root or averaging. Conversely a nonnegative K0 residue class yields an actual projective reference module and its endomorphism order; globalization and the finite-depth patch preserve the desired completions.

The paper gives explicit examples with singular total root domain and generically nonreduced total root algebra, despite all active parameters being transverse. The criterion does not assert an explicit calculation of the reference K0 image over arbitrary non-polynomial centers. Nor does it cover arbitrary unrelated non-grid models or nonregular centers.

[Proof PDF](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md) · [Diagnostic](check-geometric.py) · [Hashes](MANIFEST.sha256)
