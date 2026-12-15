# Batch 3230: Fourth-smallest sides at exactly five components

This packet contains the theorem and reproducible checks. It
treats orders 25 and 26 in the weak 20-site cut polygon with five
edge-bearing diameter components, a real cut and vacancy, a long
retained path, and a fourth-smallest original active side.

The original populations force one cut. If some vacancy lacks a
fourth-rank short base, the real marked-switch and first-two
ratio force a strict obstruction to every required short exit.
Otherwise the four maximal-rank vacancy bases and the original
component order either give an impossible pair of star exits or
force three consecutive equal maximal sides. Their exact rank
saturation extends to a regular 17-gon chain; the true opposite
diameter pivot requires its last two squared-rank increments in
the wrong order.

See [the proof](theorem.md) and [immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3230.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The exact arithmetic, population and cyclic interval checks
supplement the analytic arguments. No claim is made here about
the other component counts, the unrestricted conjecture, formal
verification, priority or external peer review.
