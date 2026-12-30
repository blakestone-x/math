# Verification

Frozen 11,788-byte base proof and 4,537-byte trace refinement on 30 Dec 2026. Root and separate adversarial proof worker both independently passed both packets. The prior worker co-discovered the central relative permutation and commutator; not counted as independent auditor.

Checks: exact odd no-ties and complementary rotations, near-central piecewise translations, support intersection and triple-cycle extraction, all small-deck irreducibility/parity, Fourier deficit, arbitrary triple word bound, classical random-transposition spectral formula and parity gap, full-spectrum multiplicities, minmax, Schatten nonnormal inequality, and chi-square row identity.

Two standalone standard-library Fraction diagnostics included, each covering odd decks 3..401; run both Python3 scripts. The theorem does not use extrapolation from a finite range. No numerical spectral gap estimates needed.

Actual arXiv v1 source and explicit §13.3 untreated odd case confirmed. Direct arXiv source archive contains 00README.json and proportional_shuffle.tex only; scripts mentioned in §12 are not attached. Current live registry, exact source/title/author and targeted historical/recent priority screening found no exact matching odd upper bound. Diaconis–Shahshahani classical character result and standard Fourier/Schatten methods credited. Priority provisional.

Final TeX compiled twice, second pass without warnings or overfull/underfull messages. All 5 PDF pages visually inspected. No cutoff, sharp exponent, external peer-review acceptance or Lean claim.
