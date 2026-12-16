# One marked switch already protects a strict interior

[The theorem](theorem.md) closes the original 25- and 26-point long-path family with one missing switch, at most one missing occupied arm, all vacant legs marked, and arbitrary pins. It assumes the original weak minimum, at least four nontrivial diameter-forest components, retained order at least eight, and no hidden leaves. It applies across all deficit ranges.

The upper-band proof uses two local analytic results: adjacent nonleaf supports cannot meet the third distance, and a strict-interior single requires both near switch marks to be missing. The latter keeps every interior base rebate when only one switch is absent.

With Node.js 20 or later, run `node verify.js > /tmp/erdos132-3321-replay.txt` and `diff -u replay.txt /tmp/erdos132-3321-replay.txt` for an arithmetic check. The code does not replace the local geometric proof. [Immutable antecedents](antecedents.tsv).
