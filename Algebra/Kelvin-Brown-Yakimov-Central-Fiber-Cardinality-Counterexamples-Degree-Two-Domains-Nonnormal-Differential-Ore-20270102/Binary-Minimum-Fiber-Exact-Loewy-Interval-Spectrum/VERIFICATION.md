# Verification and priority record

## Exact scope
Admissible binary (0/1) trace multiplicity profile and minimum total radical-corner/full central-fiber dimension, with center allowed nonnormal. Exact spectrum {2,…,Λ}, Λ longest row-contained sequence whose intersection with every row is consecutive. Domains attain every length. s=1 Azumaya case {1}. Not unrestricted Loewy lengths (earlier unbounded result), not arbitrary radical arrays or higher multiplicities.

## Mathematical checks
The author froze full mathematical proof note (7,930 bytes) and standalone source (24,955 bytes). It includes generic minimal-field and saturated-corner path obstruction, distinct vertex path condition, exact local exponent algebra/quotient, nonzero and vanishing synchronized products, domain ambient and conductor, exact profile and trace support. The general saturation lemma applies to any total array; theorem's sufficiency restricted to binary minimum.

Two independent cold referees read the exact proof and TeX and returned full mathematical PASS (saturated subpaths, exact exponent-fiber construction, synchronization and domain/trace profile). Root independently reviewed the theorem and reran the JavaScript diagnostic, compiled twice, and visually inspected all seven pages. No Lean claim or external peer review.

## Exact finite diagnostic
Standalone Node-compatible JavaScript source from private proof package: kelvin-braun-binary-minimal-loewy-interval-chain-exact-diagnostic-20270102.js (2,173 bytes). Exact deterministic body executed in V8, PASS:
- 519 connected binary profiles with equal row weights, d_i=1, 2≤s≤5, 1≤n≤4, up to four distinct rows;
- 155,581 candidate ordered sequences, finding six profiles with Λ strictly below largest row size;
- 897 constructions of contiguous shorter chains;
- 68,854 exact synchronization/product checks, no mismatches.
This is only a supplement to the general symbolic proof.

## Prior screen
Actual canonical parent at immutable dc2fc5d7b5866b135df76c3fc2cfa8c38181499a: direct reads of Exact-Loewy-Length-Spectrum-Fixed-Trace-Branch-Profiles README (unrestricted total arrays, no full fiber type claim), Exact-Sharp-Peirce-Minimum-Full-Fiber-Dimension-All-Trace-Profiles README (minimum attained square-zero, explicitly excludes higher length-constrained minima), and Normal-Center-Multiplicity-Free-Exact-Loewy-Length-Spectrum README (normal center/single row only). Previous exact pins: Peirce b9804359a08016c2d6d580a9d73d4c3104927a74, nonnormal Loewy 90a6f4b0c2233e820fd0b70f6db7b364b0a8640c, universal transfer 614338ebf4c72dc7dc3d98356f3ad5d5a9c6ffee. Default branch GitHub code searches 'Loewy interval chain' (11), 'consecutive ones Loewy' (4), 'minimal radical trace' (50), 'Peirce path trace' (10) yielded only those expected prior scopes and unrelated work; no exact competing result. Bounded search not exhaustive.

Fresh old and after Oct3 2026 web searches on binary trace profiles, minimum radical arrays, interval-chain Loewy spectra, PI radical support and consecutive-ones constraints found adjacent general matrix orders/noncommutative rank and classical consecutive-ones combinatorics, not the fixed minimum-dimensional trace-profile spectrum. Classical Braun determinant (1985) and Brown–Yakimov (2018) credited, as are earlier domain transfer, exact Peirce lower bound and single-row normal-center case. External priority provisional.

