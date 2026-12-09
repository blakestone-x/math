# Rank 36: ordinary order 34

Every reduced order-34 seed of ordinary girth at least six with its 18 distinct marked links admits a 17-edge acyclic matching. A shorter decorated six-cycle is covered by the [bare hexagon transfer](../rank36-reduction/README.md). The [low-deficiency proof](low-deficiencies.md) covers zero and two; the [high-deficiency proof](high-deficiencies.md) covers four and six. The matching deficiency bound and even parity exhaust the cases.

The small local proofs examine only specified quotient motifs and the six-branch reached graph. They never enumerate the ordinary order-34 seeds or their markings. Two frozen double-shortcut runs checked every accepted literal profile in their complete scopes (7,207 disjoint and 14,500 adjacent); the reached-kernel run checked all nine admissible shapes. Independent local replays reproduced the exact byte digests and integer shore tables.

```sh
node verify-shores.cjs | diff -u shore-replay.json -
node reached-core11.cjs | diff -u root-core-output.txt -
node double-shortcut.cjs --rows > disjoint.ndjson
node double-shortcut.cjs --adjacent --rows > adjacent.ndjson
sha256sum disjoint.ndjson adjacent.ndjson
```

Compare the two NDJSON hashes with [the frozen manifest](double-shortcut-manifest.json).
