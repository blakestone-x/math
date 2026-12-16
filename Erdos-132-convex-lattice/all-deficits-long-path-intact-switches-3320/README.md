# Upper middle band: all original arm defects with original switches intact

[The theorem and proof](theorem.md) join the at-most-one and three-or-more arm results with the remaining exactly-two-arm case. The scope is the original weak-minimum upper band at orders 25 and 26, h≥4 and retained order R≥8, with no hidden leaves and intact original switches. Pins, missing vacant legs, and missing occupied arms are unrestricted within that scope. The final coverage corollary joins the published low and high bands and covers every deficit under the same hypotheses. The full conjecture is outside the claim.

Exact finite replay (Node.js 20 or newer):

```sh
node verify.js > /tmp/erdos132-3320-replay.txt
diff -u replay.txt /tmp/erdos132-3320-replay.txt
```

The checker verifies the coarse integer relaxation and the final four pin-free layout families. The pinned branch is excluded by the matching-arm and odd-cycle arguments in the theorem. [Immutable proof antecedents](antecedents.tsv).
