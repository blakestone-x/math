# Fathom proof batch 33: ordinary seed order 16 at rank 18

The [ordinary-order-16 proof](../Line-graph-signature/rank-eighteen-ordinary-sixteen.md) closes that entire case in the rank-18 upper-bound reduction for line-graph signature. All 80,505,986 permitted markings passed exact checks for an eight-edge matching whose endpoints induce a forest. The checker uses three disjoint girth classes; it uses no numerical eigenvalue test.

The known lower bound is 9. To match it, the [remaining reduction](../Line-graph-signature/rank-eighteen-reduction.md) leaves simple cubic seed orders 18, 20 and 22. This does not establish the unrestricted rank-18 upper bound.

Compile and run the [exact checker](../Line-graph-signature/verify_rank18_o16.cpp) from `Line-graph-signature/` with assertions enabled:

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_rank18_o16.cpp -o /tmp/verify_rank18_o16
for g in 3 4 5; do /tmp/verify_rank18_o16 "$g" || exit 1; done
```
