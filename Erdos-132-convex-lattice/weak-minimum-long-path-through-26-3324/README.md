# Original weak-minimum long-path family through 26 points

[The theorem](theorem.md) includes order 19, under the weak original minimum, a diameter forest with at least four nontrivial components, a genuine retained path of order at least eight, and no hidden leaves. Every deficit is covered, with arbitrary pins and missing original switches, vacant legs and occupied arms. The unrestricted order-19 conjecture is not asserted.

Low and strict lower-middle ranges follow from original signed counts at the smaller populations. The upper-middle verifier contains the literal conservative chart function from [3323, verify.js](https://github.com/blakestone-x/math/blob/fccb1069fd5903816790712b26cb63782e88f4ed/Erdos-132-convex-lattice/all-deficits-long-path-arbitrary-switches-3323/verify.js), with an independently checked smaller-order population wrapper. Run with Node.js 20 or later:

```sh
node verify.js > /tmp/erdos132-3324-replay.txt
diff -u replay.txt /tmp/erdos132-3324-replay.txt
```

This replay checks arithmetic and conservative original-label finite cases; the local geometry and the two special rebates are in the theorem. [Immutable antecedents](antecedents.tsv).
