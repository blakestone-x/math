# Search and failed approaches

All values here are diagnostics. The [upper proof](contact.md) and [lower verification](lower_check.py) use the supplied data directly.

1. At the earlier two-probe stationary point, summing the six separate positive edge rewards and the heat term gave approximately 0.60038, compared with about 0.37038 after enforcing simultaneous mode availability. This approach pays the same port several times at a single energy. It was too loose even at the target state.
2. A common affine probe price plus the logit times a nonnegative multiplier removes every internal edge from the upper bound. We first treated each external contact independently of the direct link. This still overpaid the lead capacity. Taking the larger of direct reward and the sum of the two optimized contacts gives the needed envelope. Internal entropy completion turns this bound into a fixed-bias formula when the probe budget is unrestricted.
3. Modest bias and energy grids with rounded dual multipliers first certified a global upper bound below 0.432. The largest upper value was about 0.431879. Refining only near the largest panels gave the [published certificate](prices.txt). With the final settings a power of 0.4316226 or higher requires a bias inside $[2.125,2.155]$, since every other panel and the large-bias bound are smaller. The [log](envelope.log) reports the bounds to nine decimal places. The exclusion can also be checked directly by comparing the exact panel outputs with $0.4316226$.
4. For the lower design the fitted prices predict one direct interval and separate optimal logit functions elsewhere. On each retained contact cell, affine interpolation of these two functions produces two physical probe states. To avoid a vanishing or negative reserve after rounding, a numerical root solve targets $N=W=0$, $R=10^{-7}$ and $Q=1.5209249$. Two hot contacts have nominal transmission $1-10^{-6}$ for the exact corrections. The direct interval and interpolation are updated four times. The [search output](search.log) records these trials before exact correction and equal-heat trimming.

| Maximum width of a contact band | Number of contact states | Power before trimming |
|---:|---:|---:|
| 4 | 34 | 0.43135223 |
| 3 | 44 | 0.43150660 |
| 2 | 66 | 0.43160629 |
| 1 | 128 | 0.43162139 |
| 0.5 | 252 | 0.43162267 |
| 0.25 | 504 | 0.43162275 |

We certified the width-0.5 design. Halving the width again roughly doubled the state count for less than $10^{-7}$ in estimated power. This count refers to the external contacts before allocating channels for the internal completion. It does not give the total number of one-mode reservoirs.

The numerical script in this directory produced byte-identical inputs in a second run with Python 3.12.14, NumPy 2.3.5, SciPy 1.17.0 and one OpenBLAS thread. A different numerical environment may generate different candidates. Copy both checkers and the interval helper to the candidate directory and run them there to verify any new inputs.
