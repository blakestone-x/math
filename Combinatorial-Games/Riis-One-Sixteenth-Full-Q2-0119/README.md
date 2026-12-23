# Riis Question 2: the one-sixteenth coin requires unequal word lengths

**Complete answer to the specific p=1/16 case.** Independent binary-pattern races at p=1/16 admit a strict triangle, but none with the same length for all three words. Thus p=1/16 lies in Riis's set of cyclic biases but outside the set with equal-length strict triangles.

The original question and the known unequal-length example (lengths 7, 45 and 47) are due to Søren Riis, [*Which coins admit cyclic races?*, December 2026, Question 2](https://arxiv.org/abs/2612.33153v1). This research proves the full equal-length exclusion. It does not claim priority for the unequal-length example or external peer review.

## Proof structure and scope

1. The original source establishes that every equal-length triangle at this bias has common composition and length at least 16.
2. The [two-one theorem](../Riis-Rational-Mean-Injectivity-p16-Two-One-0043/README.md) and [three-one theorem](../Riis-p16-Three-One-0045/README.md) exclude all lengths with at most three ones.
3. An [effective global tail](../Riis-p16-Global-Effective-Tail-0101/README.md) and [exact 56-bit cutoff](../Riis-p16-Practical-Cutoff-0112/README.md) eliminate all large reciprocal full-word weights.
4. The present finite proof exhausts the remaining compositions by generating every potentially delicate residual profile pair and all possible common-parent extensions. The exact corrected-rank inequality settles every surviving comparison. This is a complete exclusion, not a numerical sample.

## Proof and reproducibility

- [Complete manuscript PDF](Riis-One-Sixteenth-Requires-Unequal-Lengths-Full-Q2-Review-0119.pdf)
- [LaTeX source](Riis-One-Sixteenth-Requires-Unequal-Lengths-Full-Q2-Review-0119.tex)
- [Full exact finite exclusion checker](riis-p16-full-finite-exclusion-checker-games-0117.py)
- [Author replay](riis-p16-full-finite-exclusion-author-replay-0119.txt) and [independent full replay](independent-full-finite-exclusion-replay.txt)
- [Independent mathematical and code cold audit](Riis-One-Sixteenth-Requires-Unequal-Lengths-Full-Q2-Cold-Audit-0119.md)
- [Supplementary direct parent/extension verifier](riis-p16-independent-parent-extension-checker-games-0120.py) · [author replay](riis-p16-independent-parent-extension-author-replay-0120.txt) · [independent replay](independent-parent-extension-replay.txt)
- [Exact independent check of Riis's known unequal-length triangle](riis-p16-known-unequal-triangle-checker-games-0120.py) · [author replay](riis-p16-known-unequal-triangle-author-replay-0120.txt) · [independent replay](independent-source-example-replay.txt)

With standard Python 3 and assertions enabled, run:

```sh
python3 riis-p16-full-finite-exclusion-checker-games-0117.py
python3 riis-p16-independent-parent-extension-checker-games-0120.py
python3 riis-p16-known-unequal-triangle-checker-games-0120.py
```

The full checker regenerates the whole near-pair catalog: 5,343 overlaps, 70,640 recursive nodes, 36 valid residual pairs, 1,980 common-parent extensions and 594 exact strict corrected-rank inequalities. All independently reproduced totals agree, with no remaining undecided case. The supplementary checker independently validates the parent/extension stage of the frozen catalog using direct rational arithmetic, and the minimum strict rank margin is more than 245 times its certified error bound.

**Verification status:** Complete internally audited mathematical proof and exact author and independent full checker runs. Additional independent parent-stage and source-example replays passed. Full Lean formalization of this entire argument is not yet asserted; external referee review and broader historical priority checking remain outstanding.
