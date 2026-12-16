# Upper middle band: any original pins and vacant defects, at most one missing arm

[The exact theorem](theorem.md) covers the original weak-minimum upper band at 25 and 26 points for a true retained path of order at least eight and at least four nontrivial diameter forest components. No original switches are missing and no hidden leaves occur. Up to one actual occupied arm may be missing. The new pin-free mixed case completes the case synthesis; other scales, longer arm defects, and unrestricted Erdős #132 are not covered.

Replay the deliberately widened original-label finite relaxation with Node.js 20 or later:

```sh
node verify.js > /tmp/erdos132-3318-replay.txt
diff -u replay.txt /tmp/erdos132-3318-replay.txt
```

The code verifies the final four population rows; the proof justifies the population reductions and each retained pruning rule. [Immutable sources](antecedents.tsv).
