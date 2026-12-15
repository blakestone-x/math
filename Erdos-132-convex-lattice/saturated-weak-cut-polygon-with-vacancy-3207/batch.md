# Batch 3207: Saturated weak cut polygons with a vacant jump

This theorem handles orders 25 and 26 with a weak minimum, an original
long retained diameter path, at least three diameter components, and
22 original active-or-cut sites when cuts and vacancies both occur.
It extends beyond the total component-plus-occupied-jump count eight.

The proof transfers one original switch obstruction to every first
and last cut-arm pair, including multiple matching cuts at one jump.
A marked original switch exists even with hidden leaves. The surviving
small role list has all vacant legs full. Its two-cut strip, one-hidden
active-only comparison, and disjoint original isolate charges are
treated separately. The hidden-row bound of exactly 26 is already rare
at its forced order 26.

This argument uses public population and low-deficit inputs, not
unreleased batch 3206. See [the proof](theorem.md) and
[immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3207.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The exact integer checker is diagnostic, not a claim of geometric
realizability. Smaller cut polygons, two components, and all-occupied
cases are outside the scope. No formal-verification, priority or
external peer-review claim is made.
