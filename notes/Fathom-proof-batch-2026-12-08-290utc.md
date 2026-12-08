# Fathom proof batch 290

## A245212: fixed p=43 plan and exact terminal pilot

[Arithmetic plan](../A245212/v2-thirtyfive-fixed-p43-preflight.md) | [pilot proof and reproducible checker](../A245212/v2-thirtyfive-fixed-p43-shard52.md)

The immutable bounds plan divides 3,650 fixed p=43 supports into 52 disjoint shards and bounds the total at 15,020,524 candidate slots. Terminal replay here covers only shard 52: 25 supports, of which 7 are analytically empty. Every one of 132,451 remaining slots fails a necessary condition before final equality. Independent replay of the frozen checker reproduced its exact result digest under the stated time and memory guards.

With these 25 supports excluded, the cumulative tally is 6,645 of the 31,000 prescribed fixed supports. This is not a full p=43 proof, a p=41 or p=37 check, or the unrestricted conjecture.
