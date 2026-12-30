# Verification and scope

## Analytical checks

Two independent analytical reviews reconstructed the reduction to the source's normalized trace-zero representatives, the dual equations, the cubic root-incidence proof of all-size union surjectivity, and the all-rank radical obstruction. The reviewed argument does not depend on numerical evidence or search extrapolation. In particular, the Walsh test is unchanged by the arbitrary indicator value at zero, and the nonzero alternating radical has even dimension in binary dimension 2h.

The source's equations (3.2), (3.3), and (4.2), Theorem 3.2, Proposition 3.3, Theorem 3.5 and Sections 4 and 7 were checked directly against [arXiv:2612.46640v1](https://arxiv.org/html/2612.46640v1). The identified question asks for other input choices. The unrestricted case for larger fields remains unresolved here. This is internal independent analytical review, not external refereeing or formal proof certification.

## Exact diagnostic

The retained checker was rerun from a clean copy with Python 3 and produced:

```
h=3 irreducible_c=3 cover=4/4 min_cover_nonzero=3 mask_tests=21
h=3 Boolean_quadratics=128 admissible=16 exact_Walsh_checks=528
h=5 irreducible_c=11 cover=16/16 min_cover_nonzero=8 mask_tests=341
h=5 Boolean_quadratics=65536 admissible=64 exact_Walsh_checks=136128
h=7 irreducible_c=43 cover=64/64 min_cover_nonzero=35 mask_tests=5461
```

The finite-field arithmetic checks use exact integer operations; there are 5,823 dual-map mask tests and 136,656 exact Walsh checks. All 128 and 65,536 Boolean quadratics in the two enumerated fields are tested, accepting exactly the affine profiles. Inclusion or exclusion of zero is immaterial. The general proof is the irreducible cubic incidence argument, not these diagnostics. No claim that an individual irreducible coefficient has full coverage is made.

Checker SHA-256: `a8ca4c9e14104a18d08181b4bd98a3d0f7c247076bd6b044e8cdc4ea143f23cf`.

## Priority and limitations

The source's latest version was v1 (December 29, 2026). Searches of the rolling 90-day window, older characteristic-two cyclic/norm-based Cameron–Liebler constructions, and external registries found no equivalent all-quadratic obstruction or dual-map union theorem. This is a search result, not a priority guarantee. The source's hyperplane construction, standard quadratic Gauss identity, and normalization/moment framework are prior. Rodgers' previously known parameter pairs and other line-class constructions are explicitly outside the novelty claim. The all-size quadratic classification, union identity, and unrestricted Walsh reformulation are the scope of the present argument; no exclusion of higher-degree inputs or alternate source constructions is asserted.

The manuscript compiles to four pages with pdfLaTeX.

## Independent constructive test

The second independent audit also tested the constructive cubic incidence proof separately, without reusing the author's Boolean profile enumeration. The retained `union-surjectivity-independent-checker.py` was replayed on q = 8, 32, 128, 512, 2048. Across all 1,359 nonzero trace-zero values, it confirms exactly 2,231,514 root incidences and explicitly constructs a root-free cubic, verifies irreducibility of the resulting normalized cubic, and checks the polar equations and desired product. All passed.

Independent checker SHA-256: `37bc5d14476db51eda5942640110f8af9fbf052f05c2958b334ed788ab481ee3`.
