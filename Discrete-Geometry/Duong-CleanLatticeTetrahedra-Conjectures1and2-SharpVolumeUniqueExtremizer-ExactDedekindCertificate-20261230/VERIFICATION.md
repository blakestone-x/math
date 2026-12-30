# Verification and provenance

## Exact scope
Duong's 2008 Conjectures 1 and 2 in Sec. 9, interpreted in their intended volume normalization (the printed 6! denominator does not match the stated extremizer). The full positive-interior-count case is covered, not general nonclean or empty tetrahedra. The argument uses a finite exact C++17 certificate alongside the analytic finite reduction. No Lean formalization of this proof is claimed.

## Mathematical checks
Two independent internal mathematical reviews reconstructed the argument from the frozen theorem and proof. Both confirmed the actual primary Girstmair equations (6), (7), (9), (10), the short-edge localization including the equal-coefficient disjoint exception, rank-three cofactor reduction, integral periodic residue families, unit stability, exact affine height-one counts and equality criterion, finite initial-range cover, and collinearity. Both read the entire certificate and independently compiled and ran it. The full output matched exactly.

## Exact certificate result
- Finite candidate visits: 2,486,888; equality visits: 3,978 (repetitions allowed).
- Nonzero-minor families: 725; skipped zero-minor matrices: 41.
- Maximum selected cofactor 12, maximum period 158,268.
- Torsion choices 2,050; clean progressions 745,187; always empty 5,501; first-positive-member checks 739,686; equality progressions 31.
- All assertions passed.

## Primary-source and prior-art screening (December 30, 2026)
- [Duong arXiv:0804.2910v1](https://arxiv.org/pdf/0804.2910), Sec. 9: literal bound and uniqueness conjectures; source's k=1 precedents credited.
- [Pfeifle–Duong–Haase–Reznick, OWR 17/2005](https://publications.mfo.de/bitstream/handle/mfo/2891/OWR_2005_17.pdf?isAllowed=y&sequence=1), pp. 963–966: Theorem 1 states the bound; Proposition 2 gives the six-Dedekind-sum identity, and the last paragraph explicitly leaves completion of the argument for later study. This prior is credited; the new contribution is a complete effective reduction and equality classification, not the proposed theorem, extremizers or six-sum mechanism.
- [Averkov–Balletti–Blanco–Nill–Soprunov, OWR 44/2017](https://publications.mfo.de/bitstream/handle/mfo/3608/OWR_2017_44.pdf?isAllowed=y&sequence=1), pp. 2690–2692: Conjecture 1 explicitly restates the bound and uniqueness.
- [Girstmair arXiv:1607.07682v2](https://arxiv.org/pdf/1607.07682) supplies the explicit ordinary/nonordinary estimates used in the proof.
- Recent, historical, and source-specific searches found no matching completed all-volume theorem plus classification; the direct WRS index check returned zero exact Duong or arXiv-ID matches, and the existing repository's Reznick width theorem is distinct. This is a bounded literature check, not an absolute priority guarantee.

## File SHA-256
- effective.cpp: 034b95495f8adf199ad178e5b1bc57551bdda313e380eaf2bdaf8cebd93f8069
- effective.log: e3756acf8b8bf2c9a94c0629d15ec70bdb78d0879ef51ad46149492d60c9dbd8
- manuscript.tex: f5afe1833cd1a4b44f5c229f2ebf8cca5159945227433ac5f457e98f414a019c
- manuscript.pdf: 2a469c1eb3d2dd53ed2e7bdac946d713f86dbc1158c636ff1628b69cc413b682

