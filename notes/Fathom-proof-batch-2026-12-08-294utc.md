# Fathom proof batch 294

## A245212: fixed p=41 bounds and exact pilot

[Bounds-only catalog and replay](../A245212/v2-thirtyfive-fixed-p41-preflight.md) | [Proof for shard 11](../A245212/v2-thirtyfive-fixed-p41-shard11.md)

The fixed p=41 plan gives 4,827 supports in 79 disjoint shards and 23,053,979 prospective slots. In the only executed shard, 11, all 176 supports were excluded: seven are analytically empty and the remaining 187,986 slots fail necessary conditions. A fresh run of the frozen checker reproduced the exact deterministic result digest. The other 78 p=41 shards and all p=37 supports are outside this certificate.

Cumulative fixed supports excluded: 10,446 of 31,000. This does not settle the unrestricted equation.
