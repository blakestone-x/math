# Transfer check: the nine-sevenths manuscript

**PASS as a consolidation check.** This reading is independent of the
typesetting, but is by a contributor to the underlying upper-bound proof.
It does not replace the separate reviews of the mathematics at the two
source revisions or constitute independent external review.

- nine-sevenths.tex: dd7901d7348c79a48d8d84f61fd5c240dd7ac13c7f457d54730b3f854bb20d75
- nine-sevenths.pdf: b9584d8ef89adef6c1a3d9c36324609caf9113e59e0667dd4960cdbe351a8cc4
- dependencies.md: 1307ea2f50cdc0b9b6d7ad554492b17023c23ac69f1691ead1d4112f6ba8ced4
- replay.txt: f090d1c9261b94ee5d12898af855d2e09d530cd1c5487fcb5fc33dd2debab20a

I compared the full mathematical text to the construction (1863) and
upper bound plus leaf deficit (1872) at the revisions in the ledger.
The patch rounding, two radial scales, and separation estimates transfer;
the unneeded third-rank diagnostic is not an assumption. Both long
ranks are retained on H. The ordered-diameter exits, occupied-gap
rectangles, transition count, and funded singles use the same definitions
up to the stated relabeling. The large-separation case, all partner
normals in the remaining tiles, and exception costs match. The common
partner rule, mixed-contact degree cases and two-circle forest including
zero offset still give the original 2F/3 allowance, without later
stability refinements. I found no broader conclusion introduced in
transfer. In particular simultaneous multiplicities do not decide
the all-ranks two-rare-distances problem.

The four local Python file hashes matched the ledger; their concatenated
stdout in README order reproduced replay.txt byte for byte. These are
diagnostic computations, not a substitute for the analytic argument.
