# One missing occupied arm: pins and missing vacant legs

[The proof and exact scope](theorem.md) allow both pins and arbitrary missing vacant legs in the original one-arm upper band at 25 and 26 points. The strip upgrade is analytic. The revised budget has one relaxed residual, removed by the existing long-terminal-pivot angle bound applied to the actual cut flank.

Reproduce the exact population relaxation with Node.js 20 or later:

```sh
node verify.js > /tmp/erdos132-3317-replay.txt
diff -u replay.txt /tmp/erdos132-3317-replay.txt
```

The replay checks the population relaxation and residual arithmetic, not the geometric strip or angle lemmas. [Immutable proof antecedents](antecedents.tsv).
