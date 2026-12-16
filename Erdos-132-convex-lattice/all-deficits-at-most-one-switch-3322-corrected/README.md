**Corrected edition (v3).** Use this edition in place of v1. It retains the long-pivot configurations previously excluded by a whole-row alternating-switch assumption and checks the wider chart. Two new layouts are closed by the original double capacity; the theorem scope is unchanged.

# Original long-path family with at most one missing switch

[The theorem](theorem.md) covers every deficit in the original weak-minimum 25- and 26-point long-path forest scope: at least four nontrivial diameter components, retained order at least eight, no hidden leaves, and at most one missing original switch. Original pins and missing occupied arms or vacant legs are unrestricted within these hypotheses. This does not resolve unrestricted Erdős #132.

Run with Node.js 20 or newer:

```sh
node verify.js > /tmp/erdos132-3322-replay.txt
diff -u replay.txt /tmp/erdos132-3322-replay.txt
```

The checker verifies the integer relaxation and the final charts on original indices. It covers both positions of the genuine star's two-vertex row and every position of that component among the bares. The actual-arm geometry removes the last two conservative graph layouts. [Immutable antecedents](antecedents.tsv).
