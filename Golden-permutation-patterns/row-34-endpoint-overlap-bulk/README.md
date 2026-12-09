# Fourteen more row-34 seams excluded by endpoint overlap

Starting from the exact prepend threshold 13,184,901,083 in [batch 748](https://github.com/blakestone-x/math/blob/5ed4eb80298d80c54b204404c12341ab3a86984a/Golden-permutation-patterns/row-34-exact-endpoints/README.md), strictly exclude 14 additional endpoint addresses that survived its 718 one-swap-plus-three-paired shadow bounds. Also exclude the distinct exact append address 0/33 scoring 13,184,577,937. The combined ledger rules out **733 of 1,122**, leaving 389 in this ledger; fully ruled-out circles remain edges 12,13,16,17. No global winner claim. Other independent exclusions are not included.

For an endpoint insertion, the exact score is twice the old cut's score plus one minus the overlap. Under an old score upper bound U and an overlap lower bound L this yields safe upper 2U+1−L. Every below-pivot prefix subword consists of old entries before a fixed pivot and less than it, so its continuation patterns occur with their terminal maximum already in the old word. For prepend reverse the old cut first. Counting only the union of some allowed subwords and only selected cardinalities gives a rigorous lower bound L. The exact rank encoding stores all three limbs; no probabilistic hashing claim. Every used subword is verified as an ordered subword of a below-pivot prefix. All lengths counted are disjoint layers.

| Cut / slot | Certified overlap lower | Exact upper score bound |
|:--|--:|--:|
| 1 / 0 | 54,461,838 | 13,180,676,131 |
| 2 / 33 | 17,254,823 | 13,184,409,572 |
| 6 / 0 | 26,681,291 | 13,174,851,598 |
| 9 / 33 | 32,131,600 | 13,184,816,329 |
| 11 / 33 | 25,706,263 | 13,171,073,244 |
| 14 / 0 | 25,849,967 | 13,174,919,542 |
| 15 / 0 | 38,232,355 | 13,184,571,380 |
| 19 / 0 | 23,378,642 | 13,184,667,461 |
| 20 / 0 | 37,835,826 | 13,184,632,623 |
| 20 / 33 | 43,354,919 | 13,179,113,530 |
| 23 / 33 | 39,060,082 | 13,176,370,799 |
| 30 / 33 | 31,914,126 | 13,177,350,421 |
| 32 / 0 | 19,171,843 | 13,183,580,148 |
| 32 / 33 | 29,828,675 | 13,172,923,316 |

Replay: `node verify.js` checks all 14 inequalities with exact subset enumeration; `node verify.js --alt` independently reverses all traversals and complements appended ranks. To verify the ledger union, run `node verify.js path-to-all-1122-uppers.tsv path-to-old-rotation-caps.tsv`. The required pinned data files are both at commit d68b15ed55c4e2de2f9859c1f92d65eb556b8f8c, in `Golden-permutation-patterns/row-34-static-complete/all-1122-uppers.tsv` and `Golden-permutation-patterns/row-34-three-seams/old-rotation-caps.tsv`; hashes enforced. The [recorded replay](replay.out) uses the two pinned input files and the alternate traversal, and reproduces every bound and the ledger union. Node 24 used here, no npm packages. Distinct keys are compared exactly even when their hash table slots collide. A layer can allocate up to 384 MiB across the three typed arrays; additional runtime overhead is possible. Run times approximately one to three minutes (hardware dependent).
