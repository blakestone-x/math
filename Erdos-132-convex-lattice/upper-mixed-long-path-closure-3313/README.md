# Mixed upper band: complete long-path closure

[The theorem and proof](theorem.md) cover the mixed upper band at orders 25 and 26 for original retained paths of order at least nine, with true original switches and occupied arms intact and no hidden leaves. The remaining order-nine ledgers are handled by pin geometry, not a larger positional search. The order-eight family and Erdős Problem 132 in full remain open.

## Replay

Use Node.js 20 or later. From the repository root:

```sh
git show f0bf8dc814fefae7e3868e2bbeaa973754264fc4:Erdos-132-convex-lattice/upper-mixed-pins-vacant-closure-3312/verify.js > /tmp/erdos132-3312-verify.js
cd Erdos-132-convex-lattice/upper-mixed-long-path-closure-3313
node verify.js /tmp/erdos132-3312-verify.js > /tmp/erdos132-3313-replay.txt
diff -u replay.txt /tmp/erdos132-3313-replay.txt
```

This checks the arithmetic of the four original relaxed budgets, not the geometric lemmas. The [antecedent table](antecedents.tsv) pins all directly used proof sources and the predecessor checker.
