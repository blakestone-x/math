# Batch 3229: Fourth-smallest sides at exactly four components

This packet contains the theorem and reproducible checks. It
treats the weak 20-site active-or-cut polygon at orders 25 and 26
with a genuine cut and vacancy, a retained long diameter path,
exactly four edge-bearing components, and a fourth-smallest
original active side.

True short-exit ranks, physical cut positions and the original
terminal geometry exclude both the one-cut and the two-cut rows.
The two-cut proof separates adjacent and separated occupied jumps:
the first has a balanced, fully marked path obstruction, and the
second forces two nonbare exit components in the wrong shore block.
Three occupied jumps are excluded by the actual balanced shores.

See [the proof](theorem.md) and [immutable antecedents](antecedents.tsv).

```sh
sha256sum -c 3229.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The exact rational, cyclic and population checks supplement the
analytic proof. There is no claim here for five components,
the unrestricted conjecture, formal verification, priority or
external peer review.
