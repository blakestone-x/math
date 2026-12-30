# Verification

## Independent analytic review

Two nonauthor reviewers independently reconstructed all three conclusions and returned full analytic PASS: the complete odd-order Brauer formula, its fixed-point-free simplification, and the Singer invariant dimension formulas (including the isolated-fixed-point submodule).

They independently checked the cyclic semisimple injection factors, augmentation multiplicities, centralizers of cycle structures, the exact source column degrees and Euler signs, equivariant relabeling and faithful augmentation action for at least three affine points, actual link labels rather than quotient-only labels, equality of the alternating character with top homology, and the known circle-data subtraction. The Singer proof was checked for the prime and primitive-root conditions, injection count, odd-order averaging, and the rank-one exception. No indecomposable or extension classification is implied.

## Exact replay

All three retained JavaScript checkers were rerun with Node in addition to their original exact runs:

| Checker | Exact coverage | Outcome |
|---|---:|---|
| Author | 12 representatives, 135 coefficient comparisons | PASS |
| First independent | 15 rational types, 175 comparisons | PASS |
| Second independent | 12 representatives, 135 comparisons | PASS |
| Singer table (Python rational arithmetic) | 6 ranks | PASS |

The outputs are retained with the checkers. The checks concern integer counts, not numerical character-root approximations. The exact Singer dimensions for ranks 1–6 are 1, 2, 17, 437, 36639, 10226873; the isolated-fixed-point dimensions are 0, 0, 5, 213, 23199, 7560377.

## Source and priority

Primary arXiv:2612.45846v1, especially Section 3.3 Eqs. (3.7)–(3.9), Eq. (3.15), and Proposition 4.1 Eqs. (4.1)–(4.2), was directly checked. The circle-data sequence, numerical dimensions, and geometric basis are prior source results. Classical Brauer Euler additivity and semisimple injection counts are not claimed as novel independently. Targeted recent and older exact scope searches did not locate an equivalent formula; external priority is provisional.

Live canonical main 6f388f6250af84f07561514a7358f3a7a126ed63 had zero hits for exact source ID, name/subject, and Brauer-character semantic searches.

## Build and integrity

Two successful pdflatex passes, five pages, no warnings or overfull/underfull boxes in the final pass.

| File | SHA-256 |
|---|---|
| manuscript.tex | 9919109265bbf12318ed6f71e4182b0cb70938c126e09143b1fe38afbe6dfd27 |
| manuscript.pdf | e3398827737208fcccea2233e7e6157c550624475058e2e58c3cd45232d63108 |
| checker-author.js | 8d5665799d8c8e8b0afdbc3ccc2d4aec700cf661c0f10b7efe6e8e9b6a116b26 |
| checker-independent-near.js | c81a354c8edc28acb3c1ece2a9a931b69db0318969af6ace06c8054c20b7f744 |
| checker-independent-referee.js | 71066adff96aa5cc73fca491194187d0bc38cf2ef187ea864c529a55ad38d3db |
| checker-singer-table.py | 600ffca4ff6e166a2bd8de8bc8d93d550c09e710e48a6db0ec13a15c9d3b828c |

No Lean proof or externally refereed acceptance is asserted.

