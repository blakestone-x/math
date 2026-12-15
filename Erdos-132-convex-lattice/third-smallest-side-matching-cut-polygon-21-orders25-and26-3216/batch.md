# Batch 3216: Third-smallest sides in the matching 21-site cut polygon

This packet contains the theorem and reproducible checks. It resolves
the third-smallest-side alternative at orders 25 and 26 in the weak
21-site matching-cut polygon with at least three edge-bearing
components, a long retained diameter path, and a genuine vacancy.

Short-arc saturation forces real inward third-largest exit contacts.
Their local signed geometry excludes the one-cut rows. Adjacent cuts
force balanced intermediate components, and the exit tests leave
only one two-cut shape. Its actual long P9 yields a single alternating
rotation; two original chords of the same rank then require six and
seven circle steps, a contradiction.

See [the proof](theorem.md) and [immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3216.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The exact rational, cyclic, and population checks supplement the
analytic proof. Rank-two sides, shared cuts, all-occupied cases, and
the unrestricted conjecture are not asserted here. No formal
verification, priority or external peer-review claim is made.
