# Quadratic identities for Euler's equation: exact endpoint classification and a system for 172³

The mixed coefficient in a nondegenerate quadratic identity is determined by a rational plane conic. For arbitrary prescribed nonzero integral endpoints the manuscript gives an exact test requiring at most three candidate planes and six possible integral mixed coefficients. It also classifies the rank-one scaling and rank-two cancellation cases.

For signed permutations of a positive base with distinct coordinates, the result simplifies further: a paired-sum ratio must be a rational square, and two explicit divisibility conditions determine integrality. The manuscript identifies all four displayed Ramanujan/Vorobtsov systems as parameterizations of one conic, gives a positive-base identity at w=172 outside the coefficient range examined by the source (with sharp maximum mixed coefficient 268 among positive bases), gives a further signed-base example, and proves infinitely many geometrically inequivalent families.

- [Manuscript (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact finite diagnostic](check_identities.py) and [output](check_output.txt)
- [Verification and prior-art scope](VERIFICATION.md)

Source: Nick Vorobtsov, [arXiv:2612.46546v1](https://arxiv.org/html/2612.46546v1), 29 December 2026, sections 2.1 and 5.4. Classical plane-section geometry, Ramanujan and de Casteljau/Ménard are credited. The construction is not a proof of existence for every fixed w over unbounded signed bases.

## Formal conic algebra

[Lean 4 general rational endpoint criterion and the w=172 identity](Lean/ConicEndpoint/README.md).

[Lean kernel-checked unique sorted positive base at w=172](Lean/W172Finite/README.md).
