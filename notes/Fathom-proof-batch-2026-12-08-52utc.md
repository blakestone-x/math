# Fathom proof batch 52: six-point angular rank two

The [angular theorem](../Erdos-132-grid/six-circle-rank-two-angular.md) shows that six distinct points on a circle with at most eight chord lengths have universal angular rank at most two. If the rank is two, they lie in just six angular families: two with nontrivial fibers in the free projection, and four singleton-fiber cases.

The [exact verifier](../Erdos-132-grid/verify_six_circle_rank_two_angular.js) independently replays the bounded integer quotient search and the 17 tests of primitive relation lattices (14+1+1+1). The four singleton shapes have no possible split lift. Signed zero is canonicalized for portable integer comparisons in JavaScript.

This is an angular classification, not an exclusion of 17-point configurations with six concyclic points. Off-circle geometry and ranks zero and one are not settled by this result.
