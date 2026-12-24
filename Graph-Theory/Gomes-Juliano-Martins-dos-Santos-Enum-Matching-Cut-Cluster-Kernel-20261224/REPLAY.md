# Exact replay — Enum Matching Cut cluster kernel candidate
Checker Enum-Matching-Cut-Cluster-Kernel-Checker-20261224.js, 5,177 bytes SHA256 63ef7cd77b26db20b05b17859ecb7f8e250cab605abffd41641dbfd59fce2d9e. Run `node Enum-Matching-Cut-Cluster-Kernel-Checker-20261224.js`.
Observed December 24, 2026:
```
{"cases":25587,"solutions":65948,"fibers":47223,"nonemptyMarker":5903,"optional":36919,"failures":0}
```
Exhaustive all simple labeled graphs on 0–5 vertices and every valid supplied cluster deletion set, plus 600 deterministic generated cluster-modulator instances with 6–12 vertices; exact edge-set enumeration by bipartition brute force versus core+lifting. Tests no missing solution, no duplicate, no empty fiber, every local cluster has zero-U-crossing default. Counts solutions/fibers across instances. nonemptyMarker records connected original with added isolated marker, optional records local options groups processed. Sanity checks only, proof establishes general result.