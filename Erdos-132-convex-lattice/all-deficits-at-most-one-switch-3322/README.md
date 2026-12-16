> **Superseded by [the corrected edition](../all-deficits-at-most-one-switch-3322-corrected/theorem.md).** This first chart used a whole-row alternation assumption that is not justified when a switch is absent. The corrected, widened chart checks those configurations and proves the same theorem. The original version is retained here for the record.

# Original long-path family with at most one missing switch

[The theorem](theorem.md) covers every deficit in the original weak-minimum 25- and 26-point long-path forest scope: at least four nontrivial diameter components, retained order at least eight, no hidden leaves, and at most one missing original switch. Original pins and missing occupied arms or vacant legs are unrestricted within these hypotheses. This does not resolve unrestricted Erdős #132.

Run with Node.js 20 or newer:

```sh
node verify.js > /tmp/erdos132-3322-replay.txt
diff -u replay.txt /tmp/erdos132-3322-replay.txt
```

The checker verifies the integer relaxation and the final charts on original indices. It covers both positions of the genuine star's two-vertex row and every position of that component among the bares. The actual-arm geometry removes the last two conservative graph layouts. [Immutable antecedents](antecedents.tsv).
