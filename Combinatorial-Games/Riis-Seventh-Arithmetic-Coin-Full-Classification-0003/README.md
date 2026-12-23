# All strict cyclic races for the seventh arithmetic coin

Exactly the two previously exhibited strict-profile triangles occur (lengths 12,18,24 and 13,19,25). No longer distinct-profile directed cycles, so resolves the source restriction Q1 at p7 and explicit unequal-length bias Q2; credits Riis source examples. The separate proposed bias 1/16 is now [fully resolved](../Riis-One-Sixteenth-Full-Q2-0119/README.md).

**Verification:** Root independently reran exact constants and small-run ties for all four cases. For k=10,11,12, root also replayed the deterministic shard reducer with the supplied raw receipts; counts and transitivity passed. The independent reviewer reconstructed the mathematics and certificate logic and separately replayed the reducers/cycle classification. Costly full sign-census execution was by the author worker, not an independent second full census.

- [PDF](Riis-Seventh-Arithmetic-Coin-Full-Triangle-Classification-Review-0003.pdf)
- [LaTeX proof](Riis-Seventh-Arithmetic-Coin-Full-Triangle-Classification-Review-0003.tex)
- [Independent internal audit](riis-seventh-arithmetic-coin-full-triangle-classification-cold-audit-0003.md)

## Exact reproduction artifacts
- [riis-k7-exact-constants-root-norm-games-2357.py](riis-k7-exact-constants-root-norm-games-2357.py)
- [riis-k7-high-author-replay-0000.txt](riis-k7-high-author-replay-0000.txt)
- [riis-k7-low-author-replay-0000.txt](riis-k7-low-author-replay-0000.txt)
- [riis-k7-pooled-cycle-classification-games-0000.py](riis-k7-pooled-cycle-classification-games-0000.py)
- [riis-k7-prefix-refined-sparse-residual-115-999-games-2359.py](riis-k7-prefix-refined-sparse-residual-115-999-games-2359.py)
- [riis-k7-residual-author-replay-2359.txt](riis-k7-residual-author-replay-2359.txt)
- [riis-k7-small-run-ties-games-2359.py](riis-k7-small-run-ties-games-2359.py)
- [riis-k7-streamed-cached-rank-census-games-2359.py](riis-k7-streamed-cached-rank-census-games-2359.py)

Use the relevant scripts in this directory with Python 3 and the exact argument ranges in the manuscript. The audit explains scope, source derivations, and what was independently replayed.
