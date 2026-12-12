# Fathom proof batch 36: ordinary seed order 18 at rank 18

The [ordinary-order-18 proof](../Line-graph-signature/rank-eighteen-ordinary-eighteen.md) closes the whole order-18 case in the existing rank-18 line-graph signature reduction. There is an eight-edge matching whose endpoints induce a forest for every one of the **1,825,784,072** admissible subdivision masks. This case does not settle the full rank-18 maximum.

The exact checker covers the masks with **11,077,049 audited witness cubes**. A cube fixes the edge marks needed by one matching and proves that a single forest contains every possible endpoint graph for the unspecified marks. The checker clears only legal masks present in its remaining-domain bitset; completion checks exact coverage, not a sample.

| Girth class | Admissible masks | Audited witness cubes |
|---|---:|---:|
| At least 5 | 1,010,134,125 | 2,827,999 |
| Exactly 4 | 581,773,100 | 5,049,793 |
| Exactly 3, disjoint triangles | 233,876,847 | 3,199,257 |

The known lower bound is 9. Only ordinary seed orders **20 and 22** remain to settle the matching upper bound in this reduction.

Run the [exact source](../Line-graph-signature/verify_rank18_o18_cubes.cpp) from the indicated directory, with assertions enabled:

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_rank18_o18_cubes.cpp -o /tmp/verify_rank18_o18_cubes
for g in 3 4 5; do /tmp/verify_rank18_o18_cubes "$g" || exit 1; done
```
