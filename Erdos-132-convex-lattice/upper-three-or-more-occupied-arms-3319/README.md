# Upper middle band: three or more missing occupied arms

[The exact theorem](theorem.md) covers original weak-minimum configurations at 25 and 26 points with at least four nontrivial diameter-forest components, retained path of at least eight, all switches intact and no hidden leaves. The new local singleton inequality and original forest count leave five three-arm rows, removed by the true exceptional-pivot isolation. Exactly two arms is not claimed by this packet.

Run with Node.js 20 or later:

```sh
node verify.js > /tmp/erdos132-3319-replay.txt
diff -u replay.txt /tmp/erdos132-3319-replay.txt
```

The checker confirms the deliberately relaxed population rows before applying the final geometric isolation. See [immutable antecedents](antecedents.tsv).
