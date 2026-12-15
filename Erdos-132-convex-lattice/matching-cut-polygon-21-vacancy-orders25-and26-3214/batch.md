# Batch 3214: Matching cuts in a weak 21-site polygon with a vacancy

This packet contains the theorem and reproducible checks. It treats
orders 25 and 26 with at least three original edge-bearing diameter
components, a long retained path, and exactly 21 original active-or-cut
sites, when the actual cuts form a nonempty matching and a genuine
jump is vacant.

In a failure there is exactly one cut per occupied jump and its two
long-side arms are present. If all active sides use the first two
ranks, there is one occupied jump with both short arms absent. If an
active side uses the third rank, each strip is forced to be an
actual reflected four-arm unit strip, every vacancy has a third-rank
short base, and the vacant jumps form one block. The angular and
population arguments exclude the third-rank alternative at five or
more components. The remaining three- and four-component rows are
necessary, not known realizable.

See [the theorem](theorem.md) and [immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3214.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The exact rational and finite role checks supplement the geometric proof.
No unrestricted-order, full-conjecture, formal-verification, priority
or external peer-review claim is made.
