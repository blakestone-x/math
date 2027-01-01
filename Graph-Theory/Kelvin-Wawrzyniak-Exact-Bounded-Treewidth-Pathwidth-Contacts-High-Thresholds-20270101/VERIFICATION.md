# Verification

Two nonauthor independent mathematical reviews passed the exact contact-sum formula and first finite threshold, including all finite-difference boundary cases, preservation of contacts under simplicial deletion, and the connected-part construction. The higher-threshold asymptotic construction and sharp upper coefficients were likewise independently reconstructed and checked. No computation is used as a premise of the proofs.

Supplementary integer diagnostics, recorded actual outputs:

```
node checker.js
node threshold-checker.js
```

- checker.js: 896,970 finite-difference checks (k≤30, m,q≤100), 9,300 explicit fan fixtures (k≤10, m,q≤30), 788,128 edge-cover checks, 139,500 selected vertex contact evaluations.
- threshold-checker.js: 5,168 fixtures (k=1..8, r=k..3k+3, q=k+1..55), 234,068 vertices, 1,104,371 edges, 144,541 actual high-contact vertices. All bag occurrence intervals, widths, edge covers, and part connectivity checked, plus exact r=k equality and the higher-threshold lower estimates.

The source v1 and its stated scope were checked directly. The paper makes no priority claim for standard treewidth facts, the previously established planar results or source leading-coefficient theorem. The graphs excluding a complete minor are a broader class and remain outside these exact claims.

Root and nonauthor reconstructed all A–C, and two nonauthor final fidelity reviews passed. Root reran both dependency-free Node checkers and both outputs matched byte-for-byte.

Release gate: current primary, recent 90-day and older sources, actual latest canonical scope and related registry searches; not absolute priority. PDF 6 pages compiled twice and rendered pages inspected.
