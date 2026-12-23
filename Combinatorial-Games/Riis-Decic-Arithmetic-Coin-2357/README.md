# Strict total order for the decic arithmetic coin

All distinct genuine independent binary pattern-race profiles are strictly ordered; no strict triangle. Riis Section 14 Q1 p10 case closed. Full author replay, independent mathematical and checker-logic audit, not external or Lean verification.

**Verification:** Root independently reran exact constants and small-run ties for all four cases. For k=10,11,12, root also replayed the deterministic shard reducer with the supplied raw receipts; counts and transitivity passed. The independent reviewer reconstructed the mathematics and certificate logic and separately replayed the reducers/cycle classification. Costly full sign-census execution was by the author worker, not an independent second full census.

- [PDF](Riis-Decic-Arithmetic-Coin-Strict-Order-Review-2357.pdf)
- [LaTeX proof](Riis-Decic-Arithmetic-Coin-Strict-Order-Review-2357.tex)
- [Independent internal audit](riis-decic-arithmetic-coin-strict-order-cold-audit-2357.md)

## Exact reproduction artifacts
- [riis-k10-exact-constants-root-norm-games-2309.py](riis-k10-exact-constants-root-norm-games-2309.py)
- [riis-k10-high179-author-replay-2357.txt](riis-k10-high179-author-replay-2357.txt)
- [riis-k10-pooled-census-resumable-shards-games-2348.py](riis-k10-pooled-census-resumable-shards-games-2348.py)
- [riis-k10-pooled-resumable-receipts-0052.txt](riis-k10-pooled-resumable-receipts-0052.txt)
- [riis-k10-small-run-ties-games-2309.py](riis-k10-small-run-ties-games-2309.py)
- [riis-k10-sparse-cutoff-residual-180-199-games-2309.py](riis-k10-sparse-cutoff-residual-180-199-games-2309.py)
- [riis-k10-sparse-cutoff-residual-200-2199-games-2309.py](riis-k10-sparse-cutoff-residual-200-2199-games-2309.py)
- [riis-k10-streamed-cached-rank-census-games-2326.py](riis-k10-streamed-cached-rank-census-games-2326.py)
- [riis-k10-streamed-finite-rank-census-games-2309.py](riis-k10-streamed-finite-rank-census-games-2309.py)
- [riis-pooled-census-shard-reducer-games-2348.py](riis-pooled-census-shard-reducer-games-2348.py)

Use the relevant scripts in this directory with Python 3 and the exact argument ranges in the manuscript. The audit explains scope, source derivations, and what was independently replayed.
