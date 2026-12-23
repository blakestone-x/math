# Strict total order for the undecic arithmetic coin

All distinct genuine independent binary pattern-race profiles strictly ordered. Riis Section 14 Q1 p11 case closed. Full author exact replay and independent math/checker/reducer audit.

**Verification:** Root independently reran exact constants and small-run ties for all four cases. For k=10,11,12, root also replayed the deterministic shard reducer with the supplied raw receipts; counts and transitivity passed. The independent reviewer reconstructed the mathematics and certificate logic and separately replayed the reducers/cycle classification. Costly full sign-census execution was by the author worker, not an independent second full census.

- [PDF](Riis-Undecic-Arithmetic-Coin-Strict-Order-Review-0001.pdf)
- [LaTeX proof](Riis-Undecic-Arithmetic-Coin-Strict-Order-Review-0001.tex)
- [Independent internal audit](riis-undecic-arithmetic-coin-strict-order-cold-audit-0001.md)

## Exact reproduction artifacts
- [riis-k11-exact-constants-degree-nine-games-2313.py](riis-k11-exact-constants-degree-nine-games-2313.py)
- [riis-k11-k14-lowered-cutoff-constants-games-2339.py](riis-k11-k14-lowered-cutoff-constants-games-2339.py)
- [riis-k11-pooled-census-resumable-shards-games-2348.py](riis-k11-pooled-census-resumable-shards-games-2348.py)
- [riis-k11-pooled-resumable-receipts-2357.txt](riis-k11-pooled-resumable-receipts-2357.txt)
- [riis-k11-small-run-ties-games-2313.py](riis-k11-small-run-ties-games-2313.py)
- [riis-k11-sparse-cutoff-residual-200-219-games-2313.py](riis-k11-sparse-cutoff-residual-200-219-games-2313.py)
- [riis-k11-sparse-cutoff-residual-220-2099-games-2313.py](riis-k11-sparse-cutoff-residual-220-2099-games-2313.py)
- [riis-k11-streamed-cached-rank-census-games-2326.py](riis-k11-streamed-cached-rank-census-games-2326.py)
- [riis-k11-streamed-finite-rank-census-games-2313.py](riis-k11-streamed-finite-rank-census-games-2313.py)
- [riis-k11-targeted-prefix-180-199-games-2339.py](riis-k11-targeted-prefix-180-199-games-2339.py)
- [riis-pooled-census-shard-reducer-games-2348.py](riis-pooled-census-shard-reducer-games-2348.py)

Use the relevant scripts in this directory with Python 3 and the exact argument ranges in the manuscript. The audit explains scope, source derivations, and what was independently replayed.
