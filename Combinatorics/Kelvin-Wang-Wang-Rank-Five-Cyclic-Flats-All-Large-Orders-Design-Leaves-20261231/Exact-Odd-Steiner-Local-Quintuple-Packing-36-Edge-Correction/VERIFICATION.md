# Verification

- Pinned previous result: 87ebf9331956b551d3c0880fb0acce2998d5e678. Source Wang–Wang arXiv:2612.43490v1 §15; classical Keevash arXiv:1401.3665 Theorem 1.4. Prior result established the rank-five extremum and bounded packing remainder.
- Structural proof: link classification, absence of complete K5 in a minimum gadget, splitting degree-4/8/12 tetrahedral-link vertices, and the reduction to stellar/high-exceptional cores.
- Small-link exact enumeration: zero candidates for f=4,8, 128,120 for f=12; exactly one survives (stellar tetrahedron).
- Disjoint complete core coverage: 4≤r≤floor(e/3), e∈{16,21,26,31}. r≤7 C++ returns NONE for each e. r≥8 Python checks e26/r8 (4 partitions,514 nodes,0 full regular assignments); e31/r8 (45,87243,714), r9 (12,25592,30), r10 (2,2402,72). Every final exceptional completion fails. Full stdout supplied.
- Witness exact direct counts: 36 distinct 4-edges; 9 vertices degree 16; 36 pairs degree 6; 72 triples degree 2. All other degrees zero.
- No heuristic optimization status or numerical approximation used in the exclusion certificate. Exploratory witness discovery is irrelevant to proof of minimality.
- Independent audits and source priority checks recorded separately; claim remains research proof with finite exhaustive certificate, not externally peer-reviewed or theorem-prover formalized.
- Explicit scope: sufficiently large n≡3 or 5 mod6 only; n≡1 mod6 remains unresolved.

## Release audit

Two nonauthor cold audits independently checked every structural reduction, the small-link classification, low-core orbit/parity basis, high-core template completeness, and witness. The root independently compiled and replayed the low-core C++ checker for all four target sizes, and replayed the small-link, witness and high-core Python checkers. All four outputs matched byte-for-byte. Another independent high-core checker in C++ was compiled and replayed, matching all 63 degree partitions and every node/leaf count. Its source and exact output are included. A separate Burnside orbit-count calculation agreed with every one of the 31 feasible low-core (edge count, core size, apex count) cases. None admit a completion.

The four-page PDF was rendered and inspected. Current main checked for duplicate scope; previous even-order formula and five hard odd-progressions are distinct. A rolling recent and older search of 4-(n,5,1) packing leaves, exact exceptional odd-order packings, constant-weight codes, and the original source found no identical 36-edge result. Priority remains provisional.
