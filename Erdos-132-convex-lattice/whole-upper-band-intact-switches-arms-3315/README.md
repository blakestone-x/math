# Complete upper middle band with intact switches and occupied arms

[The theorem](theorem.md) brings four cases together: full marks without pins, pins only, missing vacant legs only, and both pins and missing vacant legs. Its scope is the original weak-minimum upper middle band at 25 and 26 points, with at least four nontrivial diameter forest components, a retained path of order at least eight, no hidden leaves, and no missing switches or occupied arms. This is not the full Erdős #132 conjecture.

The fully marked pin case is analytic. For an independent arithmetic replay of its population relaxation, use Node.js 20 or newer:

```sh
node verify.js > /tmp/erdos132-3315-replay.txt
diff -u replay.txt /tmp/erdos132-3315-replay.txt
```

The arithmetic replay does not replace the geometric lemmas. [Immutable proof antecedents](antecedents.tsv).
