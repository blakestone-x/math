# All original mark defects in the no-hidden long-path family

[The theorem](theorem.md) closes the original 25- and 26-point weak-minimum family with at least four nontrivial diameter forest components, a genuine retained path of at least eight, and no hidden leaves. Every deficit is covered. Original switch, vacant-leg and occupied-arm defects and original pins are unrestricted within the stated family.

Use Node.js 20 or later to reproduce the final upper-band finite relaxation:

```sh
node verify.js > /tmp/erdos132-3323-replay.txt
diff -u replay.txt /tmp/erdos132-3323-replay.txt
```

The replay deliberately retains full unique long terminal pivots when their ordinary reference is damaged, without assuming an alternating same-row chain. It checks 22 relaxed population rows, their original-labeled charts, and the component bounds with the two common-support capacities. The exact proof supplies the geometric predicates and the other-band joins. [Immutable antecedents](antecedents.tsv).
