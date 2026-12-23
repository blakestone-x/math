# Strict total order for the dodecic arithmetic coin

All distinct genuine independent binary pattern-race profiles strictly ordered. Riis Section 14 Q1 p12 case closed. Full author exact replay and independent mathematical/checker/reducer audit.

**Verification:** Root independently reran exact constants and small-run ties for all four cases. For k=10,11,12, root also replayed the deterministic shard reducer with the supplied raw receipts; counts and transitivity passed. The independent reviewer reconstructed the mathematics and certificate logic and separately replayed the reducers/cycle classification. Costly full sign-census execution was by the author worker, not an independent second full census.

- [PDF](Riis-Dodecic-Arithmetic-Coin-Strict-Order-Review-0004.pdf)
- [LaTeX proof](Riis-Dodecic-Arithmetic-Coin-Strict-Order-Review-0004.tex)
- [Independent internal audit](riis-dodecic-arithmetic-coin-strict-order-cold-audit-0004.md)

## Exact reproduction artifacts
- [riis-k11-k14-lowered-cutoff-constants-games-2339.py](riis-k11-k14-lowered-cutoff-constants-games-2339.py)
- [riis-k12-exact-constants-root-norm-games-2334.py](riis-k12-exact-constants-root-norm-games-2334.py)
- [riis-k12-pooled-census-resumable-shards-games-2348.py](riis-k12-pooled-census-resumable-shards-games-2348.py)
- [riis-k12-pooled-resumable-receipts-2357.txt](riis-k12-pooled-resumable-receipts-2357.txt)
- [riis-k12-prefix-refined-sparse-residual-230-239-games-2334.py](riis-k12-prefix-refined-sparse-residual-230-239-games-2334.py)
- [riis-k12-prefix-refined-sparse-residual-240-3199-games-2334.py](riis-k12-prefix-refined-sparse-residual-240-3199-games-2334.py)
- [riis-k12-small-run-ties-games-2334.py](riis-k12-small-run-ties-games-2334.py)
- [riis-k12-streamed-cached-rank-census-final-games-2339.py](riis-k12-streamed-cached-rank-census-final-games-2339.py)
- [riis-k12-targeted-prefix-160-179-games-2339.py](riis-k12-targeted-prefix-160-179-games-2339.py)
- [riis-k12-targeted-prefix-180-229-games-2339.py](riis-k12-targeted-prefix-180-229-games-2339.py)
- [riis-pooled-census-shard-reducer-games-2348.py](riis-pooled-census-shard-reducer-games-2348.py)

Use the relevant scripts in this directory with Python 3 and the exact argument ranges in the manuscript. The audit explains scope, source derivations, and what was independently replayed.
