# Rank 18: ordinary-order-20 girth-four witness cubes

This check concerns only ordinary order 20 and seed girth exactly four. It uses the companion [exact girth-four census](rank-eighteen-ordinary-twenty-girth-four-census.md) and [nine-side theorem](rank-eighteen-nine-side-transfer.md); in particular it does not concern seeds of girth three or ordinary order 22.

## Residual domain

There are 91,763 connected simple cubic seed isotypes of order 20 and girth exactly four. Generate them with the same ordered-square BFS construction and exact isomorphism quotient as the audited census. The earlier cut theorems remove any seed with a bridge, a two-edge cut, or a 5- or 7-vertex side of a three-edge cut. The additional small nine-side theorem removes any remaining 9+11 cut under the certified square/pentagon filters. Thus the cube solver skips exactly 18,714 seed indices due to these cuts when run unqualified. Each graph remaining satisfies the port hypotheses for its square transfers. Apply the full square filtering and apply pentagon pair exclusions where each pentagon's exterior endpoints are distinct. The separate census proves that this leaves exactly 463,713,411 eligible mark masks at 60,372 active seeds. The cube source recomputes, for each included seed, the eligible-mask count by exact independent-set recursion; it must agree with the number of bits initialized by ascending-index feasible mask generation.

## Exact replay mechanism

The solver uses the [order-18 witness-cube theorem and implementation](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-eighteen.md). At an uncovered 7-mark mask, find an 8-edge matching whose 16 endpoints induce a forest. Record as forced marked each seed link whose unit endpoint the matching selects, and as forced unmarked each matched direct edge. Any other potential direct edge between selected original vertices is admitted only if adding it preserves the forest. A rejected direct edge is forced marked. Rebuild one universal graph on the selected original and selected unit identities, including all potentially direct edges not forced marked and all links to selected units. A fresh exact forest test proves that every mask in this literal cube gives a valid copy of the same matching template. For speed the cube can also force absent all already-disallowed links and all conflict partners of its required marks, without losing its uncovered source mask.

A 7-mark mask uses a 30-bit index, split into high 24 and low six bits. Precompute the low word for each combination of positive literals, negative literals and low weight. A cube subtraction visits every complementary-weight high assignment respecting the high literals. It removes exactly the low pattern bits in that word and counts only bits previously set. The product-sum count of the high and low assignments is checked against the binomial count of the whole literal cube. Two exact summary layers identify the next lowest surviving word without scanning irrelevant dense blocks. Every accepted cube must clear its source mask. At each seed the final actually-cleared count equals the initialized count. These invariants certify exact exhaustion regardless of overlaps between cubes.

Matching construction first tries deterministic greedy orders. If they do not supply an 8-edge witness, the exact increasing-edge fallback explores all matchings consistent with the forest invariant. Adding a matching edge can touch an old induced component at most once via either endpoint in order to preserve acyclicity. Every prefix of a valid acyclic matching still has that property. Hence a negative fallback would be a genuine failure of the targeted 8-edge matching criterion for the printed mask, not a mere greedy miss.

## Bounded pilot

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic verify_o20_square_cubes.cpp -o verify_o20_square_cubes
./verify_o20_square_cubes 64
```

The optional integer argument is the stride in the exact deterministic seed catalog (default 1). The pilot took every 64th seed, distributed across the full catalogue rather than a prefix. Its 1,434 sampled seed indices included 295 skipped by a proven cut and 957 active after the other filters. All 7,310,157 admitted masks were covered exactly by 78,826 audited cubes, 627,709 greedy trials, and 116,394,396 word touches, with no fallback. The pilot used 47.7 CPU seconds, including the generation of the complete seed catalog.

## Completed full ordinary-order-20 girth-four class

```sh
./verify_o20_square_cubes
```

The default stride is one, so this scans the entire exact catalogue. Keep assertions enabled. There were 91,763 seed isotypes, 18,714 skips for proven cuts, and 60,372 active seed isotypes. All 463,713,411 remaining masks had eight-edge acyclic matching witnesses: 5,163,907 exact cubes, 41,122,589 trial greedy constructions, 7,553,896,683 word visits, no exact fallback, and no failure. This is about 90 admitted masks per audited cube after the 403-fold structural/census reduction. The complete replay took 260.9 CPU seconds (268.2 wall seconds) on the authoring computer.

The excluded masks are covered by the preceding cut and local-profile theorems, so this establishes the rank-18 upper bound for all ordinary-order-20 seeds of girth exactly four under the general short-chain reduction. The earlier girth-five and girth-at-least-six certificates then cover ordinary order 20 at all girths at least four. Ordinary order 20 at girth three and ordinary order 22 remain; no unrestricted rank-18 maximum is claimed.
