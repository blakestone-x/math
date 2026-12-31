# Exact twisted relative-generation counts

This companion evaluates the prime double-coset count from the [preceding noncommutative square-zero local classification](https://github.com/blakestone-x/math/tree/17f7387b7031a43c9a6ea3dc0d4abdf531fe07bd/Algebra/Kelvin-Aird-Square-Zero-Local-Rings-Relative-Matrix-Monoid-Rank-20261231/Noncommutative-Twisted-Semilinear-Classification).

For residue field of size q, radical dimension e, and common fixed field of the relative twists of size Q:

- One arrow: relative rank one.
- Two arrows: exact irreducible-polynomial sum over the smaller field of order Q, asymptotic to Q/(Q−1) · Q^n/n.
- Fixed e≥3, q and twist list: relative rank asymptotic to (Q−1)q^((e−2)n²)/prod_{j≥1}(1−q^(-j))².

The theorem concerns relative rank over the unit group, not arbitrary higher radicals or the unit group rank. Dempwolff and Lavrauw–Sheekey already established the semilinear classification/count used in the tame case. Earlier Reineke, Mozgovoy–Reineke and Deng–Du work on quiver and species enumeration is credited. The relative monoid rank application and fixed-field wild equivalent are the distinct conclusions.

[Manuscript](manuscript.tex) · [PDF](manuscript.pdf) · [Exact diagnostic](checker-twisted.cpp) · [Verification](VERIFICATION.md)
