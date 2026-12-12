# Fathom proof batch 71: rank-18 order 20 is closed at girth at least four

The [girth-four proof](../Line-graph-signature/rank-eighteen-ordinary-twenty-girth-four.md) gives the required eight-edge acyclic matching for every remaining ordinary-order-20 girth-four short-chain seed. The [C++20 replay](../Line-graph-signature/verify_o20_square_cubes.cpp) independently covered all 463,713,411 residual masks with 5,163,907 audited witness cubes, using no fallback and finding no failure. Previously proved cut and local-profile transfers cover the excluded masks.

Together with the earlier girth-five and girth-at-least-six results, this closes ordinary order 20 for girth at least four. It does not close the girth-three case, ordinary order 22, or the full rank-18 maximum.
