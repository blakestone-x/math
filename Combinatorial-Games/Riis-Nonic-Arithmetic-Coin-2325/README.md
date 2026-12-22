# Riis arithmetic coin question: strict order for the nonic coin

**Status:** Complete k=9 case, independent internal mathematical and certificate-logic audit passed. The author exact high and pooled computational gates passed; independent auditor did not rerun the expensive census. External scrutiny outstanding.

For p=(1−p)^9, distinct binary-pattern profiles order strictly in independent waiting-time races with half credit for ties, excluding every strict directed cycle. This settles the nonic case of Riis's §14 Question 1, not the whole arithmetic-coin classification.

[Full proof manuscript](Riis-Nonic-Arithmetic-Coin-Strict-Order-Review-2325.pdf). The author pooled low-scale certificate has 9,645 profiles, 1,083,822 strict direct comparisons and 45,424,368 safe skips with a transitive degree multiset. All analytic, finite residual and needed same-scale gates passed. The original high-scale computation was deliberately interrupted after the required cutoff, not asserted to have completed a redundant larger run.

## Reproduction (Python 3, NumPy, SymPy; asserts enabled)
- `python riis-k9-exact-constants-root-norm-160-games-2322.py`
- `python riis-k9-small-run-ties-games-2303.py`
- `python riis-k9-prefix-composition-residual-160-179-games-2322.py`
- `python riis-k9-sparse-cutoff-residual-targets-180-2099-games-2305.py` (raw slower independent author alternative: finite residual script)
- `python riis-k9-streamed-finite-rank-census-games-2303.py 159 59`
- `python riis-k9-pooled-census-parallel-games-2303.py`

See receipts for proof dependencies, exact interval/rational sign status and run output.
