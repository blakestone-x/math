# Mixed upper band at retained order eight

[The theorem](theorem.md) closes the mixed pin and missing-vacant-leg upper band at 25 and 26 points for retained paths of order at least eight, with all true switches and occupied arms intact and no hidden leaves. This is a scoped theorem, not a solution of Erdős #132.

Reproduce the exact finite relaxation and its three final trees using Node.js 20 or newer:

```sh
node verify.js > /tmp/erdos132-3314-replay.txt
diff -u replay.txt /tmp/erdos132-3314-replay.txt
```

The analytic lemmas, not the integer replay alone, exclude the three remaining trees. [Immutable proof antecedents](antecedents.tsv).
